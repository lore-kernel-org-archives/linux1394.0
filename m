Date: Sun, 20 May 2007 13:29:04 +0200
From: Elimar Riesebieter <riesebie@lxtec.de>
Subject: 2.6.22-rc2 built on ppc
Message-ID: <20070520112904.GM3253@aragorn.home.lxtec.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="bPrm2PuLP7ysUh6c"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ben.collins@ubuntu.com, stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

--bPrm2PuLP7ysUh6c
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi,

FYI, building the kernel modules with
gcc (GCC) 4.1.3 20070514 (prerelease) (Debian 4.1.2-7)
on my powerbook (PPC) gives:

...
drivers/firewire/fw-ohci.c: In function 'ar_context_tasklet':
drivers/firewire/fw-ohci.c:357: warning: unused variable 'ohci'
drivers/firewire/fw-ohci.c: In function 'context_release':
drivers/firewire/fw-ohci.c:502: warning: unused variable 'card'
drivers/firewire/fw-sbp2.c: In function 'complete_command_orb':
drivers/firewire/fw-sbp2.c:838: warning: unused variable 'device'
drivers/ieee1394/sbp2.c: In function 'sbp2util_remove_command_orb_pool':
drivers/ieee1394/sbp2.c:497: warning: unused variable 'host'
drivers/ieee1394/sbp2.c: In function 'sbp2util_mark_command_completed':
drivers/ieee1394/sbp2.c:588: warning: unused variable 'host'
...

If more info is needed, please contact me via PM, as I am not
subscribed.

Thanks for your patience
Elimar

--=20
  Never make anything simple and efficient when a way=20
  can be found to make it complex and wonderful ;-)

--bPrm2PuLP7ysUh6c
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFGUDEA3Ig8bsVPf7ARAspBAKC0CAYaKneLgVAkq5XIsHKwLWJJ6gCgiVgO
LqlQa89Csmi6jz3US5VqWTc=
=6NCA
-----END PGP SIGNATURE-----

--bPrm2PuLP7ysUh6c--



