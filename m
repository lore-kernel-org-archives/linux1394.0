Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: configuring firewire card as network cards
Message-ID: <58947BF70C126F4A816CAFF58EF069D42AB674@XY01EX22.xy01.xyratex.com>
From: "Nd Ngoka" <Nd_Ngoka@xyratex.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 07:53:03 2006
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I have two systems which each have a firewire card, running mandrake
10.0 (kernel 2.6.10).
Each of the firewire cards has three ports.
I want to be able to configure the cards as network cards.
To my knowledge, I need to load the following drivers:


Modprobe eth1394
Modprobe ohci1394

On loading both modules, a new Ethernet number is assigned to my
firewire card.
The entry for the new configured firewire port looks like this:

"Eth2 Link encap:UNSPEC HWaddr
00-01-08-00-00-00-7c-79-00-00-00-00-00-00-00-00
BROADCAST MULTICAST MTU:1500 Metric:1
RX packets:0 errors:0 dropped:0 overuns=3D0 frame:0
TX packets:0 errors:0 dropped:0 overuns=3D0 carrier:0
Collisions:0 txqueuelen:1000
RX byte:0 (0.0b) TX byte:0 (0.0 b)
"

Unfortunately, that is as far as I can get. If I then try to activate
the newly assigned eth2 port using ifup, or ifconfig.
For example executing  "ifconfig eth2 10.0.139.1 netmask 255.255.255.0
up" , I get the following response :

"SIOCSIFFLAGS: Resource temporarily unavaliable
SIOCSIFFLAGS: Resource temporarily unavailable"

Your help will be greatly appreciated.

Regards=20
__________________________________

Nd Ngoka=20
Software Engineer
Storage Systems Engineering
Xyratex,=20
Langstone Road, Havant, Hampshire
PO9 1SA, United Kingdom
Tel: x6510




