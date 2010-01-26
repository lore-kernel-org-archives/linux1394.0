Message-ID: <4B5F2D5B.9050003@s5r6.in-berlin.de>
Date: Tue, 26 Jan 2010 18:58:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394-2.0.5 documentation
References: <C945C6FF-80E0-4D77-A2C9-F1E7E4DD8A4D@etit.tu-chemnitz.de>
In-Reply-To: <C945C6FF-80E0-4D77-A2C9-F1E7E4DD8A4D@etit.tu-chemnitz.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

Sebastian Sch=FCppel wrote:
> The README file still includes the old website www.linux1394.org which sh=
ould be
> update to http://ieee1394.wiki.kernel.org

You could send a patch. ;-)

> I checked the documentation file libraw1394.sgml with the following comma=
nd:
> 'nsgmls -s libraw1304.sgml' and got the following warnings:
> nsgmls:libraw1394.sgml:4:0:E: no document type declaration; will parse wi=
thout validation
> nsgmls:libraw1394.sgml:110:31:E: general entity "lt" not defined and no d=
efault entity
> nsgmls:libraw1394.sgml:1684:37:E: general entity "gt" not defined and no =
default entity
>=20
> The result of this is, when converting the sgml document with 'docbook2ht=
ml' all less
> than and greater than symbols are displayed wrong.=20
>=20
> This is all done using the current ubuntu 9.10 version.=20

There was a respective update committed to libraw1394.git.  Would be
good if you could test whether this is adequate on Ubuntu or more is amiss.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D=3D-=3D-
http://arcgraph.de/sr/



