Message-Id: <200403021952.i22JqWoV032392@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
In-Reply-To: <1078186424.2088.21.camel@tarm.stanford.edu>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-846930886-1078257313=:6281"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 12:06:07 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: casebolt@stanford.edu
Cc: linux1394-devel@lists.sourceforge.net

---1463798016-846930886-1078257313=:6281
Content-Type: TEXT/plain; charset=us-ascii

On  1 Mar, Tarmigan Casebolt wrote:
>> > Chipset: Via VT6306
>> > 
>> > More relevant dmesg (after plugging in three times):
>> >> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
>> >> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]
>> > MMIO=[fafff800-faffffff]  Max Packet=[2]
[...]
> Thanks, the patch worked and I can now mount the ipod as an hfsplus
> partition as `mount -t hfsplus /dev/sdb /mnt/ipod`

Would you please restore the original ohci1394.c and then test
the new patch attached here?

Instead of overwriting max_packet with a fixed value, this patch
merely changes the order of OHCI register reads and writes. Maybe
the VT6306 r46 and the Linux driver don't agree on a certain
sentence in the OHCI specification.

Thank you very much,
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/

---1463798016-846930886-1078257313=:6281
Content-Type: TEXT/plain; name="maxpacket.diff"
Content-Disposition: attachment; filename="maxpacket.diff"

--- ohci1394.c.orig	2004-03-01 20:29:15.000000000 +0100
+++ ohci1394.c	2004-03-02 20:45:16.276347968 +0100
@@ -539,10 +539,6 @@
 	/* Set the Config ROM mapping register */
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->csr_config_rom_bus);
 
-	/* Now get our max packet size */
-	ohci->max_packet_size = 
-		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
-
 	/* Don't accept phy packets into AR request context */ 
 	reg_write(ohci, OHCI1394_LinkControlClear, 0x00000400);
 
@@ -595,6 +591,10 @@
 	/* Enable link */
 	reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_linkEnable);
 
+	/* Now get our max packet size */
+	ohci->max_packet_size = 
+		1<<(((reg_read(ohci, OHCI1394_BusOptions)>>12)&0xf)+1);
+
 	buf = reg_read(ohci, OHCI1394_Version);
 #ifndef __sparc__
 	sprintf (irq_buf, "%d", ohci->dev->irq);

---1463798016-846930886-1078257313=:6281--



