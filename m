From: James Klicman <james@klicman.org>
Subject: Deadlock appears fixed
Message-ID: <20030208185740.GB2583@plasma.fission.fusion.megatomic.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 10:59:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I was experiencing consistent OS lockup/freeze when copying data from
one 1394 drive to another 1394 drive. Copying to/from a single 1394
drive seemed to worked OK though I did not stress-test this.

System info:
Linux...: 2.4.19 SMP
Hardware: IOI 1394LPSA

After seeing the patch submitted by Sancho Dauskardt, I upgraded to
last evening's nightly. This version doe not lockup/freeze during
1394->1394 copies. However, judging by the following kernel messages
there still may be some issues.

-James

ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[24]  MMIO=[f1efb800-f1efbfff]  Max Packet=[2048]
ieee1394: SelfID completion called outside of bus reset!
ieee1394: Device added: Node[00:1023]  GUID[0001d20000014f11]  [Oxford Semiconductor Ltd.   ]
ieee1394: Device added: Node[01:1023]  GUID[0001a30000050da0]  [Genesys Logic]
ieee1394: Host added: Node[02:1023]  GUID[00027a08000025b4]  [Linux OHCI-1394]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [2048]
scsi4 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
$Rev$ James Goodwin <jamesg@filanet.com>
SBP-2 module load options:
- Max speed supported: S400
- Max sectors per I/O supported: 255
- Max outstanding commands supported: 8
- Max outstanding commands per lun supported: 1
- Serialized I/O (debug): no
- Exclusive login: yes
  Vendor: IBM-DJSA  Model: -220              Rev:     
  Type:   Direct-Access                      ANSI SCSI revision: 06
  Vendor: WDC WD80  Model: 0BB-00CAA1        Rev: 0.01
  Type:   Direct-Access                      ANSI SCSI revision: 02
Attached scsi disk sde at scsi4, channel 0, id 0, lun 0
Attached scsi disk sdf at scsi4, channel 0, id 1, lun 0
SCSI device sde: 39070080 512-byte hdwr sectors (20004 MB)
 sde: sde1
SCSI device sdf: 156301488 512-byte hdwr sectors (80026 MB)
 sdf: sdf1
XFS mounting filesystem sd(8,81)
Ending clean XFS mount for filesystem: sd(8,81)
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 07 01 77 c1 00 00 20 00 
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 08 93 7d 79 00 00 08 00 
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: aborting sbp2 command
Read (10) 00 01 1e fb 5f 00 00 08 00 
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 06 0d 18 e1 00 00 10 00 
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00 
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset



