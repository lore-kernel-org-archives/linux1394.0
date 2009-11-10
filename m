Date: Tue, 10 Nov 2009 20:56:19 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFT patch] firewire: ohci: set cycleStart for IT like in ohci1394
Message-ID: <tkrat.ce10425bcb806a98@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,
here is a simple patch which changes firewire-ohci to behave (more) like
ohci1394 in case of iso transmit with start-on-cycle feature.  This is
just for you to test whether it's an improvement on the ffado front.

(I don't see why userspace shouldn't be able to specify the whole
seconds part of the start cycle.  However, it can't hurt to test.)
---
 drivers/firewire/ohci.c |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

Index: linux-2.6.31.4/drivers/firewire/ohci.c
===================================================================
--- linux-2.6.31.4.orig/drivers/firewire/ohci.c
+++ linux-2.6.31.4/drivers/firewire/ohci.c
@@ -1981,16 +1981,23 @@ static int ohci_start_iso(struct fw_iso_
 {
 	struct iso_context *ctx = container_of(base, struct iso_context, base);
 	struct fw_ohci *ohci = ctx->context.ohci;
-	u32 control, match;
+	u32 control, match, seconds;
 	int index;
 
 	if (ctx->base.type == FW_ISO_CONTEXT_TRANSMIT) {
 		index = ctx - ohci->it_context_list;
 		match = 0;
-		if (cycle >= 0)
+		if (cycle >= 0) {
+			/*
+			 * Take whole seconds from current cycle timer and
+			 * advance by 1 second.  Take subseconds from caller.
+			 */
+			seconds = (reg_read(ohci,
+				OHCI1394_IsochronousCycleTimer) >> 25) + 1;
 			match = IT_CONTEXT_CYCLE_MATCH_ENABLE |
-				(cycle & 0x7fff) << 16;
-
+				(seconds & 0x3) << 29 |
+				(cycle & 0x1fff) << 16;
+		}
 		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 1 << index);
 		reg_write(ohci, OHCI1394_IsoXmitIntMaskSet, 1 << index);
 		context_run(&ctx->context, match);

-- 
Stefan Richter
-=====-==--= =-== -=-=-
http://arcgraph.de/sr/




