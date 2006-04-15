From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/7] ohci1394: set address range properties
In-Reply-To: <tkrat.8119ec771a2cd7e6@s5r6.in-berlin.de>
Message-ID: <tkrat.fd4f16ada3548b4f@s5r6.in-berlin.de>
References: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
 <tkrat.8119ec771a2cd7e6@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 14:17:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

ohci1394: set address range properties

This patch supplies the API extension introduced by patch
"ieee1394: extend lowlevel API for address range properties"
with proper addresses.

Also, the physical upper bound is now lowered to leave a window
for the middle address range.  This change affects only adapters
which actually have a programmable pysical upper bound register.
(Only ALi and Fujitsu adapters are known for this.  Most adapters
have a fixed bound at 4 GB.)  The middle address range is suitable
for posted writes.  The programmed physical upper bound is rather
arbitrarily chosen at 1 TeraByte.

AFAIK, PCILynx does not support physical DMA nor posted writes,
therefore no equivalent change in the pcilynx driver is necessary.

There is also a driver for GP2Lynx, although not in mainline Linux.
I assume this hardware does not support these OHCI features either.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: linux-2.6.17-rc1/drivers/ieee1394/ohci1394.h
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/ohci1394.h	2006-04-08 09:13:19.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/ohci1394.h	2006-04-15 21:52:45.000000000 +0200
@@ -443,6 +443,14 @@ static inline u32 reg_read(const struct 
 
 #define OHCI1394_TCODE_PHY               0xE
 
+/* Node offset map (phys DMA area, posted write area).
+ * The value of OHCI1394_PHYS_UPPER_BOUND_PROGRAMMED may be modified but must
+ * be lower than OHCI1394_MIDDLE_ADDRESS_SPACE.
+ */
+#define OHCI1394_PHYS_UPPER_BOUND_FIXED		0x000100000000ULL /* 4 GB */
+#define OHCI1394_PHYS_UPPER_BOUND_PROGRAMMED	0x010000000000ULL /* 1 TB */
+#define OHCI1394_MIDDLE_ADDRESS_SPACE		0xffff00000000ULL /* fixed */
+
 void ohci1394_init_iso_tasklet(struct ohci1394_iso_tasklet *tasklet,
 			       int type,
 			       void (*func)(unsigned long),
Index: linux-2.6.17-rc1/drivers/ieee1394/ohci1394.c
===================================================================
--- linux-2.6.17-rc1.orig/drivers/ieee1394/ohci1394.c	2006-04-14 13:20:46.000000000 +0200
+++ linux-2.6.17-rc1/drivers/ieee1394/ohci1394.c	2006-04-15 21:52:45.000000000 +0200
@@ -553,7 +553,8 @@ static void ohci_initialize(struct ti_oh
 	 * register content.
 	 * To actually enable physical responses is the job of our interrupt
 	 * handler which programs the physical request filter. */
-	reg_write(ohci, OHCI1394_PhyUpperBound, 0xffff0000);
+	reg_write(ohci, OHCI1394_PhyUpperBound,
+		  OHCI1394_PHYS_UPPER_BOUND_PROGRAMMED >> 16);
 
 	DBGMSG("physUpperBoundOffset=%08x",
 	       reg_read(ohci, OHCI1394_PhyUpperBound));
@@ -3414,6 +3415,14 @@ static int __devinit ohci1394_pci_probe(
 	host->csr.max_rec = (reg_read(ohci, OHCI1394_BusOptions) >> 12) & 0xf;
 	host->csr.lnk_spd = reg_read(ohci, OHCI1394_BusOptions) & 0x7;
 
+	if (phys_dma) {
+		host->low_addr_space =
+			(u64) reg_read(ohci, OHCI1394_PhyUpperBound) << 16;
+		if (!host->low_addr_space)
+			host->low_addr_space = OHCI1394_PHYS_UPPER_BOUND_FIXED;
+	}
+	host->middle_addr_space = OHCI1394_MIDDLE_ADDRESS_SPACE;
+
 	/* Tell the highlevel this host is ready */
 	if (hpsb_add_host(host))
 		FAIL(-ENOMEM, "Failed to register host with highlevel");





