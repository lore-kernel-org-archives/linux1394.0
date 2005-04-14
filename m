Message-ID: <1608f4d70504141516f9ab067@mail.gmail.com>
From: Boris Maryshev <borkee@gmail.com>
Reply-To: Boris Maryshev <borkee@gmail.com>
Subject: eth1394
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 15:17:26 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!

I'm trying to set up ethernet-over-firewire connection between two computer=
s.

I have successfully configured interfaces on both machines (eth2,
192.168.222.1, Linux 2.4.27 vs. eth1, 192.168.222.2,  Linux 2.6.11;
MTU is 170 for both) and I'm trying to ping one another.

When pinging machine 192.168.222.1 I get:
>From 192.168.222.2 icmp_seq=3D2 Destination Host Unreachable
and then tcpdump output:
01:13:52.309327 arp who-has 192.168.222.1 (0:11:6:0:0:0:4e:f) tell
192.168.222.2 hardware #24
01:13:52.309548 truncated-arp
        0x0000:  0018 0800 1004 0002 0011 0600 0000 4e0f  ..............N.
        0x0010:  0a02 ffff f020 0000 c0a8 de01 c0a8 de02  ................

When pinging machine 192.168.222.2 I get:
>From 192.168.222.1 icmp_seq=3D1 Destination Host Unreachable
and no tcpdump output.

Any ideas on what am I dealing with?

Boris



