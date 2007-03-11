Date: Sun, 11 Mar 2007 22:44:21 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 02/11] ieee1394: ohci1394: optimize devctl
	RECV_SET_CHANNEL_MASK
In-Reply-To: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
Message-ID: <tkrat.bbe5757f6df760dc@s5r6.in-berlin.de>
References: <tkrat.a0e98029eed77020@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Combine 64 MMIO writes to 4 MMIO writes.  It is only used by an ioctl
through raw1394 though, i.e. not in a hot path.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

 drivers/ieee1394/ohci1394.c |   27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)


Index: linux/drivers/ieee1394/ohci1394.c
===================================================================
--- linux.orig/drivers/ieee1394/ohci1394.c
+++ linux/drivers/ieee1394/ohci1394.c
@@ -1444,23 +1444,18 @@ static void ohci_iso_recv_change_channel
 
 static void ohci_iso_recv_set_channel_mask(struct hpsb_iso *iso, u64 mask)
 {
-	struct ohci_iso_recv *recv = iso->hostdata;
-	int i;
+	struct ti_ohci *ohci = ((struct ohci_iso_recv *)iso->hostdata)->ohci;
+	u32 m;
 
-	for (i = 0; i < 64; i++) {
-		if (mask & (1ULL << i)) {
-			if (i < 32)
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoSet, (1 << i));
-			else
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiSet, (1 << (i-32)));
-		} else {
-			if (i < 32)
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskLoClear, (1 << i));
-			else
-				reg_write(recv->ohci, OHCI1394_IRMultiChanMaskHiClear, (1 << (i-32)));
-		}
-	}
-	reg_flush(recv->ohci);
+	m = mask & 0xffffffff;
+	reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet, m);
+	reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, ~m);
+
+	m = mask >> 32;
+	reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet, m);
+	reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, ~m);
+
+	reg_flush(ohci);
 }
 
 static int ohci_iso_recv_start(struct hpsb_iso *iso, int cycle, int tag_mask, int sync)


-- 
Stefan Richter
-=====-=-=== --== -=-==
http://arcgraph.de/sr/




