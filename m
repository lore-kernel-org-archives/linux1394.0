Subject: DV in libiec61883
From: Dan Dennedy <dan@dennedy.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-7v0FRRgtlPl/1xLwASqW"
Message-Id: <1079159503.9872.13.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 12 22:32:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-7v0FRRgtlPl/1xLwASqW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

I have committed to Subversion perhaps a nearly full implementation of
DV transmission and capture in libiec61883 along with a nicely working
example. Your CIP packetizer code works perfectly :-).

I do not plan to add any other buffering capabilities to the lib. If one
needs more buffering between the utility and application (such as ffmpeg
or xine, etc) to prevent packet drops, I suggest using dvgrab. For
example,
./test-dv | dvgrab --stdin | playdv --nommap
will preview the video while capturing the DV to an AVI file.

One specifies a file to test-dv to transmit or '-' to transmit from
stdin:
smil2raw | ./test-dv -

Finally, there is both a streaming-DIF-block as well as a frame
interface for reception. The example uses the frame interface.

+-DRD-+


--=-7v0FRRgtlPl/1xLwASqW
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAUqrPRYZi/OsSN+sRAsIhAKDnPvKb7cCq3ZGj/vAMSv6vkQLvuACg7BMV
kFPtt7SWyKNJ0zvLLBXpQYE=
=9JFu
-----END PGP SIGNATURE-----

--=-7v0FRRgtlPl/1xLwASqW--




