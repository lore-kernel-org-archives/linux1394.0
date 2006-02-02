Subject: mem1394 working
From: Johannes Berg <johannes@sipsolutions.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-2Pwu6RhpN0Be7yBwbYWd"
Message-Id: <1138893534.5063.1.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 07:20:09 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-2Pwu6RhpN0Be7yBwbYWd
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

I collected everything on
http://johannes.sipsolutions.net/Projects/mem1394

It's tested now and works for reading, writing isn't implemented yet.
There were some bugs in the previous patch for the dynamic device
registration (wrong checking of return value of cdev_add) and in the
node_interface registration (misnamed function) that have both been
corrected now.

If you want, I'll post the patches for a wider audience to lkml.

johannes

--=-2Pwu6RhpN0Be7yBwbYWd
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ+Ii3aVg1VMiehFYAQIjWg//fCrbcNZ5+ATxiS/Ye7XdNezT9MIamkq4
RM2U90oVgvVBiCMzPztoh+un8EMO519gpUxdqQ4qjhHHTj+AJSbA9XePWojcLzU8
couK41djPPzMqC8ovEDK3d9g5PpAwIIJgAoQNYRQRxgy4Jx+nDVULB/S8WkWBzw6
IPVI78Xdp01Owz8QrUJg1tGdhO0kiA1olsXFGwbG/RzPmYmSTfAxbi+fNEN9Pyxw
ZyvKbeGFzA2AFXTKRcF2VvcoG5Yo0bga8x4651WOWNO1/mD/9M+SRBH4OmZi0ESx
jlZexmAmw8gQ3kg1YkYKl4nP9FnME0NzKWu7vtZyYqsWQlBuSbDtobIRe/Rev6yO
IT8KfAlyGI+TobKaY+ZpdcdacvittCtMmehf3qtWaMx6MW0UF4HDNtA8mcYx3QsJ
JKgDGb4OF4HaUxD1q2pX6LEqgD+QppZj2yJ5ZuUc6XPESJRVdrXDYiKnmyBj+65Z
C8W3o+hLLRQr38mHGN3gogl2DQfuxDD7UMM6jGix81P5YywMTqYczwtKjhiC7LKT
FzMgRrpYobNSpiWfzoIj/Db5IjfrhP+835kCaAeRueZ+HH8ePHDJ22VgQR132IV3
elzhWqC+aHU3OjRLVnYoHXlmu8DhNXyl09XwJk+cfD/qqtCi7eC4ffkmn4esBPKQ
3sU6Xkkamf8=
=D26D
-----END PGP SIGNATURE-----

--=-2Pwu6RhpN0Be7yBwbYWd--




