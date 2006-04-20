Message-ID: <4447D45A.90808@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [patch] replace modulo operation by branch in libraw1394
Content-Type: multipart/mixed;
 boundary="------------070905060808070707010603"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 20 11:36:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------070905060808070707010603
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

The title says it all I guess.

replaces anu modulo operator that is called after an increment-by-one by 
a branch based equivalent. This compiles into more efficient code on x86.

applies against current SVN.

Pieter

--------------070905060808070707010603
Content-Type: text/x-patch;
 name="remove-modulo-operator.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="remove-modulo-operator.patch"

Index: src/iso.c
===================================================================
--- src/iso.c	(revision 165)
+++ src/iso.c	(working copy)
@@ -328,9 +328,16 @@
 		
 		/* advance packet cursors and cycle counter */
 		stat->n_packets--;
-		handle->next_packet = (handle->next_packet + 1) % stat->config.buf_packets;
-		if(stat->xmit_cycle != -1)
-			stat->xmit_cycle = (stat->xmit_cycle + 1) % 8000;
+
+		handle->next_packet++;
+		if(handle->next_packet >= stat->config.buf_packets)
+			handle->next_packet=0;
+		if(stat->xmit_cycle != -1) {
+			stat->xmit_cycle++;
+			if(stat->xmit_cycle >= 8000) 
+				stat->xmit_cycle = 0;
+		}
+
 		packets.n_packets++;
 
 		if(disp == RAW1394_ISO_DEFER) {
@@ -416,10 +423,16 @@
 		return -1;
 
 	stat->n_packets--;
-	handle->next_packet = (handle->next_packet + 1) % stat->config.buf_packets;
-	if(stat->xmit_cycle != -1)
-		stat->xmit_cycle = (stat->xmit_cycle + 1) % 8000;
 
+	handle->next_packet++;
+	if(handle->next_packet >= stat->config.buf_packets)
+		handle->next_packet=0;
+	if(stat->xmit_cycle != -1) {
+		stat->xmit_cycle++;
+		if(stat->xmit_cycle >= 8000) 
+			stat->xmit_cycle = 0;
+	}
+
 	return 0;
 }
 

--------------070905060808070707010603--



