Message-ID: <49D3E8D0.70106@s5r6.in-berlin.de>
Date: Thu, 02 Apr 2009 00:21:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Snoop of all locally-bound OHCI traffic
References: <49D3CE43.70407@blonos.com>
In-Reply-To: <49D3CE43.70407@blonos.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter McCormick <pete@blonos.com>
Cc: linux1394-devel@lists.sourceforge.net

Peter McCormick wrote:
> Is it possible with either ieee1394 or the newer Juju stack to receive 
> notification of all incoming Firewire traffic (addressed to the local 
> node, of course)? For example, instead of registering an address range 
> of interest via libraw1394, to instead receive all incoming async 
> traffic. Is this something that is exposed to userspace even?

It won't fully work.

To receive anything below 0x0001,0000,0000 you have to switch off
physical DMA.  That's a module option of ohci1394.  firewire-ohci has
physical DMA already off but firewire-sbp2 would switch on filtered
physical DMA.

Then you will have to register address ranges for everything --- except
if you know that only somespecific address ranges will be used.  But you
can't register address ranges which ieee1394 or firewire-core already
registered (core CSRs and such), so you have to spare those address ranges.

You still won't receive requests for registers which the OHCI-1394
hardware autonomously maintains, like Channels_Available.

You won't receive phy packets and self IDs.

> I am aware that the OHCI spec dictates that there is to be no snoop mode 
> like there is on PCILynx hardware, and my purpose is not to attempt to 
> duplicate a tool like nosy-dump, but rather to relay firewire traffic 
> into a VM guest.

An option would be to not load FireWire drivers in the host kernel but
let the guest OS fully access the OHCI-1394 PCI device.  That's
obviously dangerous though.  And there will be difficulties if the guest
OS wants to use physical DMA.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



