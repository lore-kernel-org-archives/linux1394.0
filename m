Message-ID: <59ad55d30612090945j6ce88f50pd7fd3625eb198f77@mail.gmail.com>
Date: Sat, 9 Dec 2006 12:45:49 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [ANNOUNCE] New firewire stack
In-Reply-To: <4577F66D.3080509@joow.be>
MIME-Version: 1.0
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>
	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
	<4577F66D.3080509@joow.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

On 12/7/06, Pieter Palmers <pieterp@joow.be> wrote:
...
> I haven't found the time to look into this new stack, but I'm really in
> favor of the per-node approach. I think that will make my life a lot
> easier ;). We'll still need a general iso device though.

Sounds good, I definitely think it's the right thing to do and the old
stack or raw1394 should have provided that.  Instead, now we have
every ieee1394 application re-inventing bus-scanning, and not all
applications do it right.  It isn't easy though, and in any case, you
have a bunch of applications generating bus traffic to get some
information that the kernel should provide in the first place.

I can't think of any other bus that requires the applications to do
bus scans.  Some applications do it anyway, like the X server scanning
the PCI bus or cdrecord scanning the scsi bus, but none of those are
examples to copy :)

As for the general iso device, you may be right.  This ties in with
Stefans email breaking down the different ways of talking to the bus.
My thinking is that when you're talking to a device (audio device,
camcorder, IIDC camera, etc) you already have an open device node for
that device.  Once you've used it for setting up the device (AV/C
commands, channel and bandwidth allocation, plug setup) you just
continue to use it for streaming.  I'll go into more details when I
answer Stefans mail.

> >However cool this is, I realize that apps and libraries can't just
> >switch from one day to the other. It should be possible, though, to
> >provide a libraw1394 API (and probably ABI) compatible library that
> >use this interface.  The per-node device file interface by default
> >sends to the node associated with the device file, but I think it
> >makes sense to alternatively let applications override this and
> >provide a generation and node ID as the destination.  Some protocols
> >require you to put node IDs in the packet, in which case you want to
> >ensure that the stack will only send the packet in the generation for
> >which those node IDs are valid.
> >
> >Using this node ID + generation interface plus the device file
> >corresponding to the local node, I think it should be possible to
> >build a libraw1394 compatible library.  That way we can move
> >applications to the new stack immediately, and they can then take
> >advantage of the per-node device file interface when (and if) down the
> >road.
> >
> >
> A compatibility layer would be needed to make sure the current freebob
> version (1.0) remains usable, but for the next generation there is not
> really a need for it. freebob2 incorporates it's own firewire
> abstraction that can be adapted to a new interface quite easily.

I started looking into a compatibility library and it doesn't seem to
be a big task.  I intend to provide a library API for the per-node
interface, but I haven't given much thought to that yet.

> There are some issues with the current stack that limit the preformance
> from the freebob point of view. Our requirements are more related to
> latency and performance. I'll try and come up with a 'wishlist', but for
> the moment I don't have the time to do so.

I'll very interested in hearing what performance problems you have
with the current stack.

> Some things I can easily recall:
> - OHCI supports a receive mode where you can receive a fixed leading
> part of the packets into one buffer, and the remaining part into another
> one. This would be great to have available, because that allows to
> receive the iec61883 headers separate from the payload. Freebob
> currently performs this operation in software.

Yep, this is the DUALBUFFER mode.  I plan to use this for all iso
receive operations, including the "just-strip-the-ieee1394-header"
mode that video1394 uses.  What I'm thinking here is that userspace
configures iso receive by specifying how many header quadlets it wants
the DMA to split off.  Then, by reading from the fd, userspace will
get the stripped headers, cycle receive time and pointer into the
mmap()'ed payload buffer for each packet that was receive since last
read.

> - For synchronisation purposes it would be nice to have more accurate
> information on the exact time of arrival of a packet.

Do you just want the cycle time?  I thought the raw iso api provided that...

> - The current rawiso interface makes it very difficult to control the
> number of packets that are received before userspace is notified. It
> requires very carefull setting of the buffer sizes and maxpacket sizes.

Do you have a good suggestion of how such an interface might look?
I've been thinking about an interface where you write a small packet
info structure per packet you expect to receive.  This struct would
include info about wether or not you want an interrupt, maybe the
number of header quadlets to strip (as a per-packet property) and
where to put the payload.  But I think that's too awkward to work
with...

> - I might like a mode where we can access & control the descriptors from
> userspace. some sort of ringbuffer approach were userspace is
> responsible for making sure the iso packets are read/written in time.
> Note that this hasn't had much thought yet.

Let me know if you get this figured out.  Do you need to access the
descriptors after sending them to the kernel?  What kind of problem
are you trying to solve?

thanks,
Kristian



