Message-ID: <440B1C35.6040209@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Setting BusID
References: <BasiliX-1.1.0-1141572396440b032c23087@charon.bcc.bilkent.edu.tr>
In-Reply-To: <BasiliX-1.1.0-1141572396440b032c23087@charon.bcc.bilkent.edu.tr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:48:03 2006
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: polat@ee.bilkent.edu.tr
Cc: linux1394-devel@lists.sourceforge.net

polat@ee.bilkent.edu.tr wrote:
> I'm trying to create a 1394 network with different buses. To do this I
> want to use FireWire cards as bridges. And FireWire cards are going to
> be connected to each other over a 1394 hub.
>=20
> As far as I know I can enable the bridging option by setting the
> register at offset 0x408 in the CSR.

Are you trying to implement an IEEE 1394.1 bridge? If yes, I can't help=20
you since I don't have access to the spec.

> You said that current kernel supports only 0x3FF as Bus ID.

I said the current kernel supports only 0x3FF as bus ID in the source ID=20
of requests. By that I meant the source_ID field of outgoing read/=20
write/ lock request packets; however the same is true for outgoing read/=20
write/ lock response packets.

> Is that  mean every linux machine assumes it self as the master of the
> whole bus?
>=20
> I=92m asking it because in a network as I explained above, there should
> be a bus master per bus.

If you mean "Bus Master" as described by IEEE 1394/ IEEE 1394 A: No,=20
Linux never assumes Bus Master role. It does assume Isochronous Resource=20
Manager role if appropriate. When being IRM, it assumes that no Bus=20
Manager exists (this is a bug of the current implementation) and=20
performs a few bus management functions which an IRM may perform in=20
absence of a BM. However these IRM/BM functions are unrelated to bus=20
bridging.

Or do you mean something else by "bus master"?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D=3D --=3D-=3D
http://arcgraph.de/sr/



