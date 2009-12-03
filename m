From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: FireWire drivers changes in Linux 2.6.32
Date: Thu, 3 Dec 2009 22:11:16 +0100
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
	<b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>
In-Reply-To: <b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2492816.6VnEOz4TD6";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200912032211.24758.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--nextPart2492816.6VnEOz4TD6
Content-Type: Text/Plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thursday 03 December 2009 21:10:29 Rafa=C5=82 Mi=C5=82ecki wrote:
> 2009/12/3 Stefan Richter <stefanr@s5r6.in-berlin.de>:
> > Linux 2.6.32 (final) has been released yesterday with the following
> > additional firewire driver updates:
> > firewire-ohci:
> >  - Fix start-on-cycle feature of isochronous transmissions and
> >    receptions.
> >  - Expose isochronous transmit cycle timestamps to firewire-core
> >    and thus to userspace drivers.
> This puts new firewire stack on the same level as old one, doesn't it?
> Great work! :)

Yes and no.

Yes, because it should allow ffado to use the new stack (through the modifi=
ed=20
libraw1394).
No, because the new stack is still missing for example support for accessin=
g=20
more then one device on the bus. Which actually leaves me out of using it=20
productively as I have currently two sound devices connected to the develop=
ing=20
machine...

Its a step in the right direction and gives distros one more argument to no=
t=20
even install modules for the old stack. So lets get Jay Fenlason to connect=
=20
both his audio-device and his video camera and fix the resulting problems :=
-)

Arnold

--nextPart2492816.6VnEOz4TD6
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEABECAAYFAksYKXYACgkQuYLL1cDjHx013wCfRw5BGBn+Oqf03Ffl99Ftbjmd
uWUAn1JItFtzWoGPyEWYl03R2I4Tup0c
=1VjG
-----END PGP SIGNATURE-----

--nextPart2492816.6VnEOz4TD6--



