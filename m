From: "sean darcy" <seandarcy@hotmail.com>
Subject: does anyone have 1394 working on 2.6.9-rcX?
Mime-Version: 1.0
Message-ID: <BAY9-F41wPiyAphwFut00006f08@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 28 20:01:36 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm stumped. Some combination of 2.6.9, sysfs and udev has caused me to lose 
the ability to use the 1394 connection to my camcorder. I  have the camera 
connected and on.  I borrowed a camera, same result ( both of these cameras 
connected before without any problems ).

dmesg | grep 1394
ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[185]  MMIO=[dfdff000-dfdff7ff] 
  Max Packet=[2048]
ieee1394: raw1394: /dev/raw1394 device initialized


lsmod
Module                  Size  Used by
dv1394                 19980  0
raw1394                31724  0
ohci1394               33668  1 dv1394
ieee1394              109428  3 dv1394,raw1394,ohci1394

./1394commander
1394commander 0.1.1
.................
No adapter specified!
successfully got handle
current generation number (driver): 1
1 card(s) found
  nodes on bus:  0, card name: ohci1394
using adapter 0
found: 0 nodes on bus, local ID is 0, IRM is 63
current generation number (adapter): 0

gscanbus
Error while reading from IEEE1394: : Resource temporarily unavailable
something is wrong here
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
............


ls /dev/raw1394 /dev/dv1394
/dev/dv1394  /dev/raw1394

which are set up in rc.local:
mknod  -m 666 /dev/raw1394  c 171  0
mknod -m 666 /dev/dv1394 c 171 32

ls /sys/bus/ieee1394/devices/fw-host0/
detach_state  is_busmgr     is_irm        node_count    power/
in_bus_reset  is_cycmst     is_root       nodes_active  selfid_count

all of which are 0, except for in_bus_reset which is 1.

dvgrab
Error: no camera exists


libraw1394-0.10.1-3


The only clue that I can see is gscanbus. First it tells me what I now know:
something is wrong here

then :

Could not read topologyMap

What's this? Where should the info on the camera be kept? In /sys? Should in 
be in /proc? Does it depend on devfs?

Any help really appreciated.

sean





