Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: [PATCH 0/4] New firewire stack - updated patches
Date: Thu, 21 Dec 2006 11:47:12 -0000
Message-ID: <BB29C48515F7A84FA1892C01BA3139270146DA10@muttley.corp.oxsemi.com>
From: "Duncan Beadnell" <duncan.beadnell@oxsemi.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org


> > Well... I don't think eth1394 was ever used much and it's=20
> not something
> > I plan to port over.
>=20
> It is used, even though it is not very robust because it is=20
> not actively
> maintained (yet). If your stack will shape up to become a potential
> replacement of mainline's stack, I'm sure _someone_ will do the port.


eth1394 is more widely used than may be apparent.

IP over 1394 is the basis for a number of activities in the 1394 Trade Asso=
ciation including "IEEE1394 Bridged over Coaxial Cable" and "Isochronous IP=
 over 1394".=20

The IEEE1394 Bridged over Coaxial Cable work allows the connection of 1394 =
clusters in different rooms through the already installed coaxial cable and=
 the specification work includes the definition of the transport of AV/C co=
mmands over IP. This work dovetails nicely with CEA-2027-B and the work bei=
ng done by HANA.

http://www.1394ta.org/Press/2006Press/august/8.4.a.htm

The Isochronous IP over 1394 work is designed to leverage the inherent qual=
ity of service provided by 1394 with the ubiquitousness of IP and builds on=
 IP over 1394.


The existence of eth1394 in Linux provides vendors not just with support fo=
r IP networking but may also provide a route into the new technology areas =
mentioned above.

I would urge that eth1394 be ported to any updated 1394 stack. It is a usef=
ul feature of Linux and it would be a shame to see it disappear.


best wishes,

Duncan

--

Duncan Beadnell=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20
Principal R&D Engineer=20=20=20=20=20=20=20=20=20
______________________________________________________________________
Oxford Semiconductor Ltd,              Switchboard: +44 (0)1235 824900
25 Milton Park,                                Fax: +44 (0)1235 821141
Abingdon, Oxfordshire,                         Web:     www.oxsemi.com
OX14 4SH, UK.=20




