From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: linux kernel panic when ejecting ieee1394 ipod
MIME-Version: 1.0
Message-Id: <200512072358.15398.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  7 15:59:02 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reposting to the -devel list since there was no response on -user.

Hi, I'm using linux kernel 2.6.14 with an generation 1 ipod connected via 
ieee1394/sbp2.

I can mount/unmount it and use it fine. It even works with HAL now.

The problem comes when I want to remove it. If I do:

eject /dev/sdb

The kernel panics with the following error:
Kernel panic - not syncing: PCI-DMA: high address but no IOMMU

I'm using an nforce 4 motherboard (Asus A8N-SLI Deluxe). The ipod is attached 
to the ieee1394 port on a creative labs Audigy2 sound card (uses OHCI-1394).

I do _not_ have "Enable Phys DMA support for SBP2 (Debug)" enabled if thats 
any help.



