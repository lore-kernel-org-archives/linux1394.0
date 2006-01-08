Message-ID: <43C155D5.2050206@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Raw1394 patch implementing retry response from the callback
Content-Type: multipart/mixed;
 boundary="------------020803050600060602060705"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  8 10:12:01 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------020803050600060602060705
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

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

--------------020803050600060602060705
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

--------------020803050600060602060705--



