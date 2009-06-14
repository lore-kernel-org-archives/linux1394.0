Date: Sun, 14 Jun 2009 12:36:56 +0200
From: Guus Sliepen <guus@sliepen.org>
Subject: Re: [PATCH] firewire: core: use more outbound tlabels
Message-ID: <20090614103656.GT6540@sliepen.org>
References: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="niUlcCfh/sMBwTxc"
Content-Disposition: inline
In-Reply-To: <tkrat.e2bb42d0db655b15@s5r6.in-berlin.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--niUlcCfh/sMBwTxc
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sun, Jun 14, 2009 at 11:44:24AM +0200, Stefan Richter wrote:

> This appears to be a typo.  Tlabel is a 6 bits wide datum; we should
> wrap it after 63 rather than 31.
[...]
> -	card->current_tlabel =3D (card->current_tlabel + 1) & 0x1f;
> +	card->current_tlabel =3D (card->current_tlabel + 1) & 0x3f;
>  	card->tlabel_mask |=3D (1 << tlabel);

But tlabel_mask is an int, so it can only hold 32 bits. Shouldn't it be
uint64_t then?

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--niUlcCfh/sMBwTxc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAko00sgACgkQAxLow12M2ntR7gCgkTBAoVo4UOVkp4k1rKK87W9q
fWoAoJZOT0eNyvIteKLrhb4hice+PpOK
=q4na
-----END PGP SIGNATURE-----

--niUlcCfh/sMBwTxc--



