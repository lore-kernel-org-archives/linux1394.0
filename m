From: Olaf Hering <olh@suse.de>
Subject: 2.6 login time outs if the drive is powerd off
Message-ID: <20040316211802.GC28596@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 16 13:19:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I power off my firewire disk via 'sg_start' when it is not in use, its
just too loud.
Recent 2.6 kernels can not login anymore after a reboot, I have to
unload all drivers and modprobe ohci1394 again to let the login succeed.
The disk is off during boot, but it powers on after the manual modprobe.

Anyone else seeing this? I cant say when it started, but I think it
worked ok in January at least.

this is an ibook2 600mhz.

0000:00:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea AGP
0000:00:10.0 VGA compatible controller: ATI Technologies Inc Rage Mobility =
M3 AGP 2x (rev 02)
0001:01:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea PCI
0001:01:17.0 Class ff00: Apple Computer Inc. KeyLargo/Pangea Mac I/O
0001:01:18.0 USB Controller: Apple Computer Inc. KeyLargo/Pangea USB
0001:01:19.0 USB Controller: Apple Computer Inc. KeyLargo/Pangea USB
0002:02:0b.0 Host bridge: Apple Computer Inc. UniNorth/Pangea Internal PCI
0002:02:0e.0 FireWire (IEEE 1394): Apple Computer Inc. UniNorth/Pangea Fire=
Wire
0002:02:0f.0 Ethernet controller: Apple Computer Inc. UniNorth/Pangea GMAC =
(Sun GEM)


ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1181 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=3D[40]  MMIO=3D[f5000000-f5000=
7ff]  Max Packet=3D[2048]
sungem.c:v0.98 8/24/03 David S. Miller (davem@redhat.com)
eth0: Sun GEM (PCI) 10/100/1000BaseT Ethernet 00:03:93:85:74:cc=20
PHY ID: 4061e4, addr: 0
eth0: Found BCM5221 PHY
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000038f29]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[000393fffe8574cc]
SCSI subsystem initialized
sbp2: $Rev: 1183 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ip1394: $Rev: 1188 $ Ben Collins <bcollins@debian.org>
ip1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
eth0: Link is up at 10 Mbps, half-duplex.
eth0: Pause is disabled
CSLIP: code copyright 1989 Regents of the University of California
PPP generic driver version 2.4.2
NET: Registered protocol family 17
NET: Registered protocol family 24
ip_conntrack version 2.1 (5120 buckets, 40960 max) - 296 bytes per conntrack
ip_tables: (C) 2000-2002 Netfilter core team
process `named' is using obsolete setsockopt SO_BSDCOMPAT
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
sbp2: probe of 0001d20000038f29-0 failed with error -16
ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0001d20000038f29]
ieee1394: Node removed: ID:BUS[0-01:1023]  GUID[000393fffe8574cc]
ieee1394: Initialized config rom entry `ip1394'
ohci1394: $Rev: 1181 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=3D[40]  MMIO=3D[f5000000-f5000=
7ff]  Max Packet=3D[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001d20000038f29]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[000393fffe8574cc]
ip1394: $Rev: 1188 $ Ben Collins <bcollins@debian.org>
ip1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
sbp2: $Rev: 1183 $ Ben Collins <bcollins@debian.org>
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
ieee1394: sbp2: aborting sbp2 command
Inquiry 00 00 00 24 00=20
  Vendor: IC35L060  Model: AVER07-0          Rev:=20=20=20=20=20
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 120103200 512-byte hdwr sectors (61493 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: [mac] sda1 sda2 sda3 sda4 sda5
Attached scsi disk sda at scsi1, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi1, channel 0, id 0, lun 0,  type 0


--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



