Date: Fri, 20 Apr 2007 13:59:54 +0200
Subject: [PATCH] ohci1394: remove unnecessary rcvPhyPkt bit flipping in
	LinkControl register
Message-ID: <20070420115954.GA3045@chrom.inf.tu-dresden.de>
MIME-Version: 1.0
From: Bernhard Kauer <kauer@os.inf.tu-dresden.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

Remove the unneeded code that clears, sets and again clears the
rcvPhyPkt bit in the ohci1394 LinkControl register in ohci_initialize().


Signed-off-by: Bernhard Kauer <kauer@os.inf.tu-dresden.de>

---


--- ohci1394.c.orig	2007-04-20 13:24:28.000000000 +0200
+++ ohci1394.c	2007-04-20 13:24:43.000000000 +0200
@@ -508,9 +508,8 @@ static void ohci_initialize(struct ti_oh
 	/* Set up self-id dma buffer */
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
 
-	/* enable self-id and phys */
-	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_RcvSelfID |
-		  OHCI1394_LinkControl_RcvPhyPkt);
+	/* enable self-id */
+	reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_RcvSelfID);
 
 	/* Set the Config ROM mapping register */
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->csr_config_rom_bus);
@@ -519,9 +518,6 @@ static void ohci_initialize(struct ti_oh
 	ohci->max_packet_size =
 		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
 		
-	/* Don't accept phy packets into AR request context */
-	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
-
 	/* Clear the interrupt mask */
 	reg_write(ohci, OHCI1394_IsoRecvIntMaskClear, 0xffffffff);
 	reg_write(ohci, OHCI1394_IsoRecvIntEventClear, 0xffffffff);




