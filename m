From: Ben Collins <bcollins@debian.org>
Subject: Re: My firewire card doesn't work. Is the chipset supported?
Message-ID: <20040330214242.GD13168@phunnypharm.org>
References: <200403302259.45380.chrivers@iversen-net.dk>
Mime-Version: 1.0
In-Reply-To: <200403302259.45380.chrivers@iversen-net.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 13:49:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Iversen <chrivers@iversen-net.dk>
Cc: linux1394-devel@lists.sourceforge.net

> 'evening all. I have just bought a combined USB2/Firewire card, which I 
> thought would work with linux. And well, the usb part does :)

Check the linux1394.org website for compatibility.

> Mar 30 19:49:04 boreas kernel: ieee1394: sbp2: Error logging into SBP-2 device 
> - login timed-out

This may be an incompatibility with the sbp2 device. The card seems to
work just fine. Both nodes were detected, and it was able to parse the
configrom (else sbp2 wouldn't have tried to connect to it).

> I tried compiling the latest snapshot but failed with 2 unknown functions:
> 
> "pci_dma_sync_sg_for_cpu" and "pci_dma_sync_sg_for_device"

You need 2.6.5-rc2 or newer to use the repo.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



