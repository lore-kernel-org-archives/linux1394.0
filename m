Message-ID: <41B1EBF7.1090009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: [PATCH] ohci1394.c: duplicate code in ohci_initialize()
Content-Type: multipart/mixed;
 boundary="------------050809050408070409030400"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 08:55:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------050809050408070409030400
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

In trunk/ohci1394.c, duplicate code has slipped in which sets 
max_packet_size to 512 and prints a log notice. See "Serial EEPROM 
Sanity check" further down in ohci_initialize(). Since the latter code 
is more appropriate, the former is deleted by the attached patch.
-- 
Stefan Richter
-=====-=-=-- ==-- ---==
http://arcgraph.de/sr/

--------------050809050408070409030400
Content-Type: text/x-patch;
 name="trunk_ohci1394__dup_in_ohci_initialize.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="trunk_ohci1394__dup_in_ohci_initialize.diff"

--- ohci1394.c.orig	2004-08-07 13:48:15.000000000 +0200
+++ ohci1394.c	2004-12-04 17:50:54.067541464 +0100
@@ -515,12 +515,6 @@
 	/* Now get our max packet size */
 	ohci->max_packet_size =
 		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
-
-	if (ohci->max_packet_size < 512) {
-		HPSB_ERR("warning: Invalid max packet size of %d, setting to 512",
-			     ohci->max_packet_size);
-		ohci->max_packet_size = 512;
-	}
 		
 	/* Don't accept phy packets into AR request context */
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);

--------------050809050408070409030400--



