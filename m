From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 0/5] more firewire core fixes
Date: Mon, 24 Feb 2014 16:41:50 -0500
Message-Id: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Stefan,

Here's some more core patches I've been accumulating while doing a
fw_device state transition analysis.

This series requires the 'bm_work LOCK_COMPARE_SWAP fixes' patch series.

Regards,

Peter Hurley (5):
  firewire: core: Document for_each_fw_node() and update_tree()
  firewire: core: Abandon bm_work() with generation change
  firewire: core: Hold card->lock for entire topology change
  firewire: core: Fix spinlock flavor in fw_core_handle_bus_reset()
  firewire: core: Remove alloc/OOM message

 drivers/firewire/core-card.c     | 12 ++++---
 drivers/firewire/core-topology.c | 76 ++++++++++++++++++++++++++++++++--------
 2 files changed, 68 insertions(+), 20 deletions(-)

-- 
1.8.1.2




