Subject: Re: libraw1394 problems
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040128133548.GC11640@localhost>
References: <20040128133548.GC11640@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-F7KR9bmQP98JkwjJ79by"
Message-Id: <1075391733.22545.135.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 12:47:24 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

--=-F7KR9bmQP98JkwjJ79by
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2004-01-28 at 08:35, Arne Caspari wrote:
> Hello,=20
>=20
> I encounter a problem with libraw1394:=20
>=20
> I have a video capture device which converts analog video to digital and =
sends it over the 1394 bus.=20
>=20
> I receive the data with raw1394 and the rawiso interface. The device also=
 accepts FCP commands which are=20
> answered by FCP response packets and handled by an FCP handler.=20
>=20
> Now if I send lots of FCP packets to the device, I get bogus data in the =
isoch handler. length, channel, tag=20
> and the other fields contain wrong values and the data pointer points to =
a bogus location.=20
> What could be the reason for this?
>=20
> I should add that I could imagine that the converter sends malformed pack=
ets in the isoch stream while I send the=20
> devices settings. ( The device is rather primitive: The video chip is dir=
ectly connected to a 1394 link chip. There=20
> are no buffers and no controlling DSP so if the video chip does something=
 odd, the link chip may also behave strange ).=20
>=20
> Has anybody ever seen this before? Any ideas on how to handle such a situ=
ation?
>=20

As you know I have used iso very heavily combined with FCP/AVC. However,
rarely when used with raw1394_iso. I have never run into the issue.
However, I am ready to add raw1394_iso support to dvgrab and can see if
it reproduces. I have one DV camera and 2 DV/analog converters to test
with. I will let you know soon, and you will be able to fetch dvgrab
from CVS to try with your device.


--=-F7KR9bmQP98JkwjJ79by
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAGSz1RYZi/OsSN+sRAjQlAJ4qBMT5+ui3LEAJNqxuTPzILXE6AwCdHl0p
df4zUUgdfyrGJT8NSJ/UeKI=
=0Giy
-----END PGP SIGNATURE-----

--=-F7KR9bmQP98JkwjJ79by--




