Message-ID: <4B546B9E.5010509@s5r6.in-berlin.de>
Date: Mon, 18 Jan 2010 15:09:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>	<4B3BE2B7.5030301@s5r6.in-berlin.de>	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
In-Reply-To: <4B541DE6.7070004@ladisch.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

Clemens Ladisch wrote:
> I've written my own test program (attached); example output is at
> <http://www.alsa-project.org/~clemens/via-firewire-cycle-register-errors.=
txt>.
> (Two normal consecutive reads should differ by about 0x26 ticks.)
>=20
> It looks as if VIA controllers have a third bug: if the register is read
> when the lowest _six_ bits are overflowing from 111111 to 000000, the
> low eight bits are garbled.
>=20
> About 0.1% of all reads can be proven wrong (because they move backwards
> in time).

Interesting.  Thanks for the additional data.

>> Since we have two not quite unimportant users of this ioctl --- FFADO
>> and libdc1394 --- it may be worth to move this workaround for hardware
>> bugs into the kernel.  Opinions?
>=20
> It looks as if the workaround needs to sample the register multiple
> times with interrupts disabled, so we have no choice anyway ...

Preemption and interrupts do not have to be disabled all the time, only
to an extent as necessary to get sensible cycle timer/ local time
tuples.  So, it can be done in userspace (as demonstrated by the current
FFADO code).  But it seems as if (a) not only FFADO needs a reliable
cycle timer register access, (b) a kernel implementation might end up
somewhat simpler than a userspace implementation.  But _if_ a kernel
driver for audio streaming needs this feature too (does it?), then its
implementation has to be moved into the kernel anyway.

Would be good if it can be implemented within the execution context of
the read-cylce-timer ioctl like H=E5kan suggested, rather than in an extra
 timer context like I mentioned.  Though how much execution time would
it take, and how much is acceptable for spending it within this ioctl?

[BTW, another approach would be to tell people to use controllers that
actually work.  But apparently this class of hardware bugs is far too
widespread for this approach to be feasible.]
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D--=3D-
http://arcgraph.de/sr/



