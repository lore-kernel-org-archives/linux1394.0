From: Arnold Krille <arnold@arnoldarts.de>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Sat, 22 May 2010 16:31:11 +0200
References: <201005221152.o4MBqLFO011927@mercury.physics.adelaide.edu.au>
	<4BF7DE66.7000702@s5r6.in-berlin.de>
In-Reply-To: <4BF7DE66.7000702@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart27129400.vuyXgqJA8S";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <201005221631.17521.arnold@arnoldarts.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jonathan Woithe <jwoithe@localhost>

--nextPart27129400.vuyXgqJA8S
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

On Saturday 22 May 2010 15:38:46 Stefan Richter wrote:
> Jonathan Woithe wrote:
> > Stefan Richter wrote:
> > In addition, recent posts on the ffado website basically say that the n=
ew
> > stack still doesn't work with ffado (or at the very least gives an
> > ambigious answer for new users):
> >   Is ffado running with the new firewire stack?
> >   The answer is kind of yes. ... The other answer is still no.

This is due to the fact that there are two ideas of running ffado on the ne=
w=20
stack: one is to run the current ffado on the new stack. Which works since=
=20
libraw1394 2.0.5 and kernel 2.6.32. And the second is to have ffado run=20
natively on juju, that is without libraw1394 in between. And that is nowher=
e=20
near working...

> Actually, an announcement of a concrete removal schedule is among else
> meant to help reduce confusion of that sort.
>=20
> BTW, what is holding up a v2.0.1 release of your v2.0 branch?

That is planned, only I did not yet have enough time. And I would like to g=
et=20
some reassurance that the changes in the 2.0-branch work on juju...

> That
> would make the answer to above question as simple as it possibly can
> get:  The answer is YES if you have
>   - FFADO v2.0.1 or higher
>   - libraw1394 v2.0.5 or later (newest is recommended, 2.0.5 is current)
>   - kernel 2.6.32 or later (newest is recommended, 2.6.34 is current)
> Note how 2 out of 3 of the mentioned projects manage to get bug fixes
> pushed from their repos out into actual releases in a fairly timely
> manner.  ;-)


--nextPart27129400.vuyXgqJA8S
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAkv36rEACgkQuYLL1cDjHx2a4wCdF91moC2IWjhHuZ/zGbd/UHh/
0LkAn1yjiH1Q0i/4Oj/t/fXG5gZzLQG5
=n7Ti
-----END PGP SIGNATURE-----

--nextPart27129400.vuyXgqJA8S--



