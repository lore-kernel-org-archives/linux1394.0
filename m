From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: usb to firewire converter adapter
Date: Wed, 15 Jun 2011 23:18:40 +0200
References: <49842D102F377D4683C69A8B6679C564A1EA@GDRS-EXCHANGE10.gdrs.com>
In-Reply-To: <49842D102F377D4683C69A8B6679C564A1EA@GDRS-EXCHANGE10.gdrs.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2378705.Qidi9DApgF";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201106152318.48806.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: jconnor@gdrs.com

--nextPart2378705.Qidi9DApgF
Content-Type: Text/Plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(CC'ing because I don't know if jconnor is subscribed. And because it seems=
 to=20
be standard in kernel-related lists.)

On Wednesday 15 June 2011 22:40:29 jconnor@gdrs.com wrote:
> I have a usb to firewire adapter.  Should I be able to plug in a fire wire
> hard disk to my linux box and have it show up?

Please take a _good_ look at that converter before attempting this! If it=20
isn't a device with a volume of more then 5cm=C2=B3 filled with electronics=
 and is=20
cheaper then 20=E2=82=AC (or came "for free" with your camera), chances are=
 high that=20
it will not work and possibly destroy your firewire or usb or even both.

There are some cameras who use the same connector for both firewire and usb=
 and=20
decide on the electrical level which one to use. Using such a cable for a=20
normal firewire-hdd-enclosure will not work.

If you are concerned for the speed, take the hdd out of its enclosure and=20
connect it directly via (s)sata, it will be much faster then both fw400 and=
=20
usb2.

Have a nice day/night,

Arnold

--nextPart2378705.Qidi9DApgF
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAk35IbIACgkQuYLL1cDjHx01KwCeLFDJ/iaUQV5KccA22K4T0lZm
AEoAn1i+cv4pCOUBT5AICT5SqlxinK96
=7clH
-----END PGP SIGNATURE-----

--nextPart2378705.Qidi9DApgF--



