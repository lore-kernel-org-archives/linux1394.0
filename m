Subject: Re: sbp2, multiple hosts and logging out.
Message-ID: <20030803124630.GA2289@superduper.net>
References: <20030717192530.GA1240@superduper.net>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="BOKacYhQ+x31HxR3"
Content-Disposition: inline
In-Reply-To: <20030717192530.GA1240@superduper.net>
From: Sam Clegg <sam@superduper.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug  3 05:48:06 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--BOKacYhQ+x31HxR3
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thu, Jul 17, 2003 at 08:25:30PM +0100, Sam Clegg wrote:
> I'm sure this question has come up before regarding ipods but I
> haven't managed to find the answer.  Is there a way to trigger
> logging out of an sbp2 device without unloading the module?  The
> ipod likes to be logged out before its disconnect I haven't found
> a way to do it without unloading sbp2.

Anyone know if logging in/out without module load/unload is going to=20
be an option?=20=20

Looks like module unloading is turned off by default in 2.6! And
thats the only way to get an ipod unplugged correctly right now..

sam
--=20
sam clegg
:: sam@superduper.net :: http://superduper.net/ :: PGP : D91EE369=20
$superduper: .signature,v 1.13 2003/06/17 10:29:24 sam Exp $

--BOKacYhQ+x31HxR3
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.2 (GNU/Linux)

iD8DBQE/LQQmLOvxONke42kRAqCrAJ9UaoqPiuCWWSwxnHWj7Z+yU/wroACgkaTk
ntpXF5PbqhzbSUsDJKp6Fp4=
=HyAY
-----END PGP SIGNATURE-----

--BOKacYhQ+x31HxR3--



