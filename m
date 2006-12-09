Subject: Re: [ANNOUNCE] New firewire stack
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30612090945j6ce88f50pd7fd3625eb198f77@mail.gmail.com>
References: <BBAE756DD108364190F99D76BF1B410107821A@srv-com-1-bode.bode.local>
	<59ad55d30612061056t692284c8k4496d223048a69a8@mail.gmail.com>
	<4577F66D.3080509@joow.be>
	<59ad55d30612090945j6ce88f50pd7fd3625eb198f77@mail.gmail.com>
Date: Sat, 09 Dec 2006 14:14:39 -0500
Message-Id: <1165691679.12718.13.camel@virgo.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Sat, 2006-12-09 at 12:45 -0500, Kristian H=C3=B8gsberg wrote:
> > Some things I can easily recall:
> > - OHCI supports a receive mode where you can receive a fixed leading
> > part of the packets into one buffer, and the remaining part into another
> > one. This would be great to have available, because that allows to
> > receive the iec61883 headers separate from the payload. Freebob
> > currently performs this operation in software.
>=20
> Yep, this is the DUALBUFFER mode.  I plan to use this for all iso
> receive operations, including the "just-strip-the-ieee1394-header"
> mode that video1394 uses.  What I'm thinking here is that userspace
> configures iso receive by specifying how many header quadlets it wants
> the DMA to split off.  Then, by reading from the fd, userspace will
> get the stripped headers, cycle receive time and pointer into the
> mmap()'ed payload buffer for each packet that was receive since last
> read.

That sounds great to me.  Just make sure userspace can instruct when
interrupts should be fired.  Some applications may want interrupts fired
at the beginning of a "chunk" and some may want interrupts fired at the
end, or anywhere in between.  Firing an interrupt for every ISO packet
is undesirable of course.

> > - For synchronisation purposes it would be nice to have more accurate
> > information on the exact time of arrival of a packet.
>=20
> Do you just want the cycle time?  I thought the raw iso api provided that=
...
>=20

Two things:

If I'm not mistaken, I think libraw1394 at present requires an async
write and read to get the cycle time.  It would be nice if it was read
directly from the kernel.

Secondly, there is currently no function that reads the cycle time and
system time simultaneously so that they are synchronized.  It would be
great if such a function existed so we could discover the exact receive
time of an ISO packet and express it as a system time with microsecond
accuracy.

> > - The current rawiso interface makes it very difficult to control the
> > number of packets that are received before userspace is notified. It
> > requires very carefull setting of the buffer sizes and maxpacket sizes.
>=20
> Do you have a good suggestion of how such an interface might look?
> I've been thinking about an interface where you write a small packet
> info structure per packet you expect to receive.  This struct would
> include info about wether or not you want an interrupt, maybe the
> number of header quadlets to strip (as a per-packet property) and
> where to put the payload.  But I think that's too awkward to work
> with...

That's exactly what Mac OS does, and it works well, although admittedly
it can be cumbersome to instantiate several thousand of said info
structures.  A good simplification would be to optimize the common case
of N packets in a row with the same info structure being put into a
buffer sequentially.  That N-run would only require a single info
structure.

-David




