Message-ID: <33206.142.161.187.135.1088214058.squirrel@mail2.plug.ca>
Subject: problem with ohci1394
From: syd@plug.ca
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 25 18:44:05 2004
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I thought this might be best sent to the devel list, as it appears to be a
problem with the module, but IANA Programmer, so I don't really know what
to make of it.

/sbin/lspci | grep IEEE:
00:0d.0 FireWire (IEEE 1394): NEC Corporation uPD72874 IEEE1394 OHCI 1.1
3-port PHY-Link Ctrlr (rev 01)

Here is some edited dmesg output:

Sound Blaster 16 soundcard not found or device busy
In case, if you have non-AWE card, try snd-sb16 module
pnp: Device 00:01.00 activated.
ohci1394: $Rev: 1203 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 0000:00:0d.0
PCI: Sharing IRQ 11 with 0000:01:00.0
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
MMIO=[f4000000-f40007ff]  Max Packet=[2048]
sbp2: $Rev: 1205 $ Ben Collins <bcollins@debian.org>
sbp2: $Rev: 1205 $ Ben Collins <bcollins@debian.org>
ohci1394: $Rev: 1203 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 0000:00:0d.0
PCI: Sharing IRQ 11 with 0000:01:00.0
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
MMIO=[f4000000-f40007ff]  Max Packet=[2048]
ohci1394: $Rev: 1203 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 0000:00:0d.0
PCI: Sharing IRQ 11 with 0000:01:00.0
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11] 
MMIO=[f4000000-f40007ff]  Max Packet=[2048]
Badness in ohci_hw_csr_reg at drivers/ieee1394/ohci1394.c:3148
 [<129dd2b7>] ohci_hw_csr_reg+0x69/0x82 [ohci1394]
 [<12a26603>] host_reset+0x64/0x103 [ieee1394]
 [<12a26035>] highlevel_host_reset+0x27/0x41 [ieee1394]
 [<129dc577>] ohci_irq_handler+0x528/0x57e [ohci1394]
 [<0211da74>] update_wall_time+0x9/0x31
 [<02107093>] handle_IRQ_event+0x21/0x41
 [<02107326>] do_IRQ+0xf3/0x169
 =======================
 [<129da172>] set_phy_reg+0xb1/0xb6 [ohci1394]
 [<129dabf1>] ohci_devctl+0xd4/0x47a [ohci1394]
 [<12a2b46d>] csr1212_generate_csr_image+0x1a5/0x1b4 [ieee1394]
 [<12a2311c>] hpsb_reset_bus+0x17/0x22 [ieee1394]
 [<12a24fc8>] delayed_reset_bus+0x0/0xb6 [ieee1394]
 [<0211dcab>] run_timer_softirq+0x10b/0x12a
 [<0211ae01>] __do_softirq+0x35/0x73
 [<0210790a>] do_softirq+0x46/0x4d
 =======================
 [<02107390>] do_IRQ+0x15d/0x169





