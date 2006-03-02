Message-ID: <4406CBAE.4000605@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [PATCH] Raw1394 patch implementing retry response from the callback
Content-Type: multipart/mixed;
 boundary="------------030604050801070900070301"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  2 02:41:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

This is a multi-part message in MIME format.
--------------030604050801070900070301
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

As there weren't any comments on this message for the last month (or 
more), I assume that nobody objects on this patch. Therefore I'd like to 
ask if it can be included into libraw1394 SVN, so that the freebob users 
don't have to patch libraw1394 to get things working.

I really think this response is a very usefull addition because there is 
  currently no way to defer the processing of the packet the callback 
was called for. You can defer the processing of next packets, but you 
have to process the current packet. When using the packet callback to 
transfer stuff from another buffer, this can be problematic, especially 
if you have several streams that should be synchonized. I use a single 
thread to iterate on all connections because that eliminates the need 
for locks etc. This means that I can end up in the situation where my 
internal output buffers are empty when a packet callback is called (as 
libraw1394 calls it repeatedly) without that being an error condition. 
The internal output buffers are filled with data that is processed from 
the received (incoming) ISO stream. As long as this processing is done 
fast enough so that the outgoing packet can be queued on time, there is 
no error. Only if I have the case where my internal output buffers are 
empty AND the current packet is the next one to be buffered, there is an 
underrun.

To summarize: There should be a way from within the callback to postpone 
the queueing of the current packet.

We (freebob) would like to release a beta version pretty soon and asking 
users to patch the libraw1394 SVN is unacceptable. Getting them to 
checkout SVN and compile it would be the max. Otherwise we spend more 
time on patching questions than on the actual code problems.

Thanks,

Pieter

== original message ==

Hi all,

I would like to propose to add a new callback response for xmit
handlers: RAW1394_ISO_AGAIN

This would be returned when the callback doesn't have enough data to
create a complete packet. This can occur when the xmit buffers are
bigger than the buffers supplying the data. It is not nescessarily an
error, because there are enough packets in the xmit buffer. This
response could give the data supplyer more time to fill the intermediate
buffer without losing any packets.

I attached a patch implementing this.

Pieter Palmers


--------------030604050801070900070301
Content-Type: text/x-patch;
 name="libraw1394-svn160-freebob_iso_again.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="libraw1394-svn160-freebob_iso_again.patch"

Index: src/raw1394.h
===================================================================
--- src/raw1394.h	(revision 160)
+++ src/raw1394.h	(working copy)
@@ -106,6 +106,11 @@
 
 	/* (transmission only) - like ISO_STOP, but don't wait for the buffer to empty */
 	RAW1394_ISO_STOP_NOSYNC = 4,
+	
+	/* (transmission only) - use this if the data you need for the packet was not ready yet
+	 * The packet queueing will retry at a later point
+	 */
+	RAW1394_ISO_AGAIN = 5,
 };
 
 enum raw1394_modify_mode {
Index: src/iso.c
===================================================================
--- src/iso.c	(revision 160)
+++ src/iso.c	(working copy)
@@ -320,6 +320,14 @@
 			if(ioctl(handle->fd, RAW1394_IOC_ISO_QUEUE_ACTIVITY, 0))
 				goto out_produce;
 			break;
+		} else if(disp == RAW1394_ISO_AGAIN) {
+			/* the last packet was not ready, decrement counter */
+			packets.n_packets--;
+			
+			/* queue an event so that we don't hang in the next read() */
+			if(ioctl(handle->fd, RAW1394_IOC_ISO_QUEUE_ACTIVITY, 0))
+				goto out_produce;
+			break;
 		} else if(disp == RAW1394_ISO_STOP) {
 			stop_sync = 1;
 			break;


--------------030604050801070900070301--



