From: "sean darcy" <seandarcy@hotmail.com>
Subject: Can't get dv1394 to work on 2.6
Mime-Version: 1.0
Message-ID: <BAY9-F22alkXh3wFDxc00001d27@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 11:11:11 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to get dv1394 to work. When I capture without it
get dropped frames every 5 -10 seconds - sometimes in
bunches.

So I rebuilt 2.6 with:

linux-2.6.3-rc2]# grep 1394 .config
# IEEE 1394 (FireWire) support (EXPERIMENTAL)
CONFIG_IEEE1394=y
# CONFIG_IEEE1394_VERBOSEDEBUG is not set
# CONFIG_IEEE1394_OUI_DB is not set
# CONFIG_IEEE1394_PCILYNX is not set
CONFIG_IEEE1394_OHCI1394=y
CONFIG_IEEE1394_VIDEO1394=y
# CONFIG_IEEE1394_SBP2 is not set
# CONFIG_IEEE1394_ETH1394 is not set
CONFIG_IEEE1394_DV1394=y
CONFIG_IEEE1394_RAWIO=y
CONFIG_IEEE1394_CMP=y
CONFIG_IEEE1394_AMDTP=y


dmesg shows:

ohci1394: $Rev: 1097 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[16]
MMIO=[dfdff000-dfdff7ff]  Max Packet=[2048]
video1394: Installed video1394 module
raw1394: /dev/raw1394 device initialized
ieee1394: Loaded AMDTP driver
ieee1394: Loaded CMP driver
................

ieee1394: Node added: ID:BUS[0-00:1023]
GUID[0800460101864d4b]
ieee1394: Host added: ID:BUS[0-01:1023]
GUID[0006bb0016051a55]
............



But, /proc/bus does NOT have ieee1394.  I made the /dev/dv1394
using the instructions on the dv1394 site.

When I run dvgrab I get:

dvgrab --autosplit --dv1394 --frames 8000 jan2004
dv1394 open: No such file or directory
dv1394 open: /dev/ieee1394/dv/host0/PAL/in
""     0.00 MB 0 frames
Capture Stopped
Segmentation fault


FWIW I'm using NTSC, and /dev/ieee1394 does not exist.  Should
it?  /dev/video1394 does exist.

thanks

sean

_________________________________________________________________
Find great local high-speed Internet access value at the MSN High-Speed 
Marketplace. http://click.atdmt.com/AVE/go/onm00200360ave/direct/01/




