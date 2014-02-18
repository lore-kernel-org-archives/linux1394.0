From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 0/3] bm_work LOCK_COMPARE_SWAP fixes
Date: Tue, 18 Feb 2014 08:19:43 -0500
Message-Id: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Stefan,

This series fixes a problem with BUS_MANAGER_ID transaction failures
in bm_work causing needless bus resets.

The situation arises most often when my TI TSB43AB22(A) is already
the root + IRM and I attach a new node. After the first bus reset,
if the TI remains root, then its bm_work calculates the new gap
count and initiates a new bus reset. Meanwhile, the new node's
bm_work starts and tries to perform a BUS_MANAGER_ID LOCK_COMPARE_SWAP
to the TI, which fails, prompting yet another bus reset. Sometimes
this cycle can go on for 5 or more bus reset + bm_work failures.

This series fixes this problem by deferring bm_work if the CAS
transaction fails. Only 3 unsuccessful deferrals are allowed before
bm_work will force a new bus reset.

This series also fixes a problem where a deferred bm_work prevents
an immediate bm_work from running.

Regards,

Peter Hurley (3):
  firewire: core: Refactor BUS_MANAGER_ID txn result handling
  firewire: core: Fix BUS_MANAGER_ID txn failure
  firewire: core: Start delayed bm_work immediately if rescheduled

 drivers/firewire/core-card.c     | 82 ++++++++++++++++++++++++----------------
 drivers/firewire/core-topology.c |  1 +
 include/linux/firewire.h         |  1 +
 3 files changed, 52 insertions(+), 32 deletions(-)

-- 
1.8.1.2




