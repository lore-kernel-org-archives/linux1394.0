From: Christian Iversen <chrivers@iversen-net.dk>
Subject: Re: My firewire card doesn't work. Is the chipset supported?
References: <200403302259.45380.chrivers@iversen-net.dk> <20040330214242.GD13168@phunnypharm.org>
In-Reply-To: <20040330214242.GD13168@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200403302355.51144.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 13:56:03 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tuesday 30 March 2004 23:42, Ben Collins wrote:
> > 'evening all. I have just bought a combined USB2/Firewire card, which I
> > thought would work with linux. And well, the usb part does :)
>
> Check the linux1394.org website for compatibility.

Status is "doesn't work for me" :-/

> > Mar 30 19:49:04 boreas kernel: ieee1394: sbp2: Error logging into SBP-2
> > device - login timed-out
>
> This may be an incompatibility with the sbp2 device. The card seems to
> work just fine. Both nodes were detected, and it was able to parse the
> configrom (else sbp2 wouldn't have tried to connect to it).

That's not too bad then. However, the FW port on my audigy works fine with the 
very same drive (and cable, for that matter). 

If the chipset is supported and the drive is recognized by sbp2, then what 
could be the problem? Is it that the drive is slightly outside the specs? or 
does the sbp2 module not support my chipset completely? or my drive?

> > I tried compiling the latest snapshot but failed with 2 unknown
> > functions:
> >
> > "pci_dma_sync_sg_for_cpu" and "pci_dma_sync_sg_for_device"
>
> You need 2.6.5-rc2 or newer to use the repo.

Thanks - I'll try that. 

-- 
Regards,
Christian Iversen



