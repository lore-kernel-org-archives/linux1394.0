Subject: Re: Estimating bus load
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <3FE62A20.3080000@bitplanet.net>
References: <1071937252.8249.8.camel@spiff> <3FE62A20.3080000@bitplanet.net>
Message-Id: <1072086835.376.38.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 01:55:01 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Hi Kristian,

On Mon, 2003-12-22 at 00:17, Kristian H=F8gsberg wrote:
> Damien Douxchamps wrote:
> > Hi all,
> >=20
> > I'd like to estimate the load of a set of 1394 cameras on the bus in
> > order to warn users when saturation is near. Does someone know how to do
> > this? Or maybe briefly tell me what are the constrains governing the bus
> > load? I'm a bit confused about how to relate packets, cycles, devices,
> > bandwidth,...
>=20
> You could just read out the contents of the BANDWIDTH_AVAILABLE=20
> register.  It is offset 0xfffff0000220 at the IRM node.  The contents of=
=20
> this register gives the amount of remaining bandwidth on the bus,=20
> measured in bandwith units.  A bandwidth unit is the time it takes to=20
> send a quadlet at S1600 - for example, sending 11 quadlets at S400=20
> requires 11 * 4 bandwidth units.  Of course, this only works if the=20
> applications that initiate isochronous streams allocate bandwidth as=20
> required.

Interesting way to do it, but the IRM keeps its 0x1333 (4915) value at
all times...?

> Initially 4915 bandwith units are available: 1600 Mbit/s gives 6144=20
> quadlets/cycle (1600 Mbit/s * 125 us/cycle =3D 6144 quadlets/cycle), but=
=20
> only 80% of those can be reserved for isochronous traffic, 80% of 6144 =
=3D=20
> 4915.

That info is interesting. Someone wrote in libdc that it was possible to
calculate the camera framerate when using Format_7. Without going into
the details, it means it is possible to get the framerate (and thus the
busload) with only this information:

- the packet size (example: 3440 bytes)
- the image size  (example: 2755440 bytes)
- the bus speed (400Mb/s)
- the '4915' units limit.

The only thing I know is that the relationship is more or less linear
(if there is one at all) because I measure the following:

pkt size	pkt number/frame	framerate (rough approx)
3440 b		801			8.92
2580 b		1068			4.42
1720 b		1602			4.42
860  b		3204			2.24

I must be missing something. Any idea?

Thank you,

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




