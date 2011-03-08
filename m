Date: Tue, 8 Mar 2011 19:11:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Kernel Panic when accessing Firewire
Message-ID: <20110308191117.1168f731@stein>
In-Reply-To: <4D764DAE.1030101@ladisch.de>
References: <75780A35-ECFA-4EEF-AC26-2592667423B6@mhlabs.com>
	<4D764DAE.1030101@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 08 Clemens Ladisch wrote:
> B.J. Buchalter wrote:
> > I'm trying to bring up a PCIe OHCI card on a TI 816x/389x EVM. This is
> > an ARM Cortex A8 board running Linux 2.6.34.
> 
> That kernel isn't quite new, but this seems to be common with embedded
> devices.  Do you have at least the stable/longterm patches?
> 
> Could you try 2.6.37.3?
[...]
> This is somewhere inside at_context_queue_packet(), which got inlined
> into at_context_transmit().
> 
> > This seems like a problem at the PCIe level,
> 
> This code accesses both OHCI registers and DMA buffers; the latter may
> be cached or not depending on whether this architecture supports
> coherent DMA.
> 
> So far, I have no clue what happened.  A catch-all explanation would be
> that memory got corrupted; in this case you should try the following
> patches (which are for some reason not in the longterm 2.6.34.x series):
> http://git.kernel.org/linus/85f7ffd5d2b3
> http://git.kernel.org/linus/a1f805e5e73a
> However, the problem fixed by these patches should, in theory, not
> appear when using the SBP2 driver.

If you have for some reason difficulties to apply these two patches, you
can also try the combo update from
http://user.in-berlin.de/~s5r6/linux1394/updates/discontinued/2.6.34.y/.
It contains those two and some of the later updates to firewire drivers.

Or try 2.6.37.y, indeed.

> The "ls" command is the first access that results in big amounts of data
> being transferred, but those buffers are not handled in the at_context_*
> functions, so I don't see how there could by a connection.

Maybe the first user read access after mount is the first SCSI transaction
with more than one s/g element.  Or maybe it simply takes a few SCSI
transactions before the bug hits.

B.J., also try the following modification to drivers/firewire/sbp2.c:

In the datatype definition

struct sbp2_orb {
	struct fw_transaction t;
	struct kref kref;
	dma_addr_t request_bus;
	int rcode;
	struct sbp2_pointer pointer;
	void (*callback)(struct sbp2_orb * orb, struct sbp2_status * status);
	struct list_head link;
};

somewhere in the top quarter of the file, move the "pointer" member to the
beginning:

struct sbp2_orb {
	struct sbp2_pointer pointer;
	struct fw_transaction t;
	struct kref kref;
	dma_addr_t request_bus;
	int rcode;
	void (*callback)(struct sbp2_orb * orb, struct sbp2_status * status);
	struct list_head link;
};

The firewire drivers in general and firewire-sbp2 in particular are not
100% strict with their usage of the kernel's DMA mapping API.
sbp2_send_orb() causes firewire-ohci to DMA-map the pointer member;
perhaps your ARM platform needs the pointer to be aligned at a larger
boundary than some random 32bit aligned address.

(Loosely related side note:  It might be nice to optimize write and lock
requests with 8 bytes payload in the same way as quadlet write requests,
i.e. such that they don't require an extra streaming DMA mapping for the
payload.  Would lower CPU and MMIO usage by firewire-sbp2 and would make
simple stack allocations available to lock requests by firewire-core and
AV/C drivers.)
-- 
Stefan Richter
-=====-==-== --== -=---
http://arcgraph.de/sr/



