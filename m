Date: Fri, 14 May 2021 12:32:21 +1000
From: Stephen Rothwell <sfr@canb.auug.org.au>
Subject: linux-next: removed trees
Message-ID: <20210514123221.7c21393f@canb.auug.org.au>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_//ZBZsTOrBVa24j=4YJf1Ka2";
 protocol="application/pgp-signature"; micalg=pgp-sha256
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Bartlomiej Zolnierkiewicz <b.zolnierkie@samsung.com>, Scott Wood <oss@buserror.net>, Christoph Hellwig <hch@lst.de>, Stefan Richter <stefanr@s5r6.in-berlin.de>, 1394 <linux1394-devel@lists.sourceforge.net>, Theodore Ts'o <tytso@mit.edu>, Andreas =?UTF-8?B?RsOkcmJlcg==?= <afaerber@suse.de>, Zhang Rui <rui.zhang@intel.com>, Eduardo Valentin <edubezval@gmail.com>, Arnd Bergmann <arnd@arndb.de>, "Jason A. Donenfeld" <Jason@zx2c4.com>

--Sig_//ZBZsTOrBVa24j=4YJf1Ka2
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

The following tree have been removed form linux-next because they have
not been updated in more than a year.  If you want a tree reinstated,
just let me know.

fbdev
fsl
generic-ioremap
ieee1394
  this contains the single commit
	67f8e65e4fc1 firewire: net: remove set but not used variable 'guid'
random
realtek
thermal-rzhang
thermal-soc
y2038
zx2c4

--=20
Cheers,
Stephen Rothwell

--Sig_//ZBZsTOrBVa24j=4YJf1Ka2
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEENIC96giZ81tWdLgKAVBC80lX0GwFAmCd4TUACgkQAVBC80lX
0GwJsQf/TLLwsZGHoWiRtnRa6CuE4kbsToeqV8skczSRsZ5OJVlirrKahGw8liUX
YXrr1mdCFlfTwBIcVB+EXfQy+AKOToJzX6u987Sdrm0OylVW65eWIEiEkWDCnrk5
f2z1HyNQwfwGrXz5Eamq5+B78Kmxgmx5OyNfjf6JaWCGGJU7MdP8AhCt01FK4yGK
GoLhVbZkswLcI26FE0It1RoKpbm/iao9iXc24hwgw0UMh8GlMJPwQ6OT6tblSBTT
828gUu/h4EgbSabMBPLZRoIiSd2pDy0Nzn9QVMyDT68jsaWxSV1jSjoviOj2vOe1
zZ3JQZdWo6uVXVSleJzWWykGR3qaYg==
=xOi6
-----END PGP SIGNATURE-----

--Sig_//ZBZsTOrBVa24j=4YJf1Ka2--



