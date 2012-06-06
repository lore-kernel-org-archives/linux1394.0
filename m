Date: Wed, 6 Jun 2012 14:48:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: help with IEC61883 and IEEE1394 / IEEE1722
Message-ID: <20120606144803.1481c537@stein>
In-Reply-To: <4FCF070E.50700@ladisch.de>
References: <4FCE4EE0.9030804@web.de>
	<4FCF070E.50700@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Kuhr <christoph.kuhr@web.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 06 Clemens Ladisch wrote:.
> Christoph Kuhr wrote:
> > uses a Layer2 AV transport protocol, IEEE 1722 called avbtp.
> > It encapsulates the IEC 61883 Protocol, so my idea was to just adapt
> > libiec61883 to libieee1722.
> > I wanted to implement a new handler, overload functions and an enum type
> > for choosing the physical layer (fw/avb).
>=20
> There aren't many applications using libiec61883.  As far as audio is
> concerned, FFADO uses libiec61883 only for CMP and implemente AMDTP
> itself (together with lots of other FireWire-specific stuff).

What's more, libiec61883 based applications are often enough rather
FireWire-centric and directly use libraw1394 alongside with libiec61883.
These applications would not lend themselves to moving them on top of a
extended libiec61883 which supports dual physical=C2=B9 layers --- both from
the implementation POV and the use case POV, I guess.

According to
https://ieee1394.wiki.kernel.org/index.php/Libraries#gstreamer, even
gstreamer's DV and HDV plugin uses libraw1394 directly, and libiec61883
only additionally besides libraw1394.

The very existence of the libiec61883--libraw1394--raw1394 stack is
actually a historical mistake.  FireWire A/V access on Linux should have
been implemented to the native A/V I/O interfaces of Linux, which are
V4L(2) and ALSA.  Alas all these years nobody ever went this route,
except for Clemens with his sound drivers, and for the firedtv DVB driver.

--------
=C2=B9) link layers or transaction layers, actually?
=C2=B2) https://ieee1394.wiki.kernel.org/index.php/Juju_Migration
=C2=B3) http://sourceforge.net/mailarchive/message.php?msg_id=3D29354849
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D=3D- --=3D=3D-
http://arcgraph.de/sr/



