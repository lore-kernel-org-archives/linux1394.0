Subject: libraw1394-2.0.5 documentation
From: =?iso-8859-1?Q?Sebastian_Sch=FCppel?=
	<sebastian.schueppel@etit.tu-chemnitz.de>
Message-Id: <C945C6FF-80E0-4D77-A2C9-F1E7E4DD8A4D@etit.tu-chemnitz.de>
Date: Tue, 26 Jan 2010 15:58:49 +0100
Mime-Version: 1.0 (Apple Message framework v1077)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey,

I just want to make some quick notes about the libraw1394-2.0.5 which i got=
 from http://sourceforge.net/projects/libraw1394/files/libraw1394/libraw139=
4-2.0.5.tar.gz

The README file still includes the old website www.linux1394.org which shou=
ld be update to http://ieee1394.wiki.kernel.org
=20
I checked the documentation file libraw1394.sgml with the following command=
: 'nsgmls -s libraw1304.sgml' and got the following warnings:
nsgmls:libraw1394.sgml:4:0:E: no document type declaration; will parse with=
out validation
nsgmls:libraw1394.sgml:110:31:E: general entity "lt" not defined and no def=
ault entity
nsgmls:libraw1394.sgml:1684:37:E: general entity "gt" not defined and no de=
fault entity

The result of this is, when converting the sgml document with 'docbook2html=
' all less than and greater than symbols are displayed wrong.=20

This is all done using the current ubuntu 9.10 version.=20


