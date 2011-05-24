Date: Wed, 25 May 2011 00:33:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Pinnacle FireWire
Message-ID: <20110525003352.062fd7b8@stein>
In-Reply-To: <4DDBF8B4.8010807@broadpark.no>
References: <4DDBF8B4.8010807@broadpark.no>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: =?UTF-8?B?QmrDuHJu?= Forbord <bforbord@broadpark.no>
Cc: linux1394-devel@lists.sf.net

On May 24 Bj=C3=B8rn Forbord wrote:
> Does not work in ubuntustudio 11.04.
>=20
>     Code:
>=20
>     bf@ubustudio:~$ lspci -nn |grep IEEE
>     05:00.1 FireWire (IEEE 1394) [0c00]: Pinnacle Systems Inc. Device
>     [11bd:0015]
>=20
>     dmesg
>     .....
>     [ 1207.065657] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     [ 1207.065673] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     [ 1207.065690] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     [ 1207.065708] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     [ 1207.065725] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     [ 1207.065742] firewire_ohci: Register access failure - please notify=
 linux1394-devel@lists.sf.net
>     .....
>=20
> When I power off, this seems to be a loop, and I have to do a hard power=
=20
> off.

Did you use any FireWire devices successfully on this controller with
older Linux versions?

> Is there any way to deactivate firewire in ubuntu 11.04?

You need to blacklist the firewire-ohci kernel module and need to make
sure that firewire-ohci is not present in the initrd.  Have a look at
https://ieee1394.wiki.kernel.org/index.php/Juju_Migration#How_to_suppress_a=
uto-loading
for some hints.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D-=3D =3D=3D--=3D
http://arcgraph.de/sr/

