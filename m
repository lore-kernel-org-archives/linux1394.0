Subject: Dual Host Adapters - No Go
From: Keith Baker <syzygy@pubnix.org>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature";
	boundary="=-8Vsmuy9n6+AE347jZRe3"
Message-Id: <1080927709.6534.1.camel@mosor.internal.metacarta.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  2 09:42:08 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-8Vsmuy9n6+AE347jZRe3
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

I was the guy having problems with an OHCI controller on a DEC Alpha.  I
wanted to figure out if it was the card or the alpha/card combo.  I have
used the device (sbp2 dual disk controller) quite happily on the OHCI=20
controller of my Sound Blaster Audigy.  I moved the second (TI based=20
belkin) controller card to the same system as my Audigy, I expected to=20
just find two busses instead of one.  The second (TI OHCI) card doesn't=20
even seem to do a thing (it is in LSPCI, but not even listed as a host=20
in /proc/bus/iee1394/devices.  I just see the Sound Blaster OHCI.  I=20
searched for anything about dual host adapters not working and only=20
found references to multiple host adapters on one card which were=20
supported.  I'm going to try enabling debugging in my kernel...  but I=20
wanted to see if anyone had any ideas.
---------------------------------------------
I'm running 2.4.24 with ohci1394
---------------------------------------------
dmesg:
ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=3D[5]  MMIO=3D[febfe800-febfefff]  Max=
=20
Packet=3D[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00023c00210558df]

---------------------------------------------
output of /proc/bus/ieee1394/devices:
Node[0-00:1023]  GUID[00023c00210558df]:
   Vendor ID: `Linux OHCI-1394' [0x080028]
   Capabilities: 0x0083c0
   Bus Options:
     IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
   Host Node Status:
     Host Driver     : ohci1394
     Nodes connected : 1
     Nodes active    : 1
     SelfIDs received: 1
     Irm ID          : [0-00:1023]
     BusMgr ID       : [0-63:1023]
     In Bus Reset    : no
     Root            : yes
     Cycle Master    : yes
     IRM             : yes
     Bus Manager     : no

--------------------------------------------------
Audigy Controller:
Creative Labs SB Audigy FireWire Port

New Controller:
Texas Instruments TSB43AB23

--------------------------------------------------
lspci:
00:00.0 Host bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX Host bridge
(rev 02)
         Flags: bus master, medium devsel, latency 64
         Memory at e0000000 (32-bit, prefetchable) [size=3D256M]
         Capabilities: [a0] AGP version 1.0

00:01.0 PCI bridge: Intel Corp. 440BX/ZX/DX - 82443BX/ZX/DX AGP bridge=20
(rev 02) (prog-if 00 [Normal decode])
         Flags: bus master, 66Mhz, medium devsel, latency 64
         Bus: primary=3D00, secondary=3D01, subordinate=3D01, sec-latency=
=3D64
         I/O behind bridge: 0000d000-0000dfff
         Memory behind bridge: fca00000-feafffff
         Prefetchable memory behind bridge: cc700000-dc8fffff

00:07.0 ISA bridge: Intel Corp. 82371AB/EB/MB PIIX4 ISA (rev 02)
         Flags: bus master, medium devsel, latency 0

00:07.1 IDE interface: Intel Corp. 82371AB/EB/MB PIIX4 IDE (rev 01)=20
(prog-if 80 [Master])
         Flags: bus master, medium devsel, latency 64
         I/O ports at ffa0 [size=3D16]

00:07.2 USB Controller: Intel Corp. 82371AB/EB/MB PIIX4 USB (rev 01)=20
(prog-if 00 [UHCI])
         Flags: bus master, medium devsel, latency 64, IRQ 5
         I/O ports at ef40 [size=3D32]

00:07.3 Bridge: Intel Corp. 82371AB/EB/MB PIIX4 ACPI (rev 02)
         Flags: medium devsel, IRQ 9

00:0d.0 Multimedia audio controller: Creative Labs SB Audigy (rev 03)
         Subsystem: Creative Labs SB0090 Audigy Player
         Flags: bus master, medium devsel, latency 64, IRQ 11
         I/O ports at ef80 [size=3D32]
         Capabilities: [dc] Power Management version 2

00:0d.1 Input device controller: Creative Labs SB Audigy MIDI/Game port=20
(rev 03)        Subsystem: Creative Labs SB Audigy MIDI/Game Port
         Flags: bus master, medium devsel, latency 64
         I/O ports at eff0 [size=3D8]
         Capabilities: [dc] Power Management version 2

00:0d.2 FireWire (IEEE 1394): Creative Labs SB Audigy FireWire Port=20
(prog-if 10 [OHCI])
         Subsystem: Creative Labs SB Audigy FireWire Port
         Flags: bus master, medium devsel, latency 64, IRQ 5
         Memory at febfe800 (32-bit, non-prefetchable) [size=3D2K]
         Memory at febf8000 (32-bit, non-prefetchable) [size=3D16K]
         Capabilities: [44] Power Management version 2

00:0e.0 SCSI storage controller: Adaptec AHA-2940U2/U2W / 7890/7891
         Subsystem: Adaptec 2940U2W SCSI Controller
         Flags: bus master, medium devsel, latency 64, IRQ 10
         BIST result: 00
         I/O ports at e800 [disabled] [size=3D256]
         Memory at febff000 (64-bit, non-prefetchable) [size=3D4K]
         Expansion ROM at febc0000 [disabled] [size=3D128K]
         Capabilities: [dc] Power Management version 1

00:0f.0 Multimedia video controller: Brooktree Corporation Bt878 Video=20
Capture (rev 11)
         Subsystem: Unknown device 7063:2000
         Flags: bus master, medium devsel, latency 64, IRQ 10
         Memory at fc9fe000 (32-bit, prefetchable) [size=3D4K]
         Capabilities: [44] Vital Product Data
         Capabilities: [4c] Power Management version 2

00:0f.1 Multimedia controller: Brooktree Corporation Bt878 Audio Capture
(rev 11)
         Subsystem: Unknown device 7063:2000
         Flags: bus master, medium devsel, latency 64, IRQ 10
         Memory at fc9ff000 (32-bit, prefetchable) [size=3D4K]
         Capabilities: [44] Vital Product Data
         Capabilities: [4c] Power Management version 2

00:10.0 Ethernet controller: 3Com Corporation 3c905B 100BaseTX [Cyclone]
(rev 24)
         Subsystem: 3Com Corporation 3C905B Fast Etherlink XL 10/100
         Flags: bus master, medium devsel, latency 64, IRQ 11
         I/O ports at ec00 [size=3D128]
         Memory at febfe780 (32-bit, non-prefetchable) [size=3D128]
         Expansion ROM at feba0000 [disabled] [size=3D128K]
         Capabilities: [dc] Power Management version 1

00:12.0 SCSI storage controller: Adaptec AHA-2940U/UW / AHA-39xx /=20
AIC-7895 (rev 03)
         Subsystem: Adaptec AHA-2940U/2940UW Dual
         Flags: bus master, medium devsel, latency 64, IRQ 11
         I/O ports at e000 [disabled] [size=3D256]
         Memory at febfc000 (32-bit, non-prefetchable) [size=3D4K]
         Expansion ROM at febe0000 [disabled] [size=3D64K]

00:12.1 SCSI storage controller: Adaptec AHA-2940U/UW / AHA-39xx /=20
AIC-7895 (rev 03)
         Subsystem: Adaptec AHA-2940U/2940UW Dual
         Flags: bus master, medium devsel, latency 64, IRQ 5
         I/O ports at e400 [disabled] [size=3D256]
         Memory at febfd000 (32-bit, non-prefetchable) [size=3D4K]

00:14.0 FireWire (IEEE 1394): Texas Instruments TSB43AB23=20
IEEE-1394a-2000 Controller (PHY/Link) (prog-if 10 [OHCI])
         Flags: bus master, medium devsel, latency 64, IRQ 5
         Memory at fabf7800 (32-bit, non-prefetchable) [size=3D2K]
         Memory at fabf0000 (32-bit, non-prefetchable) [size=3D16K]
         Capabilities: [44] Power Management version 2

01:00.0 VGA compatible controller: nVidia Corporation NV25 [GeForce4 Ti=20
4600] (rev a3) (prog-if 00 [VGA])
         Subsystem: CardExpert Technology: Unknown device 03ea
         Flags: bus master, 66Mhz, medium devsel, latency 248, IRQ 11
         Memory at fd000000 (32-bit, non-prefetchable) [size=3D16M]
         Memory at d0000000 (32-bit, prefetchable) [size=3D128M]
         Memory at dc880000 (32-bit, prefetchable) [size=3D512K]
         Expansion ROM at feae0000 [disabled] [size=3D128K]
         Capabilities: [60] Power Management version 2
         Capabilities: [44] AGP version 2.0



--=-8Vsmuy9n6+AE347jZRe3
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAbaXakJnVlQGQVwsRApXFAJ9H4I+ZTVNeWqx1EbMEnHv0WpWkGgCfUuV1
gl3QJki6PjLzeC8l/0laOM4=
=lMn/
-----END PGP SIGNATURE-----

--=-8Vsmuy9n6+AE347jZRe3--




