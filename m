Message-ID: <405E1578.3060601@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394 misc fixes
References: <405DE3ED.6060709@bitplanet.net>
In-Reply-To: <405DE3ED.6060709@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 14:24:00 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Kristian=20H=F8gsberg=20wrote:
>=20=20=20=20=20-=20m4=20macros=20need=20stricter=20quoting

Just=20as=20a=20matter=20of=20interest:=20Why=20do=20we=20need=20this=20str=
icter=20quoting=20and=20
in=20which=20cases=20will=20it=20work=20better=20than=20before=20(without=
=20stricter=20quoting)?

>=20With=20these=20changes=20make=20dist=20works=20again=20and=20you=20can=
=20build=20an=20rpm=20from=20
>=20the=20tar.gz=20file.=20=20So=20far=20it's=20pretty=20trivial,=20but=20t=
his=20last=20bit=20requires=20
>=20concensus:
>=20
>=20=20=20=20=20-=20bump=20libraw1394=20version=20to=201.1.0

since=20I=20was=20the=20first=20one=20who=20suggested=20this,=20I=20=20of=
=20course=20agree=20that=20we=20
have=20to=20bump=20version=20to=201.1.0.

It=20would=20be=20nice,=20if=20we=20have=20some=20new=20features=20to=20jus=
tify=20a=20new=20major=20
number,=20but=20anyway=20because=20of=20the=20inconsistency=20of=20the=20ve=
rsion=20number=20in=20
configure.ac,=20we=20have=20to=20release=201.1.0=20soon.


>=20Index:=20libraw1394.spec.in
>=20=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20---=20libraw1394.spec.in=09(revision=200)
>=20+++=20libraw1394.spec.in=09(revision=200)
>=20@@=20-0,0=20+1,80=20@@
>=20+%define=20prefix=20/usr
>=20+
>=20+Name:=20@PACKAGE@
>=20+Version:=20@VERSION@
>=20+Release:=201
>=20+Copyright:=20LGPL
>=20+Group:=20Libraries
>=20+Source:=20http://linux1394.org/@PACKAGE@/@PACKAGE@-@VERSION@.tar.gz
>=20+URL:=20http://linux1394.org
>=20+BuildRoot:=20/var/tmp/@PACKAGE@-@VERSION@-root
>=20+Summary:=20Streaming=20library=20for=20IEEE1394
>=20+BuildRequires:=20openjade

Summary=20and=20BuildRequirements=20look=20like=20copy&paste=20from=20somew=
here=20else=20
and=20need=20to=20be=20fixed.

Another=20thing,=20that=20should=20be=20fixed,=20before=20we=20release=20a=
=20new=20version=20of=20
libraw1394=20(in=20fact=20it=20should=20have=20been=20fixed=20before=20the=
=20release=20of=20
Linux=202.6)=20is=20the=20handling=20of=20the=20protocol=20version=20stored=
=20in=20
handle->protocol_version=20(in=20libraw1394)=20and=20fi->protocol_version=
=20(in=20
raw1394=20kernel=20module).

Since=20we=20introduced=20new=20functionality=20to=20the=20kernel=20module=
=20(e.g.=20
RAW1394_REQ_GET_ROM,=20RAW1394_REQ_PHYPACKET=20etc.=20and=20the=20rawiso=20=
stuff),=20
RAW1394_KERNELAPI_VERSION=20should=20be=20(or=20should=20have=20been)=20inc=
reased=20to=205.

The=20raw1394=20kernel=20module=20and=20libraw1394=20use=20a=20sophisticate=
d=20mechanism=20
to=20ensure,=20that=20both=20use=20the=20same=20protocol.
When=20calling=20raw1394_new_handle,=20libraw1394=20and=20the=20raw1394=20k=
ernel=20
module=20will=20negotiate=20the=20version=20of=20the=20used=20protocol.=20l=
ibraw1394=20
requests=20a=20version=20number,=20and=20the=20kernel=20either=20accepts=20=
it=20or=20returns=20
RAW1394_ERROR_COMPAT=20and=20the=20version=20number=20supported=20by=20the=
=20kernel=20
number.=20The=20current=20version=20number=20is=204=20since=20the=20last=20=
release=20of=20
libraw1394=20by=20Andreas=20Bombe=20(i.e.=20libraw1394=200.9).
Libraw1394=20requests=20version=204.=20If=20the=20kernel=20only=20supports=
=20version=203=20
(which=20is=20only=20true=20for=20really=20old=20versions=20of=20the=20driv=
er=20used=20in=20Linux=20
2.0=20kernels)=20it=20will=20also=20work=20with=20version=203.
The=20kernel=20does=20the=20same:=20It=20accepts=20protocol=20version=203=
=20and=204=20(the=20only=20
difference=20is=20that=20version=204=20reports=20the=20IRM=20id=20to=20user=
=20space;=20version=203=20
did=20not).=20So=20according=20to=20these=20version=20numbers=20current=20k=
ernels=20could=20
work=20with=20very=20old=20versions=20of=20libraw,=20and=20current=20versio=
ns=20of=20libraw=20
could=20also=20work=20with=20very=20old=20versions=20of=20the=20drivers.

We=20should=20have=20increased=20this=20version=20number=20whenever=20we=20=
changed=20=20this=20
API=20in=20released=20kernels=20(e.g.=20when=20adding=20the=20ARM=20stuff=
=20or=20the=20rawiso=20
API).=20Unfortunately=20we=20did=20not=20do=20this.=20This=20is=20a=20real=
=20pity.
I=20already=20pointed=20out=20this=20problem=20on=20Dec=204th=20last=20year=
,=20but=20
unfortunately=20I=20did=20not=20(and=20obviously=20nobody=20else=20did)=20f=
ix=20this=20problem.

We=20should=20really=20fix=20this=20for=20the=20next=20release=20(or=20remo=
ve=20this=20protocol=20
version=20checking=20feature).=20I=20think,=20if=20it=20is=20properly=20mai=
ntained=20it=20
could=20be=20really=20useful=20to=20check,=20if=20the=20installed=20libraw1=
394=20and=20the=20
running=20Linux=20kernel=20are=20compatible.

Therefore=20I=20have=20this=20checklist=20of=20things,=20which=20should=20b=
e=20checked=20
before=20releasing=20a=20new=20version:
1)=20Is=20the=20version=20number=20in=20configure.ac=20(and=20everywhere=20=
else,=20where=20we=20
might=20store=20a=20version=20number)=20in=20sync=20with=20the=20version=20=
number=20of=20the=20
release?
2)=20If=20the=20kernel=20space/user=20space=20interface=20was=20changed:=20=
Is=20
protocol_version=20maintained=20properly?=20Which=20versions=20of=20Linux=
=20do=20we=20work=20
together,=20do=20we=20also=20support=20older=20kernels=20or=20do=20we=20req=
uire=20the=20users=20to=20
upgrade=20the=20kernel?
3)=20If=20interfaces=20of=20the=20library=20were=20changed=20(which=20is=20=
probably=20true=20for=20
all=20major=20releases):=20Were=20the=20.so=20numbers=20(i.e.=20lt_major,=
=20lt_revision=20
and=20lt_age=20in=20configure.ac)=20updated?
4)=20Do=20the=20contributed=20tools=20(dumpiso,=20sendiso=20and=20in=20part=
icular=20
testlibraw)=20work=20correctly=20with=20this=20version=20of=20libraw1394?=
=20Should=20we=20
add=20have=20we=20added=20new=20tests=20to=20testlibraw=20to=20test=20the=
=20new=20features?

Manfred




