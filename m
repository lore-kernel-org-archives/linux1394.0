Subject: 2.6.3 kernel recognizes 2 of 3 FW devices, but not Western Digital
	HD
From: James J Myers <myersjj@pacbell.net>
Message-Id: <1077342814.2117.4.camel@jjmhome>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 20 22:01:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm using 2.6.3 kernel and can now finally access 2 of my 3 firewire
devices, but the system still does not recognize my Western Digital
firewire HD.  Below is dmesg output...
At the bottom is the result from gscanbus force bus reset.
Seems to get all zeroes from WD HD.

Any ideas what to do or patch to work with the WD HD??

sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[18] 
MMIO=[cf001000-cf0017ff]  Max Packet=[1024]
Badness in ohci_hw_csr_reg at drivers/ieee1394/ohci1394.c:3251
Call Trace:
 [<e8911065>] ohci_hw_csr_reg+0xa4/0xa6 [ohci1394]
 [<e88f3d3e>] host_reset+0x118/0x124 [ieee1394]
 [<e88f345e>] highlevel_host_reset+0x7b/0x7d [ieee1394]
 [<e890fa01>] ohci_irq_handler+0x333/0x729 [ohci1394]
 [<c012bfa9>] update_wall_time+0xb/0x34
 [<c010cd7b>] handle_IRQ_event+0x21/0x43
 [<c010d146>] do_IRQ+0x107/0x20e

ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0010b920007a2273]
ieee1394: Node added: ID:BUS[0-02:1023]  GUID[0001f30240001be7]
ieee1394: Host added: ID:BUS[0-03:1023]  GUID[0090a94000003903]
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-01:1023: Max speed [S400] - Max payload [1024]
  Vendor: Maxtor    Model: 5000XT            Rev: 0100
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 490232832 512-byte hdwr sectors (250999 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: sda1
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0
ieee1394: sbp2: Node 0-02:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-02:1023: Max speed [S400] - Max payload [1024]

ieee1394: sbp2: aborting sbp2 command
0x12 00 00 00 24 00 
  Vendor: QPS       Model: CRD-BP1500P       Rev: 6z34
  Type:   CD-ROM                             ANSI SCSI revision: 02
Attached scsi generic sg1 at scsi0, channel 0, id 1, lun 0,  type 5

raw1394: /dev/raw1394 device initialized
ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-01:1023: Max speed [S400] - Max payload [1024]
ieee1394: sbp2: Reconnected to SBP-2 device
ieee1394: sbp2: Node 0-02:1023: Max speed [S400] - Max payload [1024]
ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
ieee1394: sbp2: Error reconnecting to SBP-2 device - reconnect failed
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-01:1023: Max speed [S400] - Max payload [1024]
ieee1394: sbp2: Reconnected to SBP-2 device
ieee1394: sbp2: Node 0-02:1023: Max speed [S400] - Max payload [1024]




