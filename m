From: Eric Deveaud <edeveaud@pasteur.fr>
Subject: sbp2 hangs report on powerPC
Message-ID: <Pine.LNX.4.44.0211280936100.4634-100000@bulgroz.sis.pasteur.fr>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 28 01:06:04 2002
Content-Type: TEXT/PLAIN; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

	Hi,

I'm experiencing a spb2 hang on my apple powerbook running kernel
2.4.20-rc3-ben0

modprobe of ohci1394 is OK it just complains about
	ohci1394: $Rev: 578 $ Ben Collins <bcollins@debian.org>
	ohci1394_0: Unexpected PCI resource length of 1000!

but I was told this is not important.

the problem comes when i try to modprobe sbp2.
here are the outpout

yoko:~ > sudo mdprobe sbp2
ohci1394_0: Inserting packet for node 65473, tlabel=3D5, tcode=3D0x1,
speed=3D2
ohci1394_0: Waking transmit DMA ctx=3D0
ohci1394_0: IntEvent: 00000001
ohci1394_0: Got reqTxComplete interrupt status=3D0x00008012
ohci1394_0: Packet sent to node 1 tcode=3D0x1 tLabel=3D0x05 ack=3D0x12 spd=
=3D0
dataLengt
h=3D8 ctx=3D0
ohci1394_0: IntEvent: 00000030
ohci1394_0: Got RQPkt interrupt status=3D0x00008451
ohci1394_0: Got RSPkt interrupt status=3D0x00008451
ohci1394_0: Single packet rcv'd
ohci1394_0: Packet received from node 1 ack=3D0x11 spd=3D2 tcode=3D0x2
length=3D16 ctx=3D0
 tlabel=3D26
ohci1394_0: Single packet rcv'd
ohci1394_0: Packet received from node 1 ack=3D0x11 spd=3D2 tcode=3D0x1
length=3D28 ctx=3D0
 tlabel=3D26
ieee1394: sbp2: Logged into SBP-2 device
ohci1394_0: Inserting packet for node 65473, tlabel=3D6, tcode=3D0x0,
speed=3D2
ohci1394_0: Waking transmit DMA ctx=3D0


and at this stage it stay stuck.
and lsmod report
sbp2                   17936 (initializing)
ohci1394               19536   0 (unused)
ieee1394               35560   0 [sbp2 ohci1394]


I'have put online ( >400 lines: to long to be sent to the list) the full
debug logs when I peform the folowing
1) modprobe ohci WITHOUT the disk plugged
2) plug the disk
3) modprobe sbp2
this can be seen on
<URL:http://www-alt.pasteur.fr/~edeveaud/misc/sbp2-pb.txt>

If I can give more details or do some other test, tell me.

	thank's

	Eric






--=20
 Les gens s=E9rieux et raisonnables n'utilisent pas de kill-file.
 -+- GM in <http://www.le-gnu.net> : Soyons ridicule jusqu'au bout -+-




