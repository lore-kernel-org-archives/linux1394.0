Message-ID: <479111D0.8020700@redhat.com>
Date: Fri, 18 Jan 2008 15:53:36 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: current fw-sbp2 stability
References: <478D49F6.6000201@s5r6.in-berlin.de> <4791083D.2080203@redhat.com>
	<47911061.1020705@s5r6.in-berlin.de>
	<479110E6.9040707@s5r6.in-berlin.de>
In-Reply-To: <479110E6.9040707@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigB7EA9EA6668080793AA5BBCF"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB7EA9EA6668080793AA5BBCF
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Stefan Richter wrote:
> Stefan Richter wrote:
>> Jarod Wilson wrote:
>>> for a short-term fw-sbp2 fix, we could simply
>>> slap an extra zero onto SPB2_ORB_TIMEOUT to give it the same value as t=
he old
>>> stack.
>> Or multiply it by ten if it is for a login ORB.
>>
>> 2s should be fine for reconnect; sbp2 uses 1s there.
>> logout should also have at most 2s timeout, better 1s.
>=20
> Otherwise, logout will needlessly clog the sbp2 workqueue thread.

Oh, gah. Ignore the patch I just sent up, definitely need to split up the
timeout values a bit.


--=20
Jarod Wilson
jwilson@redhat.com



--------------enigB7EA9EA6668080793AA5BBCF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHkRHQtO+bni+75QMRAnGgAKCNEm8ZmVJ+L0TWa+zHoBOfY52w2ACfWUgO
tQmK61HZ+V/0u7GaTZOoC+g=
=wfKz
-----END PGP SIGNATURE-----

--------------enigB7EA9EA6668080793AA5BBCF--



