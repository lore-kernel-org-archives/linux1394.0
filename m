Message-ID: <445FACBD.6010903@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net> <200604210052.40948.dan@dennedy.org>
In-Reply-To: <200604210052.40948.dan@dennedy.org>
Content-Type: multipart/mixed;
 boundary="------------070100020706090506010503"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  8 13:41:01 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------070100020706090506010503
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Dan Dennedy wrote:
> On Thursday 20 April 2006 14:32, Jens Maurer wrote:
> 
>>Stefan Richter wrote:
>>
>>>How about a helper like this?
>>>
>>>/* more efficient than "i = (i + 1) % w" */
>>>#define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while
>>>(0)
>>
>>I would rather suggest an inline function.  Macros that evaluate
>>their arguments more than once are surprising.
> 
> 
> As the maintainer, I would appreciate an updated patch using an inline 
> function. Thanks.
> 

Would this be ok as "static inline" patch?

Pieter

--------------070100020706090506010503
Content-Type: text/x-patch;
 name="remove-modulo.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="remove-modulo.patch"

Index: src/iso.c
===================================================================
--- src/iso.c	(revision 165)
+++ src/iso.c	(working copy)
@@ -22,6 +22,18 @@
 #include "kernel-raw1394.h"
 #include "raw1394_private.h"
 
+/* This implements
+   x = (x+1) % n
+   using a branch based implementation
+ */
+static inline int increment_and_wrap(int x, int n)
+{
+  ++x;
+  if (x >= n)
+    x = 0;
+  return x;
+}
+
 /* old ISO API - kept for backwards compatibility */
 
 static int do_iso_listen(struct raw1394_handle *handle, int channel)
@@ -328,9 +340,9 @@
 		
 		/* advance packet cursors and cycle counter */
 		stat->n_packets--;
-		handle->next_packet = (handle->next_packet + 1) % stat->config.buf_packets;
+		handle->next_packet = increment_and_wrap(handle->next_packet, stat->config.buf_packets);
 		if(stat->xmit_cycle != -1)
-			stat->xmit_cycle = (stat->xmit_cycle + 1) % 8000;
+			stat->xmit_cycle = increment_and_wrap(stat->xmit_cycle, 8000);
 		packets.n_packets++;
 
 		if(disp == RAW1394_ISO_DEFER) {
@@ -416,9 +428,9 @@
 		return -1;
 
 	stat->n_packets--;
-	handle->next_packet = (handle->next_packet + 1) % stat->config.buf_packets;
+	handle->next_packet = increment_and_wrap(handle->next_packet, stat->config.buf_packets);
 	if(stat->xmit_cycle != -1)
-		stat->xmit_cycle = (stat->xmit_cycle + 1) % 8000;
+		stat->xmit_cycle = increment_and_wrap(stat->xmit_cycle, 8000);
 
 	return 0;
 }

--------------070100020706090506010503--



