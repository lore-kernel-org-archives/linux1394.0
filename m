Message-ID: <425453A9.1090904@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: libraw1394 document/implementation confliction
References: <6fc1589a0503250118155d11d5@mail.gmail.com>
In-Reply-To: <6fc1589a0503250118155d11d5@mail.gmail.com>
Content-Type: multipart/mixed;
 boundary="------------090804070801010203040209"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 14:26:51 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------090804070801010203040209
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

On 2005-03-25 Richard Kuo wrote:
> Please see the below API copied from the libraw1394 source code.
> The length in the comments says that it's descripted in qualets.
> However, the implementation seems to treat it as in byte.
> I guess it's a problem.

I think you are right.
-- 
Stefan Richter
-=====-=-=-= -=-- --==-
http://arcgraph.de/sr/

--------------090804070801010203040209
Content-Type: text/x-patch;
 name="raw1394_h--comments.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="raw1394_h--comments.diff"

Index: trunk/src/raw1394.h
===================================================================
--- trunk/src/raw1394.h	(Revision 154)
+++ trunk/src/raw1394.h	(Arbeitskopie)
@@ -824,9 +824,9 @@
 /**
  * raw1394_start_read - initiate a read transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
- * @length: amount of data to read
+ * @length: amount of bytes of data to read
  * @buffer: pointer to buffer where data will be saved
  * @tag: data to identify the request to completion handler
  *
@@ -848,9 +848,9 @@
 /**
  * raw1394_start_write - initiate a write transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to write to
- * @length: amount of data to write
+ * @length: amount of bytes of data to write
  * @data: pointer to data to be sent
  * @tag: data to identify the request to completion handler
  *
@@ -872,7 +872,7 @@
 /**
  * raw1394_start_lock - initiate a 32-bit compare-swap lock transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -897,7 +897,7 @@
 /**
  * raw1394_start_lock64 - initiate a 64-bit compare-swap lock transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -920,13 +920,13 @@
                        octlet_t *result, unsigned long tag);
 
 /**
- * raw1394_start_read - initiate asynchronous stream
+ * raw1394_start_async_stream - initiate asynchronous stream
  * @handle: libraw1394 handle
  * @channel: the isochronous channel number to send on
  * @tag: data to be put into packet's tag field
  * @sy: data to be put into packet's sy field
  * @speed: speed at which to send
- * @length: amount of data to send
+ * @length: amount of data to send, in bytes
  * @data: pointer to data to send
  * @rawtag: data to identify the request to completion handler
  *
@@ -944,8 +944,8 @@
 /**
  * raw1394_start_async_send - send an asynchronous packet
  * @handle: libraw1394 handle
- * @length: the amount of quadlets of data to send
- * @header_length: the number of quadlets in the header
+ * @length: the amount of bytes of data to send
+ * @header_length: the number of bytes in the header
  * @expect_response: indicate with a 0 or 1 whether to receive a completion event
  * @data: pointer to data to send
  * @rawtag: data to identify the request to completion handler
@@ -972,11 +972,13 @@
 /**
  * raw1394_read - send async read request to a node and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
- * @length: amount of data to read in quadlets
+ * @length: amount of bytes of data to read
  * @buffer: pointer to buffer where data will be saved
  *
+ * If @length is %4, a quadlet read request is used.
+ *
  * This does the complete transaction and will return when it's finished.  It
  * will call raw1394_loop_iterate() as often as necessary, return values of
  * handlers called will be therefore lost.
@@ -989,11 +991,13 @@
 /**
  * raw1394_write - send async write request to a node and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to write to
- * @length: amount of data to write in quadlets
+ * @length: amount of bytes of data to write
  * @data: pointer to data to be sent
  *
+ * If @length is %4, a quadlet write request is used.
+ *
  * This does the complete transaction and will return when it's finished.  It
  * will call raw1394_loop_iterate() as often as necessary, return values of
  * handlers called will be therefore lost.
@@ -1006,7 +1010,7 @@
 /**
  * raw1394_lock - send 32-bit compare-swap lock request and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -1026,7 +1030,7 @@
 /**
  * raw1394_lock64 - send 64-bit compare-swap lock request and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -1050,7 +1054,7 @@
  * @tag: data to be put into packet's tag field
  * @sy: data to be put into packet's sy field
  * @speed: speed at which to send
- * @length: amount of data to send
+ * @length: amount of bytes of data to send
  * @data: pointer to data to send
  *
  * Returns: 0 on success or -1 on failure (sets errno)
@@ -1062,8 +1066,8 @@
 /**
  * raw1394_async_send
  * @handle: libraw1394 handle
- * @length: the amount of quadlets of data to send
- * @header_length: the number of quadlets in the header
+ * @length: the amount of bytes of data to send
+ * @header_length: the number of bytes in the header
  * @expect_response: indicate with a 0 or 1 whether to receive a completion event
  * @data: pointer to data to send
  *

--------------090804070801010203040209--



