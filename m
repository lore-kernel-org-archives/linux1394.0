Subject: Re: mem1394 working
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43E2557E.7020005@s5r6.in-berlin.de>
References: <1138893534.5063.1.camel@localhost>
	 <43E2557E.7020005@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-azZx60aRDP9Zk1+awhCk"
Message-Id: <1138908161.3621.0.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 11:24:00 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-azZx60aRDP9Zk1+awhCk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2006-02-02 at 19:54 +0100, Stefan Richter wrote:

> A quick remark about your new add-mem1394-to-build.patch: I assume you=20
> would like to get this driver into the "official" kernel. Therefore you=20
>   should not make it dependent on CONFIG_IEEE1394_EXPORT_FULL_API.=20
> Instead, export all 1394 core symbols which mem1394 needs.=20
> CONFIG_IEEE1394_EXPORT_FULL_API is only meant to provide a certain level=
=20
> of compatibility to out-of-tree projects.

Makes sense. I'll update the patches to export the relevant symbol all
the time.

> mem1394.c and mem1394.h should be provided in Linux' canonical patch=20
> format too. (Could both be put into add-mem1394-to-build.patch.)

Right. Will do that for posting.

johannes

--=-azZx60aRDP9Zk1+awhCk
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ+JcAKVg1VMiehFYAQKf4Q/+MkuPMF7eSWkNTP90j8SyTYKccE752yoK
QQ7o+yKKmrfVHlasdMp7PB4OEKcrjB/gYJpMj9dWCOGD+TGUPTfKPs5Kl0i5AOTa
PneTkPLvS/ZbthqFFE+6GaFNV2wOvttutR5Gh5GSoneRG8XPFUzskxHMzNmiUk49
QD7jHGjlwQRhc/ZOo3+7HaMFRbfI82JlOOvaDGdOI/7QoVoODmZOL+J6bXMkKGRn
rq0GxfD7hVlJmRcooi0Mp3DxdLSYWOw3tfPqxciSwXj2wjiZsEE31FMV55cesONJ
RgFy+/kt99Hy53EJA+rUQiEgtqziehRhYVYfdEUVG1l1Og9NLq/24O5Y1Z8ixwAz
ntlfUk5H7SzyQcTgwT3CehiLsCOhMvPR0zBuQva0VHZlMy4XIACn/5LWshFfzl0z
E4w8x28fEHyl/M9zrJyr/3UfQd/of+vWOP4wbYsomIi07mlX+je+aE2NNQ+HeaJL
/d3x7axwh2SobPdobNSJa8Fq2/fl1H6taCLdVl4clHWMZU+NqJ3UC7TcZS3C1dqU
0O6F5+b5kHJxd7m+kBK+UNT0b9ri4N1/RRl2X8LnLR6SvLnKKd/e37fbDLuAbxpL
96DFehy76593hQ8J/fvJMNfyO0xbb6LRyE4TC7hn1uBgBg7YQpGpXbaTZa/PanUS
25j4NaCcy+k=
=ipRt
-----END PGP SIGNATURE-----

--=-azZx60aRDP9Zk1+awhCk--




