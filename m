From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/7 take_2] ieee1394, ohci1394, sbp2: properties of address
 ranges
In-Reply-To: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
Message-ID: <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 05:31:05 2006
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

Here is the set of patches from April 15 again, now rediff'ed to be
applied after patch ''ohci1394, sbp2: fix "scsi_add_device failed" with
PL-3507 based devices'' (in order to get that fix quicker into mainline).

Reasoning:  This patchset removes ohci1394 specific constants in
highlevel.c and in sbp2.c as well as sbp2's phys DMA compile option.

 drivers/ieee1394/highlevel.c          |    4 ++
 drivers/ieee1394/hosts.h              |    2 +
 drivers/ieee1394/ohci1394.c           |   13 +++++++-
 drivers/ieee1394/ohci1394.h           |   10 ++++++
 drivers/ieee1394/sbp2.c               |   51 ++++++++++++++--------------------
 drivers/ieee1394/sbp2.h               |    2 -
 drivers/ieee1394/Kconfig              |    4 --
 arch/powerpc/configs/g5_defconfig     |    1
 arch/powerpc/configs/pmac32_defconfig |    1
 arch/powerpc/configs/ppc64_defconfig  |    1
 arch/ppc/configs/prep_defconfig       |    1
 11 files changed, 48 insertions(+), 42 deletions(-)

-- 
Stefan Richter
-=====-=-==- -=-- =-===
http://arcgraph.de/sr/




