Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <404B1458.8070807@bitplanet.net>
References: <20040301041558.GJ1078@phunnypharm.org>
	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>
	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
	 <404A1C27.6060401@bitplanet.net>
	 <1078633886.2625.62.camel@kino.dennedy.org>
	 <404B1458.8070807@bitplanet.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-ZlNHLFKJuw+PkXU+Ui/x"
Message-Id: <1078674859.26273.11.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  7 08:11:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, dmaas@dcine.com

--=-ZlNHLFKJuw+PkXU+Ui/x
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Sun, 2004-03-07 at 07:23, Kristian H=F8gsberg wrote:=20
> Dan Dennedy wrote:
> > Great. I have been reviewing it and looking in particular at the=20
> > packetization stuff to see what it means for DV and MPEG--I need more
> > time on that as it is quite different from what we have used.
>=20
> I think it should be possible to use the general packetizer to control=20
> flow and timestamps.  I've tried to use the IEC61883-1 terms as much as=20
> possible:
[...]
Yes, I was reviewing it against the spec. For DV, we have been using the
ohci cycle time register plus some offset for the syt. While I was aware
there is also a way to "synthesize" syt, this will be my first endeavor
using this approach. I'll be sure to let you know how it goes or ask for
help if needed.

> I did mean to release this under LGPL, but the autotools defaulted to=20
> GPL2.  I can agree to GPL, but I too prefer LGPL.

Per Dan Maas' e-mail I forwarded to you, it is agreed as LGPL. I will
make this change as I build my working copy in preparation for check
into svn. I plan to check in even if very broken in some places just to
get a seed planted. I find projects tend to grow once some roots are
established in a source repository rather than just sitting in someone's
filesystem directory. :-)

> > Secondly, I would like to establish a standard prefix for all
[...]
> But iec1394 is confusing - iec is a standardizing organization like=20
> ieee, so you'ld think we were referring to standard number 1394 from iec=
=20
> :)  Maybe just fw_dv, fw_mpeg2, and maybe fw_audio?  Actually I think i=20
> just prefer iec61883_dv etc. - it's a long prefix, but it's the most=20
> precise.

OK, it will be iec61883_. I will make this change as I import mine and
Dan's source.


--=-ZlNHLFKJuw+PkXU+Ui/x
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAS0WrRYZi/OsSN+sRAnDjAJ0RiGqwe7YAg02uM7favLqM55dk1wCgup4p
cmHg3f4bh7J33YbVhPnA2dQ=
=PxDf
-----END PGP SIGNATURE-----

--=-ZlNHLFKJuw+PkXU+Ui/x--




