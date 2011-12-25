Date: Sun, 25 Dec 2011 22:51:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Changes to the FireWire kernel drivers in Linux 3.1
Message-ID: <20111225225116.778a8fd7@stein>
In-Reply-To: <CAOMqctTev4VyufgjQe0R3gib5Qib2RMqwUj-YMEz+bMNZZ4bSw@mail.gmail.com>
References: <20111002125048.0fbe8d21@stein> <20111005235140.5597591a@stein>
	<20111103190532.33b42a22@stein>
	<31A8D4AB-28F5-4808-A735-A4D488C3B89C@mac.com>
	<20111126103604.1a9db162@stein>
	<CAOMqctTev4VyufgjQe0R3gib5Qib2RMqwUj-YMEz+bMNZZ4bSw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michal Suchanek <hramrach@centrum.cz>
Cc: Jack Chaney <jackchaney@mac.com>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Nov 26 Michal Suchanek wrote:
> On 26 November 2011 10:36, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > On Nov 22 Jack Chaney wrote:
> > [block layer bugs WRT device removal]
> >> I have been relying on Ubuntu 11.10 and I must reboot to minimize
> >> expose to this problem. Also, I redistribute a shareware application
> >> in a bootable iso file, and I need to remaster when this is fixed.
> >>
> >> Please send a heads-up when you know anything positive about this
> >> problem. =C2=A0Thanks.
> >
> > This is not what you are waiting for to hear, but alas the current
> > 3.2.0-rc still contains issues of this kind:
> > http://marc.info/?l=3Dlinux-scsi&m=3D132214509516626
>=20
> For me the latest 3.2 rc fixed an issue with kernel bug when removing
> an USB floppy so there are some improvements.
>=20
> Or maybe I was just lucky and did not see the error because the block
> device happened to always go away at the right time.
>=20
> 3.2 is worth some testing I guess, though.

3.2-rc7 panics if a program has a /dev/sr* open and issues an ioctl after
the device was unplugged.  Happens with 1394 CD-ROMs and USB CD-ROMs and
is 100% reproducible.  http://marc.info/?l=3Dlinux-scsi&m=3D132484684720593

When you plan to unplug a CD-ROM or card reader or any other drive which
announced itself as a removable media device (or when you don't plan to
unplug it but happen to trip over the cable), and you don't think you have
any program running anymore which still has a /dev/sr* open, then remember:
If udisks-daemon or hald is running, it may open the device at any moment
and thus trigger the same kernel panic right after device removal.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D=3D-- =3D=3D--=3D
http://arcgraph.de/sr/



