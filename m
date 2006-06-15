Date: Thu, 15 Jun 2006 20:31:45 +0300
From: Moshe Kaminsky <kaminsky@math.huji.ac.il>
Subject: network problems with eth1394
Message-ID: <20060615173145.GA5927@kaminsky>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="DocE+STaALJfprDB"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--DocE+STaALJfprDB
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi,

I'm trying to connect my laptop to my desktop using eth1394. It works=20
fine for a while, and then breaks. When it breaks, I see the following=20
kind of messages in the syslog:

Jun 15 19:41:09 kaminsky ieee1394: Current remote IRM is not 1394a-2000 com=
pliant, resetting...
Jun 15 19:41:09 kaminsky ieee1394: Current remote IRM is not 1394a-2000 com=
pliant, resetting...
Jun 15 19:41:10 kaminsky ieee1394: Current remote IRM is not 1394a-2000 com=
pliant, resetting...
Jun 15 19:41:10 kaminsky ohci1394: fw-host0: AT dma reset ctx=3D1, aborting=
 transmission
Jun 15 19:41:10 kaminsky ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Jun 15 19:41:10 kaminsky ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[=
633f0200fa45407e]
Jun 15 19:41:12 kaminsky ieee1394: Error parsing configrom for node 0-00:10=
23
Jun 15 19:41:12 kaminsky ieee1394: Error parsing configrom for node 0-01:10=
23
Jun 15 19:41:12 kaminsky ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[=
00502266000018d3]
Jun 15 19:41:13 kaminsky ieee1394: Current remote IRM is not 1394a-2000 com=
pliant, resetting...
Jun 15 19:41:13 kaminsky ieee1394: Current remote IRM is not 1394a-2000 com=
pliant, resetting...
Jun 15 19:41:13 kaminsky ohci1394: fw-host0: AT dma reset ctx=3D1, aborting=
 transmission
Jun 15 19:41:13 kaminsky ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[00=
502266000018d3]

Similar messages appear on both machines. On one of the machines, I also se=
e=20
many lines saying:

Jun 15 16:48:33 kaminsky eth1394: No more tlabels left while sending to nod=
e 0-00:1023

But this happens from the moment the interface goes up.

'ifconfig eth0' looks like this:

eth0      Link encap:UNSPEC  HWaddr 00-50-22-66-00-00-18-D3-00-00-00-00-00-=
00-00-00=20=20
          inet addr:192.168.0.2  Bcast:192.168.0.255  Mask:255.255.255.0
          UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1
          RX packets:238769 errors:0 dropped:0 overruns:0 frame:0
          TX packets:331931 errors:849 dropped:849 overruns:0 carrier:0
          collisions:0 txqueuelen:1000=20
          RX bytes:37578867 (35.8 Mb)  TX bytes:298220169 (284.4 Mb)

Again, similar on both machines. This does not change before and after the=
=20
connection breaks. When I try to ping any of the machines from the other on=
e,=20
I get 'Destination Host Unreachable'.

On the desktop, lspci shows:

00:10.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Control=
ler (rev 46)

On the laptop:

08:06.1 FireWire (IEEE 1394): Texas Instruments Unknown device 803a

On the desktop eth1394 is compiled into the kernel, on the laptop as a=20
module. Both machines are running gentoo linux, on the desktop the=20
kernel version is 2.6.16-ck11, 2.6.16-gentoo-r9. I don't know what other=20
info to provide.

Thanks,
Moshe

PS: I'm not subscribed, please reply to me as well.


--=20
I love deadlines. I like the whooshing sound they make as they fly by.=20
                                        -- Douglas Adams
=20=20=20=20
    Moshe Kaminsky <kaminsky@math.huji.ac.il>
    Home: 08-9456841


--DocE+STaALJfprDB
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.3-ecc0.1.6 (GNU/Linux)

iD8DBQFEkZmBkBjmVsKMBeMRAkT0AJ9i4qXJ8cIhur6ZDRbnzNEfwKgS8ACgmX+D
7koTSZFzBEzOz9Ii5vZq2TY=
=DAO9
-----END PGP SIGNATURE-----

--DocE+STaALJfprDB--



