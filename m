Subject: External Harddrive with oxfw900 does not work with 2.6
From: Fabian Sturm <f@rtfs.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-0h/ejO4UpS+Lr53G95EQ"
Message-Id: <1095723465.9299.30.camel@krypton.home.rtfs.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 20 16:34:04 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-0h/ejO4UpS+Lr53G95EQ
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi!

This mail was first directed to the ieee1394 user mailing list. But
after some investigation and help from Steve Kinneberg this list seems
to be more appropriate.

I have a problem with an external hard drive + case. And I first thought
the error has something to do with an error parsing the config rom. But
it seems that was a wrong guess. The error is just because at the time
the config rom is read the device is not yet ready. And after two tries
the config rom parsing succeeds.

I hope some developer can use this information or give me some advice
what to do next.

Thanks a lot, Fabian

> I have an externel firewire harddrive wich worked fine
> under kernel 2.4 (any version) but does not work with
> kernel 2.6
> (version 6 and 7 tested).
>=20
> When I plug the drive in I get:
>=20
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node added: ID:BUS[0-00:1023]=20
> GUID[0030e000e0009745]
> scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Error logging into SBP-2 device - login
> timed-out
> sbp2: probe of 0030e000e0009745-1 failed with error -16
>=20
> and no device nodes are present to mount the individual
> partitions :(
>=20
> The firewire case seems to be (gscanbus):
> GUID: 0x0030E000E0009745
> Node Capabilities: 0x000083C0
> Vendor ID: 0x000030E0
> Unit Spec ID: 0x0000609E
> Unit SW Version: 0x00010483
> Model ID: 0x00000000
> Nr. Textual Leafes: 2
> Vendor: OXFORD SEMICONDUCTOR LTD.
> Textual Leafes:=20
> Oxford Semiconductor Ltd.=20
> OXFW900=20
>=20
> and the firewire controller on the motherboard is a
> built in:
>=20
> 0000:00:0d.0 FireWire (IEEE 1394): nVidia Corporation
> nForce2 FireWire (IEEE 1394) Controller (rev a3)
>=20
> I tried the newest kernels from kernel.org and also
> replaced
> the drivers/ieee1394 directory with the latest snapshot
> from the ieee1394 website.
>=20
> Looking forward for any help, thanks a lot!
>=20
> Fabian
>=20
> Here the answer to the questions on the website:
>=20
> # kernel version
> 2.6.6 (7 tested but also no result, has also sound problems
> therefore not my default)
>=20
> # ieee 1394 version
> ieee1394_2.6_trunk.tar.gz from Sep 21
>=20
> # libraw version
> libraw1394-0.9.0
>=20
> # which driver: TI PCILynx or OHCI
> ohci1394
>=20
> # relevant messages from dmesg
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> ieee1394: Node added: ID:BUS[0-00:1023]=20
> GUID[0030e000e0009745]
> scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
> ieee1394: sbp2: Error logging into SBP-2 device - login
> timed-out
> sbp2: probe of 0030e000e0009745-1 failed with error -16
>=20
> # output of /proc/bus/ieee1394/devices (if available)
> not available
>=20
> # adapter card model and/or OHCI chipset
> unknown, the one which ships with the A7N8X
> motherboard
>=20
> # output of lspci
> 0000:00:00.0 Host bridge: nVidia Corporation nForce2
> AGP (different version?) (rev a2)
> 0000:00:00.1 RAM memory: nVidia Corporation nForce2
> Memory Controller 1 (rev a2)0000:00:00.2 RAM memory:
> nVidia Corporation nForce2 Memory Controller 4 (rev
> a2)0000:00:00.3 RAM memory: nVidia Corporation nForce2
> Memory Controller 3 (rev a2)0000:00:00.4 RAM memory:
> nVidia Corporation nForce2 Memory Controller 2 (rev
> a2)0000:00:00.5 RAM memory: nVidia Corporation nForce2
> Memory Controller 5 (rev a2)0000:00:01.0 ISA bridge:
> nVidia Corporation nForce2 ISA Bridge (rev a3)
> 0000:00:01.1 SMBus: nVidia Corporation nForce2 SMBus
> (MCP) (rev a2)
> 0000:00:02.0 USB Controller: nVidia Corporation nForce2
> USB Controller (rev a3)
> 0000:00:02.1 USB Controller: nVidia Corporation nForce2
> USB Controller (rev a3)
> 0000:00:02.2 USB Controller: nVidia Corporation nForce2
> USB Controller (rev a3)
> 0000:00:04.0 Ethernet controller: nVidia Corporation
> nForce2 Ethernet Controller (rev a1)
> 0000:00:05.0 Multimedia audio controller: nVidia
> Corporation nForce MultiMedia audio [Via VT82C686B]
> (rev a2)
> 0000:00:06.0 Multimedia audio controller: nVidia
> Corporation nForce2 AC97 Audio Controler (MCP) (rev a1)
> 0000:00:08.0 PCI bridge: nVidia Corporation nForce2
> External PCI Bridge (rev a3)0000:00:09.0 IDE interface:
> nVidia Corporation nForce2 IDE (rev a2)
> 0000:00:0c.0 PCI bridge: nVidia Corporation nForce2 PCI
> Bridge (rev a3)
> 0000:00:0d.0 FireWire (IEEE 1394): nVidia Corporation
> nForce2 FireWire (IEEE 1394) Controller (rev a3)
> 0000:00:1e.0 PCI bridge: nVidia Corporation nForce2 AGP
> (rev a2)
> 0000:01:09.0 SCSI storage controller: Adaptec
> AHA-2940U/UW/D / AIC-7881U (rev 01)
> 0000:02:01.0 Ethernet controller: 3Com Corporation
> 3C920B-EMB Integrated Fast Ethernet Controller
> [Tornado] (rev 40)
> 0000:03:00.0 VGA compatible controller: nVidia
> Corporation NV11 [GeForce2 MX/MX 400] (rev a1)
>=20

--=-0h/ejO4UpS+Lr53G95EQ
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBBT2nJ6/GsByRTM14RAoBkAJ0ezwa3QPNAB2pajnmIxomO9MpzwgCeI6Du
jpSrCjmh/6RYLugtuaeftc4=
=Jvwz
-----END PGP SIGNATURE-----

--=-0h/ejO4UpS+Lr53G95EQ--




