From: Olaf Hering <olh@suse.de>
Subject: ip1394: eth1: Could not allocate isochronous receive context for the broadcast channel
Message-ID: <20040716134145.GA801@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 16 06:42:21 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to connect an older G4 and a G5 directly, and use eth1394.
On the G5 I get this in dmesg, and the link does not work:

ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1232 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0001:03:0e.0 (0000 -> 0002)
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=3D[40]  MMIO=3D[80200000-80200=
7ff]  Max Packet=3D[4096]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000a95fffea65d66]
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[000a27fffee2f33e]
NET: Registered protocol family 10
Disabled Privacy Extensions on device c0310d80(lo)
IPv6 over IPv4 tunneling driver
nfs warning: mount version older than kernel
ip1394: $Rev: 1233 $ Ben Collins <bcollins@debian.org>
ip1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
ip1394: eth1: Could not allocate isochronous receive context for the broadc=
ast channel
nfs warning: mount version older than kernel
nfs warning: mount version older than kernel
nfs warning: mount version older than kernel
ip1394: eth1: Could not allocate isochronous receive context for the broadc=
ast channel
ip1394: eth1: Could not allocate isochronous receive context for the broadc=
ast channel


looks like others get it also on recent powerbooks. Is the chip not
fully supported?=20
2.6.5 runs on the G4, the G5 runs 2.6.8-rc1-bk5 32bit.

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



