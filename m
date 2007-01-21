Date: Sun, 21 Jan 2007 20:41:33 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/7] firewire: amended patch series
Message-ID: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

1/7 firewire: whitespace adjustments                      (updated)
2/7 firewire: comma after last enum item or initializer   (updated)
3/7 firewire: fix failure path in ohci_enable_phys_dma    (singled out)
4/7 firewire: consistent usage of node_id                 (updated)
5/7 firewire: fw-sbp2: remove bogus "emulated" host flag  (as for sbp2)
6/7 firewire: fw-sbp2: remove unused macro                (new)
7/7 firewire: fw-ohci: remove unnecessary macro           (new)

 drivers/firewire/fw-card.c        |   45 ++++-----
 drivers/firewire/fw-device-cdev.c |    4
 drivers/firewire/fw-device-cdev.h |   18 +--
 drivers/firewire/fw-device.c      |   16 +--
 drivers/firewire/fw-device.h      |    8 -
 drivers/firewire/fw-iso.c         |    4
 drivers/firewire/fw-ohci.c        |   32 ++----
 drivers/firewire/fw-ohci.h        |   44 ++++-----
 drivers/firewire/fw-sbp2.c        |   16 +--
 drivers/firewire/fw-topology.c    |    3
 drivers/firewire/fw-topology.h    |   10 +-
 drivers/firewire/fw-transaction.c |   26 +----
 drivers/firewire/fw-transaction.h |  178 +++++++++++++++++++-------------------
 13 files changed, 187 insertions(+), 217 deletions(-)

Can't run-time test because I merely get "fw_core: Unsolicited response"
when I plug in an SBP-2 device on 2.6.20-rc3 with firewire patches up to
the build fixes from December (i.e. without the new patches here).
Hadn't time to investigate yet.
-- 
Stefan Richter
-=====-=-=== ---= =-=-=
http://arcgraph.de/sr/




