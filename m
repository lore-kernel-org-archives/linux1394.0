From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/7] ieee1394, ohci1394, sbp2: properties of address ranges
Message-ID: <tkrat.54c24e630f030212@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 14:13:01 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Steve Kinneberg <kberg@pobox.com>

Hi all,

the following patches extend ieee1394's lowlevel API by adding
two members to struct hpsb_host:  The upper bounds of the "low
address space" and of the "middle address space" (OHCI terms).

The "low address space" is nothing else than the range where
physical DMA is performed by the host adapter (if it is capable
and allowed to do so). The "middle address space" is where OHCI
adapters perform "posted write", i.e. incoming write requests
are immediately completed with ack_complete before the interrupt
fires and the drivers get to see the data.  See OHCI 1.1 section
1.5 for details.

I suppose PCILynx and GP2Lynx do not implement anything like
physical DMA and posted writes.  Therefore their respective
drivers (pcilynx and Steve Kinneberg's gp2lynx driver) do not
need to be adapted to the API change.

Benefits of this patchset:

 - The hardwired, OHCI specific lower bound for the default
   address range in hpsb_allocate_and_register_addrspace() is
   replaced by a variable supplied by each host.

 - Protocol drivers which register ARM handlers do not have to
   observe hardwired, OHCI specific boundaries anymore.

 - Sbp2's status FIFO is moved back into "posted write" area.
   In order to make this work on all host adapters, I lowered
   ohci1394's programmed physUpperBound to leave a gap for the
   "middle address space".

 - Most importantly, sbp2 is now able to figure out by itself
   whether physical DMA is enabled or not.  If not, sbp2
   automatically registers its own ARM handlers for data
   movement.  Recompilation with a mysterious config option is
   no longer required.

So, while at first this small API extension may sound like an
overly OHCI dependent one, it actually enables us to get rid
of the few OHCI specific constants that were sprinkled over
the middle and upper 1394 subsystem layers.

Diffstat of the whole bunch:

 drivers/ieee1394/highlevel.c          |    4 +-
 drivers/ieee1394/hosts.h              |    2 +
 drivers/ieee1394/ohci1394.c           |   13 ++++++-
 drivers/ieee1394/ohci1394.h           |    8 ++++
 drivers/ieee1394/sbp2.c               |   58 ++++++++++++++++------------------
 drivers/ieee1394/sbp2.h               |    2 -
 drivers/ieee1394/Kconfig              |    4 --
 arch/powerpc/configs/g5_defconfig     |    1
 arch/powerpc/configs/pmac32_defconfig |    1
 arch/powerpc/configs/ppc64_defconfig  |    1
 arch/ppc/configs/prep_defconfig       |    1
 11 files changed, 52 insertions(+), 43 deletions(-)

Don't worry, the arch/defconfig stuff is purely cosmetic.

As usual, these patches apply on top of Linus' last -rc plus
all previously posted 1394 patches (i.e. those in -mm as well
as the few others that have not been merged yet).  But even
though I am posting diffs against 2.6.17-rc1, I actually
wrote and tested them on 2.6.16.x.

(Steve, I assume I don't need to keep your Cc when posting the
actual patches.)
-- 
Stefan Richter
-=====-=-==- -=-- -====
http://arcgraph.de/sr/




