Date: Sun, 18 Sep 2011 15:43:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire-net acceleration
Message-ID: <20110918154351.79c62be2@stein>
In-Reply-To: <4E75CA78.8090404@gatzka.org>
References: <4E75CA78.8090404@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Sep 18 Stephan Gatzka wrote:
> Using the OHCI "middle address space" from 0x000100000000 
> (PhysicalUpperBound) to 0xFFFEFFFFFFFF eliminates the write_response 
> packets. [...] I already tried it out and 
> changing the memory region speeds up IP traffic upto 30%.
> 
> My question is, how to make this change to not break something else. 
> PhysicalUpperBound is an optional register in the OHCI, so it might be 
> set during runtime. So I can read out this register and use it for 
> requesting the memory region. But currently, net.c has no real 
> dependencies to ohci.c.

There must not be any such dependency, but there is also no need to.  Have
a look at sbp2.c::sbp2_add_logical_unit.  It takes its address range from a
preset range declared in firewire-core.  firewire-core on the other hand
does currently not enforce or check some particular behaviour of the
controller in one or the other range; we just have to keep this in mind in
the low level code.  In the unlikely event that cards different from OHCI
1.0...1.2 are being introduced, we just extend firewire-core's API as
necessary.

In the older stack, we had such an interface:
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/hosts.h#L21
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/ohci1394.c#L3249
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/highlevel.c#L340
http://lxr.linux.no/#linux+v2.6.36/drivers/ieee1394/sbp2.c#L857
In the newer stack, we don't have that because we now tend to follow the
KISS principle more faithfully.

> During ohci_enable OHCI1394_PhyUpperBound is set to 0x000100000000, but 
> there is also init_ohci1394_enable_physical_dma, which sets 
> PhyUpperBound to 0xffff00000000 but I suspect this is called earlier.

Right, the init_ohci1394_dma driver is run very early during bring-up of
the machine.  Everything that it is doing is (required to be) overruled by
firewire-ohci later if both drivers are being used.

> So again, what is the best way to implement posted writes in net.c? The 
> easiest way is of course to just change the two lines in 
> fwnet_broadcast_start().

I suggest to follow firewire-sbp2's example there.  It may be advisable to
add printk_ratelimit() to firewire-ohci's posted write error reporting in
irq_handler then.  Also, tests with non-Linux peers are definitely in
order.  I have Windows XP and OS X available for testing if needed.  But I
would be surprised if they had any issue with a respectively modified Linux
peer.
-- 
Stefan Richter
-=====-==-== =--= =--=-
http://arcgraph.de/sr/



