Subject: CSR1212 integration status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1057885787.6045.9135.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 10 18:11:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

A first stab at integrating the IEEE 1394 code with csr1212 has been
committed to the config-rom-2.4 branch only.  The eth1394 driver even
adds and removes the appropriate unit directory when the module is
loaded and unloaded.  I expect that there'll be comments on some of
these changes.  These changes, however, should allow WinXP machines to
see Linux machines using IPv4 over 1394 without the userspace
work-around.  Brave souls are welcome to try it.

WARNING:  The current config-rom-2.4 branch has known issues with
multiple host adapters, particularly when mixing PCILynx and OHCI on one
machine.  This is due to the fact that the Config ROM entries for each
type of adapter is different and causes different sized ConfigROM
images.  If the Config ROM image stays under ~1000 bytes, then there
shouldn't really be a problem (currently it is not a problem since only
kernel drivers can modify the Config ROM and they do not come close to
the 1000 byte limit).  The problem is that the bus address space is
shared by all host adapters and the Config ROM generation code may need
different amounts/regions of the Units Space once userspace code can
modify the Config ROM.  Ben Collins is currently working on a change
that will make the bus address space that the code deals with from being
unified across all hosts to being independent for each host.

Prior to this change, the hardware drivers, ohci1394 and pcilynx,
generated the initial, complete Config ROM image (pcilynx used a hard
coded array).  The csr module provided a function call to completely
overwrite that Config ROM image with a new image.

The new way involves a greater portion of the 1394 core code.  Functions
in host.c create and destroy the main csr1212 csr structure on a per
host basis.  Functions in highlevel.c regenerate the Config ROM image if
either a host was added, or a highlevel driver modified the csr1212
keyval tree an indicates that it has done so. The highlevel.c code will
also schedule a bus reset.  The hardware level drivers now only add
keyvals to the csr keyval tree rather than making a complete initial
tree.

When a new Config ROM image is generated, a bus reset is scheduled to
happen 1 second later.  This is to reduce the number of bus resets when
additional drivers get installed and update the csr keyval tree.  The
generation field in the bus options gets updated as well.  Per IEEE
1394a-2000, the code will delay a bus reset for up to 60 seconds if it
is about to issue a bus reset due to a changed Config ROM and the
generation number has already been used in the last minute.

The hardware level drivers will now clear the contender bit in the
physical layer and clear its bus options of capabilities and reset the
bus when they are unloaded so that another node may take over the duties
of root, cycle master, IRM, etc.

The ohci1394 code has been tested more than the pcilynx code but I have
managed to find an old pcilynx card and try it out a little bit.

Any comments on changes I made to the core 1394 code are welcomed as it
is just a first stab.

Enjoy,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




