Subject: eth1394
From: Christian Schweineberg <chs@am3.com>
Message-Id: <1050053752.3133.12.camel@rost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 11 02:36:07 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello to all,

I've got some problem with the eth1394 modul under SuSE8.1 kernel
version 2.4.19.
I've downloaded the last 1394 sources, did kernel and modul compiling
and everything works fine.Problem is, I can't get any IP connection over
the 1394 bus. Modul starting seems to go fine.

Here is a part of the dmesg output after starting 1394 drivers:


[...]

ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=3D[10]  MMIO=3D[f6000000-f60007ff]  Max
Packet=3D[2048]
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
occurred): 0000FFC0
ether1394: $Rev$ Ben Collins <bcollins@debian.org>
ether1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (ohci1394)
raw1394: /dev/raw1394 device initialized
ieee1394: Host added: Node[00:1023]  GUID[340050c5000025bc]  [Linux
OHCI-1394]
ieee1394: Device added: Node[01:1023]  GUID[005042d10110082e]  [Linux
OHCI-1394]
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
occurred): 0800FFC0
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
occurred): 0800FFC0

[...]

This output is similar to this one on my other node.

Further I've installed my ifcfg-eth1 file looking like this:

DEVICE=3D'eth1'
BOOTPROTO=3D'static'
IPADDR=3D'192.160.0.1'
NETMASK=3D'255.255.255.0'
NETWORK=3D'192.160.0.0'
BROADCAST=3D'192.160.0.255'
ONBOOT=3D'no'
MTU=3D'2030'

after ifup-eth1 my ifconfig table looks like this:


eth0      Protokoll:Ethernet  Hardware Adresse 00:04:76:98:5D:B6
          inet Adresse:192.168.0.11  Bcast:192.168.0.255=20
Maske:255.255.255.0
          inet6 Adresse: fe80::204:76ff:fe98:5db6/10
G=FCltigkeitsbereich:Verbindung
          UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1
          RX packets:34088 errors:0 dropped:0 overruns:0 frame:0
          TX packets:14171 errors:0 dropped:0 overruns:0 carrier:0
          Kollisionen:0 Sendewarteschlangenl=E4nge:100
          RX bytes:6981084 (6.6 Mb)  TX bytes:1803343 (1.7 Mb)
          Interrupt:5 Basisadresse:0xa800

eth1      Protokoll:Ethernet  Hardware Adresse FF:C0:00:00:00:00
          inet Adresse:192.160.0.1  Bcast:192.160.0.255=20
Maske:255.255.255.0
          UP BROADCAST RUNNING  MTU:2030  Metric:1
          RX packets:0 errors:0 dropped:0 overruns:0 frame:0
          TX packets:0 errors:0 dropped:0 overruns:0 carrier:0
          Kollisionen:0 Sendewarteschlangenl=E4nge:100
          RX bytes:0 (0.0 b)  TX bytes:0 (0.0 b)

lo        Protokoll:Lokale Schleife
          inet Adresse:127.0.0.1  Maske:255.0.0.0
          inet6 Adresse: ::1/128 G=FCltigkeitsbereich:Maschine
          UP LOOPBACK RUNNING  MTU:16436  Metric:1
          RX packets:1129 errors:0 dropped:0 overruns:0 frame:0
          TX packets:1129 errors:0 dropped:0 overruns:0 carrier:0
          Kollisionen:0 Sendewarteschlangenl=E4nge:0
          RX bytes:66272 (64.7 Kb)  TX bytes:66272 (64.7 Kb)


I don't know, but it seems to me allright. But thats the point where I
can't get on. No ping, no other connection.

Hope there is someone who helps me.

With best regards
  Christian





