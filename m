Message-ID: <42E0F050.1020103@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de> <20050718073217.GC26787@kalle.ardoe.net> <42DBFCE9.4060603@s5r6.in-berlin.de> <20050719113055.GD26516@kalle.ardoe.net> <42DD6665.6070909@s5r6.in-berlin.de> <20050722080933.GB20975@kalle.ardoe.net>
In-Reply-To: <20050722080933.GB20975@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 06:15:49 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

Hakan Ardo wrote:
> here is now a patch adding _speed version of hpsb_send_packet,=20
> hpdb_send_packet_and_wait and hpsb_read with an additional parameter to
> specify the sending speed (or -1 to use the speed_map). They are used in
> nodemgr_bus_read to read at S100. The speed_map is not yet updated (nor
> nodemgr_bus_read to read at full speed when possible) as I'm not sure whe=
re
> that should be done, but if that=C3's easy maybe you can fix it?
>=20
> Also, I suppose that the original hpdb_* functions could be overloded by
> #defines to prevent the extra functioncalls in code complied with such
> headderfiles.
>=20
> I'm leaving tomorrow for a 3 veek vacation, so if anyone get's this done
> before that, please let me know, otherwise I'll finnish it when I get bac=
k.

There may happen a lot in three weeks... But on the other hand, this=20
problem is so old now and nothing happened except your start, so maybe=20
you will have to complete it yourself. :-)

Have a nice vacation.

> Will this fix the "speed should be read from PHY-registers"-problem as we=
ll
> or is it possible for the PHY speed to be lower than the link-speed?

Alas it's possible. All ports of one and the same 1394b PHY may have=20
different maximum speeds, and they may be slower than the PHY-link=20
interface. Luckily, that happens mostly with S800 PHYs/links which are=20
no problem for our existing code.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D-=3D=3D-
http://arcgraph.de/sr/



