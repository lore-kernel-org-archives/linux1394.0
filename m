Subject: Re: Another must-fix: sbp2 and firewire hard disk crashes hard.
From: Torrey Hoffman <thoffman@arnor.net>
In-Reply-To: <3EDE870C.1EFA566C@digeo.com>
References: <1054770509.1198.79.camel@torrey.et.myrio.com>
	 <3EDE870C.1EFA566C@digeo.com>
Message-Id: <1054838369.1737.11.camel@torrey.et.myrio.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 11:40:17 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@digeo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-06-04 at 16:55, Andrew Morton wrote:
> Torrey Hoffman wrote:
> > 
> > as soon as the SBP2 driver in
> > 2.5.(recent) sees my firewire drive, either during kernel boot or later
> > if I turn on / plug in the drive, the system crashes and dumps a
> > seemingly endless stack trace.
> 
> Please apply the below patch, which should prevent the info
> from scrolling away.  Then send a full report to
> linux1394-devel@lists.sourceforge.net

Thanks!

I applied the patch to 2.5.70-bk9 and booted my system with a firewire
drive powered up and plugged in.  During boot I got the following:

ohci1394: $Rev: 938 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 10 for device 02:0b.0
PCI: Sharing IRQ 10 with 02:01.0
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[e8201000-e82017ff]  Max Packet=[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040630000001c47]
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
Linux Tulip driver version 1.1.13 (May 11, 2002)
PCI: Found IRQ 9 for device 02:09.0
PCI: Sharing IRQ 9 with 00:1f.2
tulip0:  MII transceiver #1 config 3000 status 7829 advertising 01e1.
eth0: Lite-On 82c168 PNIC rev 32 at 0xe888f800, 00:A0:CC:D2:4A:8A, IRQ 9.
eth0: Setting full-duplex based on MII#1 link partner capability of 41e1.
Slab corruption: start=e6bc8718, expend=e6bc8777, problemat=e6bc8748
Last user: [<e88b81cc>](free_hpsb_packet+0x2c/0x40 [ieee1394])
Data: ************************************************D5 D6 D6 D6 01 00 00 00 ***************************************A5 
Next: 71 F0 2C .CC 81 8B E8 71 F0 2C .....................
slab error in check_poison_obj(): cache `hpsb_packet': object was modified after freeing
Call Trace:
 [<c013711b>] check_poison_obj+0x15b/0x1b0
 [<c013731c>] slab_destroy+0x1ac/0x1c0


Hopefully this will help track down the problem.  

I am eager to help get this stuff working and have a variety of firewire
equipment to test with - two different IDE-to-fw enclosures, one of
which supports 48-bit LBA and has a 250 GB drive in it, a Lucent-based
FW card, a VIA based fw card...  I plan to put an IDE CDRW drive in the
other IDE enclosure and test with that too.  I'm happy to try out
experimental patches and kernels, just ask...

Torrey Hoffman
thoffman@arnor.net






