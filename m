Message-Id: <200403042224.i24MOpc1025507@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1714636915-1078439253=:6281"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  4 14:40:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1714636915-1078439253=:6281
Content-Type: TEXT/plain; charset=us-ascii

Finally.
Apply the portions you like.
-- 
Stefan Richter
-=====-=-=-- --== --=--
http://arcgraph.de/sr/

---1463798016-1714636915-1078439253=:6281
Content-Type: TEXT/plain; name="vt3606.diff"
Content-Disposition: attachment; filename="vt3606.diff"

Index: trunk/ohci1394.c
===================================================================
--- trunk/ohci1394.c	(revision 1181)
+++ trunk/ohci1394.c	(working copy)
@@ -539,8 +539,15 @@
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->csr_config_rom_bus);
 
 	/* Now get our max packet size */
-	ohci->max_packet_size = 
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
+	if (ohci->max_packet_size == 2 &&
+	    ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
+	    ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
+		PRINT(KERN_INFO, "VT6306 r46 workaround");
+		ohci->max_packet_size = 2048;
+		reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
+	}
 
 	/* Don't accept phy packets into AR request context */ 
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
Index: branches/linux-2.4/ohci1394.c
===================================================================
--- branches/linux-2.4/ohci1394.c	(revision 1181)
+++ branches/linux-2.4/ohci1394.c	(working copy)
@@ -547,8 +547,15 @@
 	ohci_init_config_rom(ohci);
 
 	/* Now get our max packet size */
-	ohci->max_packet_size = 
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
+	if (ohci->max_packet_size == 2 &&
+	    ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
+	    ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
+		PRINT(KERN_INFO, ohci->id, "VT6306 r46 workaround");
+		ohci->max_packet_size = 2048;
+		reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
+	}
 
 	/* Don't accept phy packets into AR request context */ 
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
Index: branches/config-rom-2.4/ohci1394.c
===================================================================
--- branches/config-rom-2.4/ohci1394.c	(revision 1181)
+++ branches/config-rom-2.4/ohci1394.c	(working copy)
@@ -1,4 +1,4 @@
-/*
+	/*
  * ohci1394.c - driver for OHCI 1394 boards
  * Copyright (C)1999,2000 Sebastien Rougeaux <sebastien.rougeaux@anu.edu.au>
  *                        Gord Peters <GordPeters@smarttech.com>
@@ -543,8 +543,15 @@
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->csr_config_rom_bus);
 
 	/* Now get our max packet size */
-	ohci->max_packet_size = 
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
+	if (ohci->max_packet_size == 2 &&
+	    ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
+	    ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
+		PRINT(KERN_INFO, ohci->id, "VT6306 r46 workaround");
+		ohci->max_packet_size = 2048;
+		reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
+	}
 
 	/* Don't accept phy packets into AR request context */ 
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
Index: branches/incr-bus-scan/ohci1394.c
===================================================================
--- branches/incr-bus-scan/ohci1394.c	(revision 1181)
+++ branches/incr-bus-scan/ohci1394.c	(working copy)
@@ -543,8 +543,15 @@
 	ohci_init_config_rom(ohci);
 
 	/* Now get our max packet size */
-	ohci->max_packet_size = 
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+	buf = reg_read(ohci, OHCI1394_BusOptions);
+	ohci->max_packet_size = 1<<(((buf>>12)&0xf)+1);
+	if (ohci->max_packet_size == 2 &&
+	    ohci->dev->vendor == PCI_VENDOR_ID_VIA &&
+	    ohci->dev->device == PCI_DEVICE_ID_VIA_6305 /*sic*/ ) {
+		PRINT(KERN_INFO, ohci->id, "VT6306 r46 workaround");
+		ohci->max_packet_size = 2048;
+		reg_write(ohci, OHCI1394_BusOptions, (buf & 0xffff0fff) | 0xa000);
+	}
 
 	/* Don't accept phy packets into AR request context */ 
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);

---1463798016-1714636915-1078439253=:6281--



