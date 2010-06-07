Message-ID: <4C0CDAAF.7080408@ladisch.de>
Date: Mon, 07 Jun 2010 13:40:31 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Broadcasts?
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

does anybody know if there are devices that blow up when they get a
broadcast to a well-defined register like SPLIT_TIMEOUT or BUS_TIME?
(These registers are defined in 1394-1995, so the engineers would have
to be slightly more stupid than those who build devices that lock up
on writes to BROADCAST_CHANNEL.)

In other words, would a patch that makes the bus manager initialize
these registers with a broadcast be acceptable?

(For BUS_TIME, using a broadcast is required by the spec, and there are
devices that reject a write to BUS_TIME if it is not a broadcast.
Furthermore, BUS_TIME would be typically read from the computer's local
register, so it isn't important enough that I'd want to bother to write
it to each device individually, which could introduce race conditions.)



BTW, while testing, I ran into the following check in
ioctl_send_broadcast_request:

	/* Security policy: Only allow accesses to Units Space. */
	if (a->offset < CSR_REGISTER_BASE + CSR_CONFIG_ROM_END)
		return -EACCES;

I temporarily patched it out in my kernel, but I wonder if this
restriction is useful at all in practice:  Broadcasts are received by
all devices, so they can be made only to addresses that are well known,
i.e., defined in a _universal_ standard.  Broadcasts to addresses that
stand for different registers in different unit architectures may have
all sorts of undefined side effects, so they can be used only when the
application perfectly knows all devices currently connected to the bus
(which cannot be assumed by cdev in the general case).

In the range in initial units space that is reserved by IEEE1394 (up to
FFFF in register space, table 8-7), there are at the moment no registers
where broadcasts would make much sense.  So if we allow userspace to
make any broadcasts, excluding the first KB of register space removes
the only range that would be useful for broadcasts in practice.

Wouldn't it make more sense to allow broadcasts to the entire
FFFFF000xxxx range, but only for processes having CAP_SYS_RAWIO?
(For CAP_SYS_RAWIO, allowing the entire address space would make sense
too.)


Regards,
Clemens



