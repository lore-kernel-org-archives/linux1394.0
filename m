Subject: Re: [PATCH] [libraw1394] Check for EINTR in loop_iterate
From: Jonas Bonn <jonas@southpole.se>
In-Reply-To: <1206559863.11034.6.camel@aries.csail.mit.edu>
References: <47EA5BA2.9020704@southpole.se>
	<27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
	<1206559863.11034.6.camel@aries.csail.mit.edu>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-oGEKUDd5HIGaET9e94/G"
Date: Wed, 26 Mar 2008 20:54:46 +0100
Message-Id: <1206561286.20057.32.camel@satguru>
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

--=-oGEKUDd5HIGaET9e94/G
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable


> When using sigaction(), you have to manually specify the SA_RESTART flag
> if you want the same behavior as signal().
>=20
> Jonas, I suspect if you add SA_RESTART to your sigaction() invocation,
> the problem will go away for you.
>=20

I set this up through glib for this particular application with their
g_spawn family of functions... I took a look at the code there now and
it does seem that sigaction is invoked without SA_RESTART.

> However, it's still probably a good idea to handle EINTR more gracefully
> in libraw1394, at least so it doesn't result in a crash.
>=20

Agreed... using SA_RESTART is not a requirement, even though it makes sense=
 to usually do so.

/Jonas

--=-oGEKUDd5HIGaET9e94/G
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBH6qoG70gcjN2673MRAir2AJ4hSSoLsEhZpKD4jZRIVFr681PzZwCgli0L
pHpzOZ2UbRn8gAU49i4Lt3o=
=Thma
-----END PGP SIGNATURE-----

--=-oGEKUDd5HIGaET9e94/G--




