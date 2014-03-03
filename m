Date: Mon, 3 Mar 2014 21:07:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
Message-ID: <20140303210733.0cb7319a@stein>
In-Reply-To: <52EC0C79.9010507@ladisch.de>
References: <20140131183504.GC3312@redhat.com>
	<52EC0C79.9010507@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Jan 31 Clemens Ladisch wrote:
> Jay Fenlason wrote:
> > on a machine here with a LSI FW322/323 chip, firewire_ohci sometimes (~20% of
> > the time or so) fails to probe successfully because it fails to read phy reg 4.
> 
> I got a few of these messages for my LSI FW643e; sometimes when unloading
> firewire-ohci.

I think we have .probe covered now with the usleep_range(12500, 15000)
which I stole from Peter's "[PATCH v2 3/3] firewire: ohci: Fix reset/LPS
timing for Agere/LSI cards" for my "[PATCH] firewire: ohci: fix probe
failure with Agere/LSI controllers".

Do we still have to do something about the .remove path?

fw_core_remove_card() kicks off an asynchronous bus reset worklet (which
performs a PHY register access of course), but waits for the worklet to
finish by means of wait_for_completion(&card->done).  So, this and
anything else that might wiggle the PHY regs should be completed before
firewire-ohci::pci_remove...software_reset pulls LPS down.
-- 
Stefan Richter
-=====-====- --== ---==
http://arcgraph.de/sr/



