From: "David W. Kletzli Jr." <kletzli@comcast.net>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
References: <20040221040139.13438.qmail@web21401.mail.yahoo.com>
In-Reply-To: <20040221040139.13438.qmail@web21401.mail.yahoo.com>
MIME-Version: 1.0
Message-Id: <200402221949.17582.kletzli@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 22 16:58:01 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Secure Z <securez1984@yahoo.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

I've never gotten ANY 1394 device to work since the 2.4.19 kernel on a Toshiba 
5105-S607.  IEEE1394.o seems to load fine, but ohci1394.o always has some 
sort of problem.  A runaway loop is always reported, as here.

On Friday 20 February 2004 23:01, Secure Z wrote:
> Stefan/Ben,
>
> I routinely try both methods when I test the daily SVN
> ieee1394 drivers. Method one involves soft booting
> into WinXP first; then rebooting into Linux. Method
> two involves setting noacpi upon bootup for my Toshiba
> 5105.
>
> Here's the typical output which is repeatable across
> many different kernel builds from 2.6.2 to 2.6.3.
>
> kernel 2.6.3 + SVN 2/16/03 ieee1394 drivers
>
> DMESG:
> ohci1394: $Rev: 1131 $ Ben Collins
> <bcollins@debian.org>
> ohci1394: fw-host0: Set PHY Reg timeout
> [0xffffffff/0x00004000/100]
> ohci1394: fw-host0: Runaway loop while stopping
> context: ...
> ohci1394: fw-host0: Runaway loop while stopping
> context: ...
> ohci1394: fw-host0: Runaway loop while stopping
> context: ...
> ohci1394: fw-host0: Runaway loop while stopping
> context: ...
> ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]
> MMIO=[30000800-30000fff]  Max Packet=[65536]
> ieee1394: Node manager called hpsb_create_hostinfo
> when hostinfo already exists
> ieee1394: NodeMgr: out of memory in add host
> sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
> raw1394: /dev/raw1394 device initialized
> ohci1394: fw-host0: Set PHY Reg timeout
> [0xffffffff/0x00004000/100]
>
> MESSAGES:
> Feb 20 21:33:46 noone ieee1394: Starting FireWire...
> Feb 20 21:33:46 noone ieee1394: FATAL: Module scsi_mod
> already in kernel.
> Feb 20 21:33:46 noone kernel: ohci1394: $Rev: 1131 $
> Ben Collins <bcollins@debian.org>
> Feb 20 21:33:46 noone kernel: PCI: Enabling device
> 0000:02:07.0 (0000 -> 0002)
> Feb 20 21:33:47 noone kernel: ohci1394: fw-host0: Set
> PHY Reg timeout [0xffffffff/0x00004000/100]
> Feb 20 21:33:47 noone kernel: ohci1394: fw-host0:
> Runaway loop while stopping context: ...
> Feb 20 21:33:47 noone last message repeated 3 times
> Feb 20 21:33:47 noone kernel: ohci1394: fw-host0:
> OHCI-1394 165.165 (PCI): IRQ=[11]
> MMIO=[30000800-30000fff]  Max Packet=[65536]
> Feb 20 21:33:47 noone kernel: ieee1394: Node manager
> called hpsb_create_hostinfo when hostinfo already
> exists
> Feb 20 21:33:47 noone kernel: ieee1394: NodeMgr: out
> of memory in add host
> Feb 20 21:33:47 noone kernel: sbp2: $Rev: 1130 $ Ben
> Collins <bcollins@debian.org>
> Feb 20 21:33:47 noone kernel: raw1394: /dev/raw1394
> device initialized
> Feb 20 21:33:47 noone ieee1394: ...you can use the
> device(s) now
> Feb 20 21:33:47 noone rc: Starting ieee1394:
> succeeded
> Feb 20 21:33:48 noone kernel: ohci1394: fw-host0: Set
> PHY Reg timeout [0xffffffff/0x00004000/100]
>
> Thanks
> Secure Z
>
> --- Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > On 17 Feb, Secure Z wrote:
> > > ohci1394: fw-host0: Set PHY Reg timeout
> >
> > [0xffffffff/0x00004000/100]
> >
> > > ohci1394: fw-host0: Runaway loop while stopping
> >
> > context: ...
> >
> > Could it help to boot with one or more of the usual
> > suspect
> > kernel options: noacpi, noapic, nolapic?
> > --
> > Stefan Richter
> > -=====-=-=-- --=- =-=--
> > http://arcgraph.de/sr/
>
> __________________________________
> Do you Yahoo!?
> Yahoo! Mail SpamGuard - Read only the mail you want.
> http://antispam.yahoo.com/tools
>
>
> -------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
> http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list Linux1394-user@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-user




