Subject: Re: raw1394 bandwidth allocation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040128131845.GA11640@localhost>
References: <20040128095808.GA8625@localhost>
	 <6474.1075290779@www57.gmx.net>  <20040128131845.GA11640@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-ta0K1fJnXQ7/BfCd3Ffb"
Message-Id: <1075391472.22545.130.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 22:36:53 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

--=-ta0K1fJnXQ7/BfCd3Ffb
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2004-01-28 at 08:18, Arne Caspari wrote:
> > I think there were arguments against supporting the bandwidth allocatio=
n. I
> > think=20
> > the reason was that different devices behave in different ways, so that=
 it
> > usually=20
> > works better without allocating.=20

Yes, I raised the issue.

> I remember such arguments but I do not agree to them. I use IIDC conform =
cameras=20
> and the IIDC spec requires the controlling host to allocate bandwidth. So=
 their=20
> behaviour is well defined.=20

Of course, you do not agree because you do not see past IIDC ;-)
However, if it is implemented in such as way that the fd is only tracked
when a public libraw1394 function allocates bandwidth, then it will work
regardless of protocol.

> If you are using a device for which no such specification exists, you may=
 still=20
> operate as usual - without BW allocation.=20

that puts too much protocol context in *raw*1394.

> >=20=20
> > Can you please post this code ? I'm interested in it. I'd also like to =
have
> > some=20
> > kind of bandwidth allocation.=20
>=20
> Not at this time - unfortunately. It is uncertain whether this code will =
become open=20
> sourced or not.=20

nice, so your employer does not understand that they benefited enough
from open source that they can give back just a little?

> I think Ben Collins ( or was it Dan Dennedy ) once sent me some sample co=
de he used=20
> for BW allocation. Maybe you could ask him about that. I can also look if=
 I can find=20
> his code in my archives or it may also be in the mailing lists archives.

Yes, I did. If you need some, see dv1394d on SourceForge in
dv1394d/src/raw1394util.c

> > > there are reasons why it should go into the module:=20=20=20=20=20=20
> > >=20=20
> > > If the application crashes, there is no reliable way to free the reso=
urces
> >=20
> > > the app has previously  allocated. If you then restart the applicatio=
n, it
> > will=20=20
> >=20=20
> > How about signal handlers ?=20
>=20
> I already thought about that but if the module handles that, it would be =
far better.=20
> I use this code in a library providing a unified API to video capture dev=
ices.=20
> While this lib could install a signal handler the user would have to take=
 care to call=20
> my signal handler also if he installs his own signal handler. But since n=
o user reads=20
> the docs saying he has to do so, this is a potential source of errors.=20

I agree this can be a problem.

> I wont have such problems if raw1394 would handle it in the described way=
.=20

How about in a modified way of what you describe? There is no way you
will get automatic bandwidth allocation in raw1394. However, we may be
able to do simple bandwidth *management* upon user request--a
combination of both what you and Alexander are suggesting.



--=-ta0K1fJnXQ7/BfCd3Ffb
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAGSvwRYZi/OsSN+sRAhKQAKCMn3rCcSQIE6LYucrfkcmhohDvFACfeZ7I
ZNkLkBRvxftOLbNb5Rngo20=
=nyyj
-----END PGP SIGNATURE-----

--=-ta0K1fJnXQ7/BfCd3Ffb--




