Message-ID: <20040221040139.13438.qmail@web21401.mail.yahoo.com>
From: Secure Z <securez1984@yahoo.com>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
In-Reply-To: <200402192314.i1JNESUA009647@einhorn.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 20 20:19:34 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Stefan/Ben,

I routinely try both methods when I test the daily SVN
ieee1394 drivers. Method one involves soft booting
into WinXP first; then rebooting into Linux. Method
two involves setting noacpi upon bootup for my Toshiba
5105.

Here's the typical output which is repeatable across
many different kernel builds from 2.6.2 to 2.6.3.

kernel 2.6.3 + SVN 2/16/03 ieee1394 drivers
 
DMESG:
ohci1394: $Rev: 1131 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
ieee1394: Node manager called hpsb_create_hostinfo
when hostinfo already exists
ieee1394: NodeMgr: out of memory in add host
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
 
MESSAGES:
Feb 20 21:33:46 noone ieee1394: Starting FireWire...
Feb 20 21:33:46 noone ieee1394: FATAL: Module scsi_mod
already in kernel.
Feb 20 21:33:46 noone kernel: ohci1394: $Rev: 1131 $
Ben Collins <bcollins@debian.org>
Feb 20 21:33:46 noone kernel: PCI: Enabling device
0000:02:07.0 (0000 -> 0002)
Feb 20 21:33:47 noone kernel: ohci1394: fw-host0: Set
PHY Reg timeout [0xffffffff/0x00004000/100]
Feb 20 21:33:47 noone kernel: ohci1394: fw-host0:
Runaway loop while stopping context: ...
Feb 20 21:33:47 noone last message repeated 3 times
Feb 20 21:33:47 noone kernel: ohci1394: fw-host0:
OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
Feb 20 21:33:47 noone kernel: ieee1394: Node manager
called hpsb_create_hostinfo when hostinfo already
exists
Feb 20 21:33:47 noone kernel: ieee1394: NodeMgr: out
of memory in add host
Feb 20 21:33:47 noone kernel: sbp2: $Rev: 1130 $ Ben
Collins <bcollins@debian.org>
Feb 20 21:33:47 noone kernel: raw1394: /dev/raw1394
device initialized
Feb 20 21:33:47 noone ieee1394: ...you can use the
device(s) now
Feb 20 21:33:47 noone rc: Starting ieee1394: 
succeeded
Feb 20 21:33:48 noone kernel: ohci1394: fw-host0: Set
PHY Reg timeout [0xffffffff/0x00004000/100]

Thanks 
Secure Z

--- Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> On 17 Feb, Secure Z wrote:
> > ohci1394: fw-host0: Set PHY Reg timeout
> [0xffffffff/0x00004000/100]
> > ohci1394: fw-host0: Runaway loop while stopping
> context: ...
> 
> Could it help to boot with one or more of the usual
> suspect
> kernel options: noacpi, noapic, nolapic?
> -- 
> Stefan Richter
> -=====-=-=-- --=- =-=--
> http://arcgraph.de/sr/
> 


__________________________________
Do you Yahoo!?
Yahoo! Mail SpamGuard - Read only the mail you want.
http://antispam.yahoo.com/tools



