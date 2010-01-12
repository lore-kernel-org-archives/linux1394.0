Date: Tue, 12 Jan 2010 17:31:05 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 10935] fw-ohci: ALi M52xx unsupported  
In-Reply-To: <4B12B850.2060406@s5r6.in-berlin.de>
Message-ID: <tkrat.17d80b4c2c0b9982@s5r6.in-berlin.de>
References: <4B12B850.2060406@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugzilla-daemon@bugzilla.kernel.org

On 29 Nov, Stefan Richter wrote:
> Today I did a few more tests with my ALi M5271 based Belkin PCI card.
> The issue is _not_ that we wouldn't clear the busReset IRQ event bit.
> This bit /is/ cleared as intended when the very first selfID complete
> event is handled.
> 
> Rather, the problem is that after this first selfID complete event,
> neither the AR response DMA nor the selfID receive DMA do anything
> anymore.  The AR context control register still looks OK though.  Also,
> a bus reset because something is plugged in or out does switch
> IntEventSet.busReset back on --- it's just that no AR or selfID events
> come in anymore, nor is the contents of the selfID receive DMA buffer
> updated.
[...]
> The remote PC receives a selfID packet
> from the ALi M5271 which looks good.  It goes on to attempt to read the
> ALi's config ROM.  All of the remote node's read requests to
> 0xffff'f000'0400 are going out with ack_pending --- but not seen by
> firewire-ohci on the local node, hence not answered by any response.
> 
> Vice versa, the remote node does not receive requests from the ALi node,
> which means that the AT DMA on the ALi is obviously dead too.  However,
> I checked that the contextControl.run bit is indeed switched on when
> firewire-ohci queues requests for the AT context.

Just for the record, at that time I also tried the following addition to
firewire-ohci which fiddles with PHY port registers like ohci1394 does.
However, this did *not* help with the ALi card.
---
 drivers/firewire/ohci.c |   47 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

Index: linux-2.6.32-rc7/drivers/firewire/ohci.c
===================================================================
--- linux-2.6.32-rc7.orig/drivers/firewire/ohci.c
+++ linux-2.6.32-rc7/drivers/firewire/ohci.c
@@ -483,6 +483,52 @@ static int ohci_update_phy_reg(struct fw
 	return 0;
 }
 
+static int get_phy_reg(struct fw_ohci *ohci, int addr)
+{
+	int val;
+
+	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
+	flush_writes(ohci);
+	msleep(2);
+	val = reg_read(ohci, OHCI1394_PhyControl);
+	if ((val & OHCI1394_PhyControl_ReadDone) == 0) {
+		fw_error("failed to get phy reg bits\n");
+		return -EBUSY;
+	}
+
+	return OHCI1394_PhyControl_ReadData(val);
+}
+
+static int set_phy_reg(struct fw_ohci *ohci, int addr, int val)
+{
+	reg_write(ohci, OHCI1394_PhyControl,
+		  OHCI1394_PhyControl_Write(addr, val));
+	flush_writes(ohci);
+	msleep(2);
+	val = reg_read(ohci, OHCI1394_PhyControl);
+	if ((val & OHCI1394_PhyControl_WriteDone) != 0) {
+		fw_error("failed to set phy reg bits\n");
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static void enable_phy_ports(struct fw_ohci *ohci)
+{
+	int i, num_ports, status;
+
+	num_ports = get_phy_reg(ohci, 2) & 0xf;
+	for (i = 0; i < num_ports; i++) {
+		set_phy_reg(ohci, 7, i);
+		status = get_phy_reg(ohci, 8);
+		if (status < 0)
+			break;
+		if (status & 0x20)
+			set_phy_reg(ohci, 8, status & ~1);
+	}
+}
+
 static int ar_context_add_page(struct ar_context *ctx)
 {
 	struct device *dev = ctx->ohci->card.device;
@@ -1653,6 +1699,7 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_linkEnable |
 		  OHCI1394_HCControl_BIBimageValid);
 	flush_writes(ohci);
+	enable_phy_ports(ohci);
 
 	/*
 	 * We are ready to go, initiate bus reset to finish the

-- 
Stefan Richter
-=====-==-=- ---= -==--
http://arcgraph.de/sr/




