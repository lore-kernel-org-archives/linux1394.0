From: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>
Subject: Re: [BUG] firewire: mass-storage i/o-problems
Date: Mon, 23 Jul 2007 20:00:46 +0200
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<200707231853.36859.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A4E021.50300@s5r6.in-berlin.de>
In-Reply-To: <46A4E021.50300@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1264203.RqST0LIeBm";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200707232000.49835.andreas.messer@stud-mail.uni-wuerzburg.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

--nextPart1264203.RqST0LIeBm
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Stefan Richter wrote:
> Andreas Messer wrote:
> > Hmm now also the old fw driver don't likes the harddisc anymore:
>
> Sometimes after a messed-up session it helps to power-cycle the disk,

Tried that several times. didn't help. But don't waste your time with that.=
 I=20
googled and found out, that the harddisc enclosure uses a Prolific PL-3507
Chipset, a very buggy one.

With my cdrom i only have problems, when i first plug in the fw-cable and t=
hen=20
switch on the enclosures power supply. It worked nice with the new fw drive=
r.=20
I burned a DVD without any problems. Here the chipset says it is from LSI.



--nextPart1264203.RqST0LIeBm
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBGpOzRkLO6qowrr1ERAiaxAJ0XulnIW4MridY9mUsbhNJSSLQO2ACgxSlk
vIhovehX2MXw7Nhgm4WAtT8=
=Ljjh
-----END PGP SIGNATURE-----

--nextPart1264203.RqST0LIeBm--



