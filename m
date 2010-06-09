Message-ID: <4C0F49E7.5070805@ladisch.de>
Date: Wed, 09 Jun 2010 09:59:35 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de> <4C0EA265.3000009@s5r6.in-berlin.de>
In-Reply-To: <4C0EA265.3000009@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On the other and, what is the use case of
>   - maintaining and broadcasting Bus_Time,
> 
> Over the years, I have not become aware of any use of Bus_Time.

It would be useful for measuring time on the bus for intervals longer
than 128 s, but having it synchronized over multiple devices would be
used only for something like scheduling events.

As long as nobody implements it correctly, nobody can rely on it, which
is the opposite of what the standard is trying to accomplish.

In any case, initializing the bus time is optional for the BM.

>   - broadcasting Split_Timeout?
> 
> Regarding Split_Timeout, I have only heard of a need to change it on the
> local node, but not on the entire bus.  This is done as a workaround
>   - for some obscure IIDC cameras (so obscure apparently that nobody
>     ever added adjustment of Split_Timeout to libdc1394 --- so I
>     conclude that there isn't actually any real need for this),
>   - for higher-end BeBoB based audio devices with many simultaneously
>     routed channels, AFAIU.  This is a real enough use case that it
>     got added to ffado long ago.
> But again, there is only a need to change the local node's
> Split_Timeout, not that on any other node.

When the other node takes longer for its ack, it should have a longer
split timeout in theory, but these devices obviously don't care about
the spec anyway.

It might be useful to add the ability to specify a different timeout for
specific transactions (which would be required for bridge-aware nodes,
if they existed).

> Besides, how hard is a Bus Manager supposed to try to keep
> Split_Timeout uniform across the bus?

The language in the spec doesn't leave much choice:
| The bus manager, if present, shall insure that all nodes on the bus
| have identical values in their SPLIT_TIMEOUT registers.

> So, if you ask me:  Why bother.

For nodes that actually implement the register, having bus-wide
consistent values is required to detect timeouts correctly.

The standard requires it, so other devices might rely on the BM to do
this.  If we waited until we found such a device, it would be too late.

Additionally, the Base 1394 Test Suite checks that the BM does this
after a bus reset, so this would be of interest for anybody who wanted
to put the 1394 logo on a Linux-based device.  (And no, I don't know of
anybody who'd wanted to).

> > Broadcasts are received by
> > all devices, so they can be made only to addresses that are well known,
> > i.e., defined in a _universal_ standard.  Broadcasts to addresses that
> > stand for different registers in different unit architectures may have
> > all sorts of undefined side effects, so they can be used only when the
> > application perfectly knows all devices currently connected to the bus
> > (which cannot be assumed by cdev in the general case).
> 
> You are right in general.  However, FW_CDEV_IOC_SEND_BROADCAST_REQUEST
> was added for one specific use case:  A libdc1394 client controlling two
> or more cameras of the same make and model on the same bus.  Using
> broadcast writes to the IIDC register in this case is not a must but a
> convenience.  And, as you point out, it doesn't work if there are other
> kinds of nodes with conflicting register sets on the bus.  Still, this
> one is a real use case.

Okay.

> [...]
> And more general:  As long as there is no use case for some feature, we
> don't add the feature.

Well, my use case was to do BM stuff from userspace, but this was only
for testing.  (While actually implementing a BM in userspace would be
possible in theory, we'd also need the ability to send PHY packets.)


Regards,
Clemens



