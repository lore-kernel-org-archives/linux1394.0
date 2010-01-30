Date: Sat, 30 Jan 2010 17:32:24 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394-2.0.5 documentation
In-Reply-To: <tkrat.e6e0ca2447d90c0e@s5r6.in-berlin.de>
Message-ID: <tkrat.c1440db515953930@s5r6.in-berlin.de>
References: <C945C6FF-80E0-4D77-A2C9-F1E7E4DD8A4D@etit.tu-chemnitz.de>
	<4B5F2D5B.9050003@s5r6.in-berlin.de>
	<37A1AEC9-FAFA-43A1-B503-D2276B0E5877@etit.tu-chemnitz.de>
	<tkrat.e6e0ca2447d90c0e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

On 30 Jan, Stefan Richter wrote:
> On 28 Jan, Sebastian Sch=FCppel wrote:
>> I tested the libraw1394.sgml again on my ubuntu and it displays all
>> characters right as far as I see it. At work we have a scientific
>> linux and  'make doc' brings a lot of the following warnings:
>>=20
>> jade:/usr/share/sgml/docbook/xml-dtd-4.1.2-1.0-25/ent/iso-lat1.ent:8:18:=
E: "X00E2" is not a function name
[...]
>> It seems to generate the correct files though.
>=20
> I have seen those messages too with
> /usr/share/sgml/docbook/xml-simple-dtd-4.1.2.4/ent/iso-lat1.ent
> from Gentoo's package docbook-xml-simple-dtd-4.1.2.4-r2.

I deinstalled docbook-xml-simple-dtd, and jade uses docbook-xml-dtd v4.5
now.  All of the entity related warnings are gone, only the following
are shown:

jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/docbook.dsl:54:137=
:Q: number of ID references in start-tag must not exceed GRPCNT (32)=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/docbook.dsl:53:0:Q=
: number of ID references in start-tag must not exceed GRPCNT (32)=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/../common/../commo=
n/dbl1bg.ent:168:282:Q: length of interpreted parameter literal must not ex=
ceed LITLEN (240)=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20
jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/../common/../commo=
n/dbl1bg.ent:169:282:Q: length of interpreted parameter literal must not ex=
ceed LITLEN (240)=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20
jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/../common/../commo=
n/dbl1ru.ent:188:290:Q: length of interpreted parameter literal must not ex=
ceed LITLEN (240)=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20
jade:/usr/share/sgml/docbook/dsssl-stylesheets-1.79/html/../common/../commo=
n/dbl1ru.ent:189:290:Q: length of interpreted parameter literal must not ex=
ceed LITLEN (240)

"make doc" produces the expected result nevertheless.  I suppose it is
all just noise caused by buggy catalogs or style sheets.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D=3D=3D=3D-
http://arcgraph.de/sr/




