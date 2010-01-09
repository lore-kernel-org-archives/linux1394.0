Date: Sat, 9 Jan 2010 16:27:00 +0100
From: Guus Sliepen <guus@debian.org>
Subject: libraw1394 v2.0.5 docbook errors
Message-ID: <20100109152700.GK3056@sliepen.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="TB36FDmn/VVEgNH/"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

--TB36FDmn/VVEgNH/
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello,

I'm trying to build Debian packages for libraw1394 2.0.5, but there is a
problem when docbook tries to convert doc/libraw1394.sgml. The output of db=
2ps
libraw1394.sgml is:

Using catalogs: /etc/sgml/catalog
Using stylesheet: /usr/share/docbook-utils/docbook-utils.dsl#print
Working on: /home/users/guus/scratch/libraw1394/libraw1394-2.0.5/doc/libraw=
1394.sgml
jade:/home/users/guus/scratch/libraw1394/libraw1394-2.0.5/doc/libraw1394.sg=
ml:4:0:E: no document type declaration; will parse without validation
jade:/home/users/guus/scratch/libraw1394/libraw1394-2.0.5/doc/libraw1394.sg=
ml:110:31:E: general entity "lt" not defined and no default entity
jade:/home/users/guus/scratch/libraw1394/libraw1394-2.0.5/doc/libraw1394.sg=
ml:1684:37:E: general entity "gt" not defined and no default entity
jade:/usr/share/sgml/docbook/stylesheet/dsssl/modular/print/dblists.dsl:155=
:18:E: 1st argument for primitive "string=3D?" of wrong type: "#f" not a st=
ring
[last line repeated 5 more times]

When uncommenting the DOCTYPE header, the error is different:

jade:/tmp/libraw1394.sgml:894:13:E: element "REFENTRYINFO" undefined
[repeated 65 more times]

There is also a duplicate ID being used:

jade:/tmp/libraw1394.sgml:3233:14:E: ID "API-INT" already defined
jade:/tmp/libraw1394.sgml:3186:14: ID "API-INT" first defined here

Does "make doc" work for you or not? If yes, can you tell me which versions=
 of
the DocBook and Jade you are using? If not, can someone fix this? I have no
experience with DocBook myself.

--=20
Met vriendelijke groet / with kind regards,
      Guus Sliepen <guus@debian.org>

--TB36FDmn/VVEgNH/
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAktIoEMACgkQAxLow12M2ntJ1wCeI3uAQ5+JXjHilmrJ839F3b6y
6EwAoIakHvVG+s4XkwMrKyrH3UM7xh+s
=31jb
-----END PGP SIGNATURE-----

--TB36FDmn/VVEgNH/--



