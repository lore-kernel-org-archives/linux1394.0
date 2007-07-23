From: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>
Subject: Re: [BUG] firewire: mass-storage i/o-problems
Date: Mon, 23 Jul 2007 18:53:32 +0200
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<200707231007.50565.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A49172.2060200@s5r6.in-berlin.de>
In-Reply-To: <46A49172.2060200@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2494879.BqugX01avg";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200707231853.36859.andreas.messer@stud-mail.uni-wuerzburg.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Manuel Lauss <mano@roarinelk.homelinux.net>

--nextPart2494879.BqugX01avg
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Am Montag 23 Juli 2007 13:30 schrieben Sie:
> Andreas Messer wrote:
>
> ...
>
> > The first System, where harddisc don't work at all with the new stack:
> > Nvidia NForce2 Ultra Chipset; 1GB RAM; XP-M 2600; FW-Controller is
> > PCI addon card; lspci says Via
>
> OK, if it's an add-on card, then you surely got the right information
> from lspci.  I tested 3 different VIA controllers, they all worked for me.

Hmm now also the old fw driver don't likes the harddisc anymore:

ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=3D[19]  MMIO=3D[ee001000-ee001=
7ff]=20=20
Max Packet=3D[2048]  IR/IT contexts=3D[4/8]
ieee1394: The root node is not cycle master capable; selecting a new root n=
ode=20
and resetting...
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e0000002e]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[000a480000000edf]
scsi2 : SBP-2 IEEE-1394
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: hpsb_node_write failed.

ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
ieee1394: sbp2: aborting sbp2 command
scsi 2:0:0:0: CDB: Inquiry: 12 00 00 00 28 00
ieee1394: sbp2: aborting sbp2 command
scsi 2:0:0:0: CDB: Test Unit Ready: 00 00 00 00 00 00
ieee1394: sbp2: hpsb_node_write failed.

ieee1394: sbp2: reset requested
ieee1394: sbp2: generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
scsi 2:0:0:0: CDB: Test Unit Ready: 00 00 00 00 00 00
scsi 2:0:0:0: scsi: Device offlined - not ready after error recovery
scsi scan: 40 byte inquiry failed.  Consider BLIST_INQUIRY_36 for this devi=
ce
scsi 2:0:0:0: rejecting I/O to offline device
ieee1394: sbp2: scsi_add_device failed
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0050770e0000002e]
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0050770e0000002e]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi3 : SBP-2 IEEE-1394
ieee1394: sbp2: Error logging into SBP-2 device - timed out
sbp2: probe of 0050770e0000002e-0 failed with error -16
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0050770e0000002e]
ieee1394: got invalid ack 0 from node 65472 (tcode 4)
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[000a480000000edf]
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[000a480000000edf]
ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0050770e0000002e]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi4 : SBP-2 IEEE-1394
ieee1394: sbp2: Error logging into SBP-2 device - timed out
sbp2: probe of 0050770e0000002e-0 failed with error -16
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0050770e0000002e]

I'm going to buy a second one of that external hdd for my aunt tomorrow. So=
=20
i'll be able to do some further tests this week. (the first one is at my=20
girlfriends home, 100km away from here.

Here is lspci for the controller:

01:09.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Control=
ler=20
(rev 46) (prog-if 10 [OHCI])
        Subsystem: Albatron Corp. Unknown device 3044
        Flags: bus master, medium devsel, latency 32, IRQ 19
        Memory at ee001000 (32-bit, non-prefetchable) [size=3D2K]
        I/O ports at d400 [size=3D128]
        Capabilities: [50] Power Management version 2

--=20
gnuPG keyid: 8C2BAF51
fingerprint: 28EE 8438 E688 D992 3661 C753 90B3 BAAA 8C2B AF51

--nextPart2494879.BqugX01avg
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBGpN0QkLO6qowrr1ERArHEAJ9k++E2UPnH9k2lRCYt7NOtLIaDPwCfQMZ/
Tem6VuQBijNqYIGah21dunc=
=3fnb
-----END PGP SIGNATURE-----

--nextPart2494879.BqugX01avg--



