From: Jonathan Monk <jm@sat.dundee.ac.uk>
Reply-To: jm@sat.dundee.ac.uk
Subject: Firewire Ethernet
MIME-Version: 1.0
Message-Id: <200306181658.04441.jm@sat.dundee.ac.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 08:59:05 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi everyone,

I though that I would just let everyone in on my latest testing of ethernet of 
Firewire.

Have kernel 2.4.21-rc7 with ieee1394 rev962 (I think) tarball from viewCVS.

Kernels installed but we get the following message in dmesg

ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[17]  MMIO=[fc900000-fc9007ff]  Max 
Packet=[2048]
ohci1394_1: Unexpected PCI resource length of 1000!
ohci1394_1: OHCI-1394 1.0 (PCI): IRQ=[19]  MMIO=[fc901000-fc9017ff]  Max 
Packet=[2048]
eth1394: eth2: IEEE-1394 IPv4 over 1394 Ethernet (ohci1394)
eth1394: eth3: IEEE-1394 IPv4 over 1394 Ethernet (ohci1394)

Able to configure interfaces e.g.

eth2      Link encap:UNSPEC  HWaddr 
00-60-1D-00-00-00-CD-7B-00-00-00-00-00-00-00-00
          inet addr:192.168.11.2  Bcast:192.168.11.255  Mask:255.255.255.0
          UP BROADCAST RUNNING  MTU:2032  Metric:1
          RX packets:2026651 errors:0 dropped:0 overruns:0 frame:0
          TX packets:2033109 errors:12605 dropped:12605 overruns:0 carrier:0
          collisions:0 txqueuelen:100
          RX bytes:2647659496 (2525.0 Mb)  TX bytes:2673451559 (2549.6 Mb)

With NetPipe I am getting a transfer of 130-135 Mbps 

 65533 bytes     12 times -->    133.39 Mbps in    3748.12 usec
 65536 bytes     13 times -->    133.50 Mbps in    3745.42 usec
 65539 bytes     13 times -->    133.51 Mbps in    3745.31 usec

Using ethernet between the same boxes gives

 65533 bytes      7 times -->     87.08 Mbps in    5741.71 usec
 65536 bytes      8 times -->     87.07 Mbps in    5742.32 usec

so while the firewire isnt as good as it could be it is more than ethernet so 
we are winning at this point.

In messages I get repeats of:
kernel: ohci1394_0: Transmit DMA FIFO ctx=0 is full... waiting

When I switch to using NFS over firewire things dont work out so well:
using tiobench to measure io performance gives the following

NFS-ext3 Ethernet Sequential Reads	11.17 MBps
NFS-ext3 Firewire Sequential Reads	7.48 MBps

messages is now full of 
kernel: eth1394: No more tlabels left while sending to node 01:1023
kernel: ohci1394_0: Transmit DMA FIFO ctx=0 is full... waiting

The boxes are Dual Xeons running on an Intel 7500 board with Lucent FW323 
cards. The rest of the OS is Mandrake 9.1 but the kernel is vanilla apart 
from the 21-rc7 patch and the ieee1394 drop in.

If anyone has any ideas on how to improve the firewire performance then it 
would be appreciated.

Cheers,

Jonathan

-- 
Jonathan Monk, Dundee Satellite Receiving Station
University of Dundee, Dundee, DD1 4HN
tel: 44 (0)1382 344409 fax: 44 (0)1382 345415
e-mail jm@sat.dundee.ac.uk http://www.sat.dundee.ac.uk





