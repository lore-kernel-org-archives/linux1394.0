Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: 1394a link layer with 1394b PHY and speed map
Message-ID: <B774920D825C2D4880A3C1B0D6EF941803472E77@ssdmx.ssd.fsi.com>
From: "Baker, Billy" <bakerb@ssd.fsi.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  7 15:30:33 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We have a number of machines running PCI cards with a
TI TSB12LV26 link and a TI TSB41BA3 PHY. Physical packets
and broadcasts work at S100 but normal asynch transfers do=20
not (packet sniffer shows nothing but prefix only packets).

In looking at the ieee1394_core code,

        if (packet->type =3D=3D hpsb_async && packet->node_id !=3D ALL_NODE=
S)
{
                packet->speed_code =3D
                        host->speed_map[NODEID_TO_NODE(host->node_id) *
64
                                       +
NODEID_TO_NODE(packet->node_id)];
        }

it appears that S800 is assigned to the outgoing packets=20
which these cards do not like.

Has anyone else run across this issue? I can certainly make
mods to the kernel module but wanted to hear what others had
to say first.

Thanks,
Billy Baker



