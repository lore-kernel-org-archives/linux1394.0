Message-ID: <4C0EA265.3000009@s5r6.in-berlin.de>
Date: Tue, 08 Jun 2010 22:04:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de>
In-Reply-To: <4C0CDAAF.7080408@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> does anybody know if there are devices that blow up when they get a
> broadcast to a well-defined register like SPLIT_TIMEOUT or BUS_TIME?
> (These registers are defined in 1394-1995, so the engineers would have
> to be slightly more stupid than those who build devices that lock up
> on writes to BROADCAST_CHANNEL.)
> 
> In other words, would a patch that makes the bus manager initialize
> these registers with a broadcast be acceptable?
> 
> (For BUS_TIME, using a broadcast is required by the spec, and there are
> devices that reject a write to BUS_TIME if it is not a broadcast.
> Furthermore, BUS_TIME would be typically read from the computer's local
> register, so it isn't important enough that I'd want to bother to write
> it to each device individually, which could introduce race conditions.)

I for one don't know if this is going to break something.

On the other and, what is the use case of
  - maintaining and broadcasting Bus_Time,
  - broadcasting Split_Timeout?

Over the years, I have not become aware of any use of Bus_Time.  Of
course I may be missing something.

Regarding Split_Timeout, I have only heard of a need to change it on the
local node, but not on the entire bus.  This is done as a workaround
  - for some obscure IIDC cameras (so obscure apparently that nobody
    ever added adjustment of Split_Timeout to libdc1394 --- so I
    conclude that there isn't actually any real need for this),
  - for higher-end BeBoB based audio devices with many simultaneously
    routed channels, AFAIU.  This is a real enough use case that it
    got added to ffado long ago.
But again, there is only a need to change the local node's
Split_Timeout, not that on any other node.

Since the default value of Split_Timeout happens to be its minimal
value, the damage that could happen from differing register values
across the bus is only virtual, not real.  Besides, how hard is a Bus
Manager supposed to try to keep Split_Timeout uniform across the bus?

So, if you ask me:  Why bother.

> BTW, while testing, I ran into the following check in
> ioctl_send_broadcast_request:
> 
> 	/* Security policy: Only allow accesses to Units Space. */
> 	if (a->offset < CSR_REGISTER_BASE + CSR_CONFIG_ROM_END)
> 		return -EACCES;
> 
> I temporarily patched it out in my kernel, but I wonder if this
> restriction is useful at all in practice:  Broadcasts are received by
> all devices, so they can be made only to addresses that are well known,
> i.e., defined in a _universal_ standard.  Broadcasts to addresses that
> stand for different registers in different unit architectures may have
> all sorts of undefined side effects, so they can be used only when the
> application perfectly knows all devices currently connected to the bus
> (which cannot be assumed by cdev in the general case).

You are right in general.  However, FW_CDEV_IOC_SEND_BROADCAST_REQUEST
was added for one specific use case:  A libdc1394 client controlling two
or more cameras of the same make and model on the same bus.  Using
broadcast writes to the IIDC register in this case is not a must but a
convenience.  And, as you point out, it doesn't work if there are other
kinds of nodes with conflicting register sets on the bus.  Still, this
one is a real use case.

> In the range in initial units space that is reserved by IEEE1394 (up to
> FFFF in register space, table 8-7),

OK, according to 1394-1995...1394-2008 clause 8.3.2.4, we can and
perhaps should restrict the range for broadcast write requests of cdev
clients to >= CSR_REGISTER_BASE + 0x10000.

> there are at the moment no registers
> where broadcasts would make much sense.  So if we allow userspace to
> make any broadcasts, excluding the first KB of register space removes
> the only range that would be useful for broadcasts in practice.

It is the other way around. :-)
The higher addresses are the useful ones in practice.

> Wouldn't it make more sense to allow broadcasts to the entire
> FFFFF000xxxx range, but only for processes having CAP_SYS_RAWIO?
> (For CAP_SYS_RAWIO, allowing the entire address space would make sense
> too.)

Let's avoid adding another dimension to the firewire security mechanism.

And more general:  As long as there is no use case for some feature, we
don't add the feature.

OK, my last sentence pictures it in black-and-white, whereas it is
really a grey area.  People do obscure fun stuff in their labs all the
time.  They can hack the drivers locally then, but they could also bring
their use case here and have their feature put into the mainline if it
is feasible to carry it in the mainline.  The fewer people we expect to
make use of such a feature, the more peripheral should the necessary
code be though.
-- 
Stefan Richter
-=====-==-=- -==- -=---
http://arcgraph.de/sr/



