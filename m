Message-ID: <3DC6D9F4.6060906@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Bug in hpsb_make_writepacket
Content-Type: multipart/mixed;
 boundary="------------010309030503080802010404"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  4 12:36:11 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------010309030503080802010404
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

I found a bug in ieee1394_transactions.c (in the functions 
hpsb_make_writepacket and hpsb_make_readpacket). The fix is appended 
(for revision 657).

The problem is, that the length was always increased to the next 
multiple of 4. Therefore it was not possible to (for example) send a 
write block request with length 5 or a read block request with length 10.
There was another issue in hpsb_make_writepacket: We always wrote zero 
to the first quadlet _after_ the allocated data buffer. That is very 
dangerous.

BTW another question: Why did we remove the hpsb_make_writebpacket and 
hpsb_make_reqdbpacket functions? Why not allow a driver to send block 
requests with size 4? I know, that it does not make much sense to send 
block requests, if we can use a quadlet request; but if a driver 
developer decides, that he wants to use block requests even with length 
4, why not?

Manfred

--------------010309030503080802010404
Content-Type: text/plain;
 name="linux1394.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="linux1394.diff"

Index: ieee1394_transactions.c
===================================================================
--- ieee1394_transactions.c
+++ .svn/tmp/ieee1394_transactions.c.63084.00001.tmp	Mon Nov  4 21:23:04 2002
@@ -250,10 +250,7 @@
 	if (length == 0)
 		return NULL;
 
-	if (length % 4)
-		length += 4 - (length % 4);
-
-	packet = alloc_hpsb_packet(length);
+	packet = alloc_hpsb_packet(length + (length % 4 ? 4 - (length % 4) : 0));
 	if (!packet)
 		return NULL;
 
@@ -281,14 +278,13 @@
 	if (length == 0)
 		return NULL;
 
-	if (length % 4)
-		length += 4 - (length % 4);
-
-	packet = alloc_hpsb_packet(length);
+	packet = alloc_hpsb_packet(length + (length % 4 ? 4 - (length % 4) : 0));
 	if (!packet)
 		return NULL;
 
-	packet->data[length >> 2] = 0;
+	if (length % 4) { /* zero padding bytes */
+		packet->data[length >> 2] = 0;
+	}
 	packet->host = host;
 	packet->node_id = node;
 

--------------010309030503080802010404--




