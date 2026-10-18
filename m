From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/3] firewire: core: simplify pending transaction cancellation
 on card removal
Date: Sun, 18 Oct 2026 15:30:53 +0900
Message-ID: <20261018063056.329226-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

This series simplifies the handling of pending transactions by using
workqueue when a card is removed. It also improves the checking of
preconditions for scheduling error callbacks by moving the warning check
to the scheduling helper and using compiler-based context analysis to
verify lock state.


Takashi Sakamoto (3):
  firewire: core: use workqueue to cancel all pending transactions on
    card removal
  firewire: core: check precondition when scheduling error callbacks
  firewire: core: use context analysis to check lock state when
    scheduling error callbacks

 drivers/firewire/core-card.c        |  4 +-
 drivers/firewire/core-transaction.c | 76 ++++++++++++++---------------
 2 files changed, 40 insertions(+), 40 deletions(-)


base-commit: 7b00b66bdb92a0028ecb7fe343d4517dc1e95017
-- 
2.53.0




