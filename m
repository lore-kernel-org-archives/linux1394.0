From: Christian Iversen <chrivers@iversen-net.dk>
Subject: Re: My firewire card doesn't work. Is the chipset supported?
References: <200403302259.45380.chrivers@iversen-net.dk> <200403312207.40131.chrivers@iversen-net.dk> <20040331223734.GT13168@phunnypharm.org>
In-Reply-To: <20040331223734.GT13168@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200404010109.37766.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 15:09:15 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 01 April 2004 00:37, Ben Collins wrote:
> On Wed, Mar 31, 2004 at 10:07:39PM +0200, Christian Iversen wrote:
> > On Tuesday 30 March 2004 23:42, Ben Collins wrote:
> > > > I tried compiling the latest snapshot but failed with 2 unknown
> > > > functions:
> > > >
> > > > "pci_dma_sync_sg_for_cpu" and "pci_dma_sync_sg_for_device"
> > >
> > > You need 2.6.5-rc2 or newer to use the repo.
> >
> > I tried the very-latest snapshot of linux1394 with 2.6.4-rc3, with no
> > luck.
>
> The latest needs 2.6.5-rc2 or newer.

Sorry, I *meant* 2.6.5-rc3 :)

This is the output from "modprobe ohci1394", "modprobe sbp2"

ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[17]  MMIO=[d6129000-d61297ff]  
Max Packet=[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0010b920001f617b]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0090e67880000083]
sbp2: $Rev$ Ben Collins <bcollins@debian.org>
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
(several seconds pause)
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 0010b920001f617b-1 failed with error -16

After this I recompiled the modules with "Excessive Debugging Output" on, I 
thought that might help. 

For your reading pleasure(? ;), I have placed the entire output here:

http://linux1394.flawless.dk/syslog

-- 
Regards,
Christian Iversen



