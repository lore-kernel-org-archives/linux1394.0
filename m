Subject: Re: Several bugs fixed for ieee1394
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040212201139.GC716@phunnypharm.org>
References: <20040212201139.GC716@phunnypharm.org>
Message-Id: <1076748865.9801.1.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 00:54:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2004-02-12 at 21:11, Ben Collins wrote:
> A problem with bus_for_each_dev() and how nodemgr.c was using it ended
> up causing us quite a few problems. The bus_for_each_dev() function was
> not handling it well when being passed a starting device, and things got
> kind of screwy.
> 
> This fixes the recent "Badness in kobject_get" problems, aswell as
> problems with multiple SBP-2 devices, and also SBP-2 devices that had
> LUN directories.
> 
> Linus has the fix, so I expect to see it in bk soon.

Ben,

I presume this fix is also in current SVN? I just tried current SVN (I
didn't work yesterday):

Feb 14 09:51:14 paragon kernel: ohci1394: $Rev: 1125 $ Ben Collins
<bcollins@debian.org>
Feb 14 09:51:15 paragon kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI):
IRQ=[20]  MMIO=[feaff800-feafffff]  Max Packet=[2048]
Feb 14 09:51:15 paragon kernel: ohci1394: fw-host1: OHCI-1394 1.1 (PCI):
IRQ=[20]  MMIO=[feaff000-feaff7ff]  Max Packet=[2048]
Feb 14 09:51:21 paragon kernel: ieee1394: Error parsing configrom for
node 1-00:1023
Feb 14 09:51:24 paragon ieee1394.agent[11877]: ... no drivers for
IEEE1394 product 0x000000/0x000000/0x000000
Feb 14 09:51:24 paragon kernel: sbp2: $Rev: 1125 $ Ben Collins
<bcollins@debian.org>
Feb 14 09:51:24 paragon kernel: scsi3 : SCSI emulation for IEEE-1394
SBP-2 Devices
Feb 14 09:51:45 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Feb 14 09:51:46 paragon devlabel: devlabel service started/restarted

The problem still persists :-(

Jurgen





