Message-Id: <200305042118.h44LIsxF001745@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 hotplugging
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  4 14:20:12 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When hotplug executes 'modprobe sbp2' (which in turn has to
modprobe scsi_mod here first), several hotplug add events in fast
sequence may produce the following insmod error.

While this seems to be merely a cosmetic problem, doesn't it
perhaps indicate a deeper problem with the module initialization
of sbp2 or of scsi_mod?

May  4 19:42:07 york kernel: ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
May  4 19:42:07 york kernel: ohci1394_0: Unexpected PCI resource length of 1000!
May  4 19:42:07 york kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[10800000-108007ff]  Max Packet=[1024]
May  4 19:42:07 york kernel: ieee1394: Device added: Node[00:1023]  GUID[0001041010004beb]  ["DViCO" ]
May  4 19:42:07 york kernel: ieee1394: Device added: Node[01:1023]  GUID[0001d2000003534e]  [Oxford Semiconductor Ltd.   ]
May  4 19:42:07 york kernel: ieee1394: Device added: Node[02:1023]  GUID[00a0b80300002142]  [LSI Logic]
May  4 19:42:07 york kernel: ieee1394: Host added: Node[03:1023]  GUID[00d0f5200800613d]  [Linux OHCI-1394]
May  4 19:42:08 york kernel: SCSI subsystem driver Revision: 1.00
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_command_size
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_device_types
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_unregister_module
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_register
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_register_module
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol print_command
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: unresolved symbol scsi_hostlist
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: insmod /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o failed
May  4 19:42:08 york insmod: /lib/modules/2.4.21-rc1/kernel/drivers/ieee1394-913/sbp2.o: insmod sbp2 failed
May  4 19:42:08 york kernel: ieee1394: ConfigROM quadlet transaction error for node 04:1023
May  4 19:42:08 york kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
May  4 19:42:08 york kernel: ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
May  4 19:42:08 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:42:08 york kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [1024]
May  4 19:42:08 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:42:08 york kernel: ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [1024]
May  4 19:42:09 york kernel: scsi singledevice 0 0 0 0
May  4 19:42:09 york kernel:   Vendor: "DViCO"   Model: MOMOBAY CX-1      Rev: REV2
May  4 19:42:09 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 02
May  4 19:42:09 york kernel: scsi singledevice 0 0 1 0
May  4 19:42:09 york kernel:   Vendor: Maxtor 4  Model: G120J6            Rev:     
May  4 19:42:09 york kernel:   Type:   Direct-Access                      ANSI SCSI revision: 06
May  4 19:42:09 york kernel: ieee1394: sbp2: Logged into SBP-2 device
May  4 19:42:09 york kernel: ieee1394: sbp2: Node[02:1023]: Max speed [S400] - Max payload [1024]
May  4 19:42:10 york kernel: scsi singledevice 0 0 2 0
May  4 19:42:10 york kernel:   Vendor: TEAC      Model: CD-W516EB         Rev: 1.0A
May  4 19:42:10 york kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02



-- 
Stefan Richter
-=====-=--== -=-= --=--
http://arcgraph.de/sr/




