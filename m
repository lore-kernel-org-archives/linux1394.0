Message-ID: <4404BFE2.8070301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: IEEE 1394b support for Linux?
References: <B24387D33D980A478A2BE113479D3D4644D3C4@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D3C4@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 28 13:28:03 2006
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Cc: linux1394-devel@lists.sourceforge.net

H=E4nel Matthias wrote:
>>Linux 2.4 and 2.6 support 1394b at S800B. There is no support for=20
>>S100B...S400B yet.
>=20
> I did some testing with multiple IEEE1394b cards with S400 asynchronous
> transfer. I couldn't find any issue regarding this. Unfortuantely, I
> couldn't test S400B transfers. IMHO there is not that much different
> for S400B but the internal PHY interface. The actual bus representation
> should be the same.=20

The ieee1394 core uses the local speed_map CSRs, i.e. the selfID=20
packets, to determine the speed at which to transmit asynchronously. If=20
you connect an 1394-1995 PHY or 1394a PHY to a local 1394b PHY,=20
everything is OK because the maximum speed of the remote PHY is just the=20
one stated in its selfID.

If you connect an 1394b PHY to a local 1394b PHY, both feature a code of=20
3 in their selfID packet. This means "1394b compliant PHY with unknown=20
PHY speed, check PHY port registers for actual negotiated port speed".=20
However the current driver simply assumes S800 whenever code 3 is=20
encountered. If these two PHYs are connected via something else than an=20
S800 cable, no transmission from the local node to the remote node will=20
get through because the ieee1394 core chooses a too high speed.

As somebody posted recently at linux1394-user, you can verify this=20
easily with 1394b-S800 equipment if at least one of the two nodes=20
provides a 6-pin port. Connect both nodes via a 6-pin to 9-pin cable.=20
This will actually enforce S400A (1394a compliant signaling mode and=20
arbitration) on this cable hop. However since both nodes still feature=20
code 3 in their selfID, the ieee1394 core is unable to contact the=20
remote node.

I came up with a simple patch which fixes this and also a similar issue=20
with 1394a links which are slower than their PHY:=20
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/ieee1394-support-fo=
r-slow-links-or-slow-1394b-phys.2005-08-13.patch

However this patch is still incomplete. Its access to the speed map=20
lacks lock protection. Moreover it is desired to correct all speed map=20
entries --- not only those for connections between local node and each=20
remote node but also those between each pair of remote nodes. This would=20
  indeed require to read PHY port registers, instead of or in addition=20
to the stupid probing routine which I came up with.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D- =3D=3D=3D--
http://arcgraph.de/sr/



