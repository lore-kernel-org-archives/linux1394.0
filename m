Message-Id: <200403011948.i21Jm10f016161@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
In-Reply-To: <1078107845.3951.31.camel@tarm.stanford.edu>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1078170642=:6281"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 12:01:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: casebolt@stanford.edu
Cc: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1078170642=:6281
Content-Type: TEXT/plain; charset=us-ascii

On 29 Feb, Tarmigan Casebolt wrote:
> I get the following error when I plug in my ipod:
>> ohci1394: fw-host0: Transmit packet size 8 is too big
[...]
> Chipset: Via VT6306
> 
> More relevant dmesg (after plugging in three times):
>> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
>> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]
> MMIO=[fafff800-faffffff]  Max Packet=[2]

This has recently discussed:
http://marc.theaimsgroup.com/?l=linux1394-devel&m=107765260503352&w=2

Please apply the attached patch and tell us how it works.
If it works, post the additional line that is logged just after
the above "greeting message" of the OHCI driver as well as all
messages from the sbp2 driver. With your help we might be able to
fix this permanently.

Apply the patch like this:
  cd /usr/src/linux-2.6.4-rc1/drivers/ieee1394
  patch -bp0 < ~/maxpacket.diff
(The 'b' parameter just makes a copy of the file to be patched
first.) Then recompile/ reinstall/ reload the 1394 drivers.
-- 
Stefan Richter
-=====-=-=-- --== ----=
http://arcgraph.de/sr/

---1463798016-1804289383-1078170642=:6281
Content-Type: TEXT/plain; name="maxpacket.diff"
Content-Disposition: attachment; filename="maxpacket.diff"

--- ohci1394.c.orig	2004-03-01 20:29:15.000000000 +0100
+++ ohci1394.c	2004-03-01 20:45:27.652342096 +0100
@@ -606,10 +606,16 @@
 	      ((((buf) >> 16) & 0xf) + (((buf) >> 20) & 0xf) * 10),
 	      ((((buf) >> 4) & 0xf) + ((buf) & 0xf) * 10), irq_buf,
 	      pci_resource_start(ohci->dev, 0),
 	      pci_resource_start(ohci->dev, 0) + OHCI1394_REGISTER_SIZE - 1,
 	      ohci->max_packet_size);
+      
+	if (ohci->max_packet_size < 512) {
+		PRINT(KERN_INFO, ohci->id, "vendor %x device %x - enforcing Max Packet=[2048]",
+		      ohci->dev->vendor, ohci->dev->device);
+		ohci->max_packet_size = 2048;
+	}
 }
 
 /* 
  * Insert a packet in the DMA fifo and generate the DMA prg
  * FIXME: rewrite the program in order to accept packets crossing

---1463798016-1804289383-1078170642=:6281--



