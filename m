From: Christoph Biedl <cbiedl@gmx.de>
Subject: sbp2: GL711FW stalling - a new hope?
Message-ID: <1089910683@msgid.manchmal.in-ulm.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 15 10:14:15 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

like many other people I see trouble with my external firewire box that
has a GL711FW chip (actually a fw/usb2 combo also using GL811USB).
Accessing the drive very soon stalls and after a probably timeout period
there are messages like the following in the syslog:

Jul 13 21:08:30 schachtel kernel: ieee1394: sbp2: aborting sbp2 command
Jul 13 21:08:30 schachtel kernel: Read (10) 00 00 00 a4 90 00 00 f8 00 

I had already tried the usual tricks like max_speed, serialize_io or
other sbp module parameters, but no change.

A few days ago I've spent a few hours to dig further. The first
fascinating experience was that a simple sequential access _succeeds_ if
it's done using
# badblocks -v /dev/sda
while
# dd if=/dev/sda of=/dev/null
fails again.

After that I started to enable the CONFIG_IEEE1394_SBP2_DEBUG_* options
to see the differences that these programs cause. But suddenly dd did
run at a reasonable rate of 5MB/sec (the disk in the box isn't faster).
But there were also fifty megabytes in the syslog *yuck*. Turning of
klogd would avoid this clogging while the box is still doing fine, but
that's of course not an option for a production system.

Further testing showed that it is enough to enable one of
CONFIG_IEEE1394_SBP2_DEBUG_ORBS or CONFIG_IEEE1394_SBP2_DEBUG_DMA or
CONFIG_IEEE1394_SBP2_DEBUG in order to keep things going.

Besides that annoying heisenbug: appearently the HPSB_ERR invocations
(actually printk) alter the sbp2 behaviour, I reckon it avoids some
timing problems. Is there a chance to start from here to have sbp2
working for that box, too? Simply a msleep(1) instead of printk didn't
help, the computer freezed.

At this point I'd be glad if somebody could take over or give a hint
what usefull thing to try next. As I'm neither a kernel hacker nor
acquainted with the ieee1394/sbp protocols I'd spend a lot of time to
understand the concepts before going to fix it.

	Christoph

Some system information:
Kernel 2.6.7 running Debian testing.

FireWire (from gscanbus)


Controller:

SelfID Info
-----------
Physical ID: 1
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: Yes
Power Class: +15W
Port 0: Connected to child node
Port 1: Not connected
Port 2: Not connected
Init. reset: No

CSR ROM Info
------------
GUID: 0x001106000000E419
Node Capabilities: 0x000083C0
Vendor ID: 0x00001106
Unit Spec ID: 0x0000005E
Unit SW Version: 0x00000001
Model ID: 0x00000000
Nr. Textual Leafes: 1

Vendor: Unknown
Textual Leafes: 
Linux - ohci1394

AV/C Subunits
-------------
N/A


external Box:

SelfID Info
-----------
Physical ID: 0
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: -1W
Port 0: Connected to parent node
Init. reset: Yes

CSR ROM Info
------------
GUID: 0x0001A300000000F6
Node Capabilities: 0x000083C0
Vendor ID: 0x000001A3
Unit Spec ID: 0x0000609E
Unit SW Version: 0x00010483
Model ID: 0x00008034
Nr. Textual Leafes: 1

Vendor:  GENESYS LOGIC, INC.
Textual Leafes: 
1394 to IDE

AV/C Subunits
-------------
N/A



