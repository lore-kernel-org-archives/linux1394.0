Date: Tue, 11 Mar 2008 14:02:31 +1100
From: Stephen Rothwell <sfr@canb.auug.org.au>
Subject: linux-next: semaphore tree merge conflicts
Message-Id: <20080311140231.e69c631b.sfr@canb.auug.org.au>
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg="PGP-SHA1";
	boundary="Signature=_Tue__11_Mar_2008_14_02_31_+1100_J0h8tRaSIsaGttK0"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Wilcox <matthew@wil.cx>
Cc: linux-next@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

--Signature=_Tue__11_Mar_2008_14_02_31_+1100_J0h8tRaSIsaGttK0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi Willy,

The semaphore tree today conflicts with drivers/firewire/fw-device.c
where the ieee1394 next tree has removed an include of linux/rwsem.h and
added linux/string.h.  I can cope with this one for now.

(I actually left linux/rwsem.h in today by accident)
--=20
Cheers,
Stephen Rothwell                    sfr@canb.auug.org.au

--Signature=_Tue__11_Mar_2008_14_02_31_+1100_J0h8tRaSIsaGttK0
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFH1fZNTgG2atn1QN8RAp1mAJ4mX8lY/Z4eXJBczWGFkILkagvi1gCZATDl
VcyJ4wrPu0Oo8FhPsSzXtAo=
=4/TX
-----END PGP SIGNATURE-----

--Signature=_Tue__11_Mar_2008_14_02_31_+1100_J0h8tRaSIsaGttK0--



