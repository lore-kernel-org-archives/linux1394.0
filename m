Subject: Should the SBP-2 problems be gone with r1125?
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040201130915.GL868@phunnypharm.org>
References: <20040201130915.GL868@phunnypharm.org>
Message-Id: <1076258912.14303.6.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  8 08:46:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After catching up with last weeks mails I thought I should give
the latest release from the SVN repo (r1125) a try. As far as I can see
it doesn't fix the sbp-2 problems reported on the list. Should they be
fixed? To get my CD-RW working I still have to comment out lines 609-610
from sbp2.c.

With the 'fix':

Feb  8 17:39:54 paragon kernel: ohci1394: $Rev: 1125 $ Ben Collins
<bcollins@debian.org>
Feb  8 17:39:54 paragon kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI):
IRQ=[20]  MMIO=[feaff800-feafffff]  Max Packet=[2048]
Feb  8 17:39:54 paragon kernel: ohci1394: fw-host1: OHCI-1394 1.1 (PCI):
IRQ=[20]  MMIO=[feaff000-feaff7ff]  Max Packet=[2048]
Feb  8 17:39:57 paragon ieee1394.agent[13552]: ... no drivers for
IEEE1394 product 0x000000/0x000000/0x000000
Feb  8 17:39:57 paragon kernel: sbp2: $Rev: 1125 $ Ben Collins
<bcollins@debian.org>
Feb  8 17:39:57 paragon kernel: scsi4 : SCSI emulation for IEEE-1394
SBP-2 Devices
Feb  8 17:40:18 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Feb  8 17:40:19 paragon kernel: ieee1394: sbp2: Logged into SBP-2 device
Feb  8 17:40:19 paragon kernel: ieee1394: sbp2: Node 1-00:1023: Max
speed [S400] - Max payload [2048]
Feb  8 17:40:19 paragon kernel:   Vendor: PLEXTOR   Model: CD-R  
PX-W2410A  Rev: 1.04
Feb  8 17:40:19 paragon kernel:   Type:  
CD-ROM                             ANSI SCSI revision: 02
Feb  8 17:40:19 paragon scsi.agent[13585]: cdrom at
/devices/legacy/host4/4:0:0:0
Feb  8 17:40:19 paragon kernel: sr0: scsi3-mmc drive: 40x/40x writer
cd/rw xa/form2 cdda tray
Feb  8 17:40:20 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login failed
Feb  8 17:40:20 paragon devlabel: devlabel service started/restarted

Jurgen






