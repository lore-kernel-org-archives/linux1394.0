Subject: sbp2: Error logging into SBP-2 device - login timed-out
From: Martin Grotzke <martin.grotzke@javakaffee.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-HHd96mfqvGa/ldGVF+d2"
Message-Id: <1094435931.8402.55.camel@mia-wallace>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep  5 18:59:04 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-HHd96mfqvGa/ldGVF+d2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

hello,

i'm running fedora-core-2 on a thinkpad r51 with
an external harddisk connected via firewire. the kernel
is the default fedora kernel standard 2.6.8-1.521.

when i try to load the sbp2 module, no connection can
be established (login timed-out).

some infos are following (i activated verbose output for 1394)

----
power harddrive on (sbp2 was not loaded before) produces
output in messages:

> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00020010
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: irq_handler: Bus =
reset requested
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Cancel request re=
ceived
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Got RQPkt interru=
pt status=3D0x00008409
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Single packet rcv=
'd
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Single packet rcv=
'd
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00010000
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: SelfID interrupt =
received (phyid 1, root)
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: SelfID packet 0x8=
07f8792 received
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: SelfID packet 0x8=
17f88d0 received
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: SelfID for this n=
ode is 0x817f88d0
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: SelfID complete
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: PhyReqFilter=3Dff=
ffffffffffffff
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Cycle master enab=
led
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Inserting packet =
for node 0-00:1023, tlabel=3D10, tcode=3D0x4, speed=3D2
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Starting transmit=
 DMA ctx=3D0
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000001
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Got reqTxComplete=
 interrupt status=3D0x00008052
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Packet sent to no=
de 0 tcode=3D0x4 tLabel=3D0x0A ack=3D0x12 spd=3D2 data=3D0x00000000 ctx=3D0
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000020
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Got RSPkt interru=
pt status=3D0x00008451
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Single packet rcv=
'd
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Packet received f=
rom node 0 ack=3D0x11 spd=3D2 tcode=3D0x6 length=3D20 ctx=3D0 tlabel=3D40
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Inserting packet =
for node 0-00:1023, tlabel=3D11, tcode=3D0x4, speed=3D2
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Waking transmit D=
MA ctx=3D0
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000001
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Got reqTxComplete=
 interrupt status=3D0x00008052
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: Packet sent to no=
de 0 tcode=3D0x4 tLabel=3D0x0B ack=3D0x12 spd=3D2 data=3D0x00000000 ctx=3D0
> Sep  6 03:17:55 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000020

... and a lot more (572 lines), you find the whole output at
http://www.javakaffee.de/01_msgs_power-on_spb2-unloaded-before.txt


----
`modprobe sbp2` gives in messages:

> Sep  6 03:22:55 mia-wallace kernel: sbp2: $Rev: 1219 $ Ben Collins <bcoll=
ins@debian.org>
> Sep  6 03:22:55 mia-wallace kernel: scsi3 : SCSI emulation for IEEE-1394 =
SBP-2 Devices
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Inserting packet =
for node 0-00:1023, tlabel=3D4, tcode=3D0x1, speed=3D2
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Waking transmit D=
MA ctx=3D0
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000001
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Got reqTxComplete=
 interrupt status=3D0x00008052
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Packet sent to no=
de 0 tcode=3D0x1 tLabel=3D0x04 ack=3D0x12 spd=3D2 dataLength=3D8 ctx=3D0
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: IntEvent: 00000020
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Got RSPkt interru=
pt status=3D0x00009451
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Single packet rcv=
'd
> Sep  6 03:22:56 mia-wallace kernel: ohci1394: fw-host0: Packet received f=
rom node 0 ack=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D14
> Sep  6 03:23:16 mia-wallace kernel: ieee1394: sbp2: Error logging into SB=
P-2 device - login timed-out
> Sep  6 03:23:16 mia-wallace kernel: sbp2: probe of 0030e000e0007e33-1 fai=
led with error -16


output of dmesg has one line more before the login-time-out is reached:

> ohci1394: fw-host0: Packet received from node 0 ack=3D0x11 spd=3D2 tcode=
=3D0x2 length=3D16 ctx=3D0 tlabel=3D14
> ieee1394: received packet: ffc11120 ffc07000 00000000
> ieee1394: sbp2: Error logging into SBP-2 device - login timed-out


---

output of lscpi -v:

> 02:00.2 FireWire (IEEE 1394): Texas Instruments: Unknown device 802a (rev=
 01) (prog-if 10 [OHCI])
>         Subsystem: IBM: Unknown device 0553
>         Flags: bus master, medium devsel, latency 64, IRQ 11
>         Memory at c0215000 (32-bit, non-prefetchable)
>         Memory at c0210000 (32-bit, non-prefetchable) [size=3D16K]
>         Capabilities: [44] Power Management version 2


---

formerly, i used the external drive with another laptop running fc1 with
a 2.4.22-1.2188.nptl kernel;
there the rescanscsibus shows the harddrive as "MAXTOR 4 Model: K060H3",
and connecting the harddrive was possible.


can you help me with this problem?
please let me know if you need more information.


thanx in advance,
martin



--=-HHd96mfqvGa/ldGVF+d2
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBBO8Rb7FvOl7Te+pYRAuwaAJ9hhKUF90ozMkBn9GN4CE6mr47bDACePKNY
eNGaxZ+bks2kUb+DmTwHO8k=
=d7SF
-----END PGP SIGNATURE-----

--=-HHd96mfqvGa/ldGVF+d2--




