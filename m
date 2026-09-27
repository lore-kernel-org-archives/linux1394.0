From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/4] firewire: cdev: code refactoring
Date: Sun, 27 Sep 2026 12:43:39 +0900
Message-ID: <20260927034343.28076-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

The cdev implementation includes some useless locking, goto, and waking
up. This series arranges the implementation to remove them.

Takashi Sakamoto (4):
  firewire: cdev: remove unnecessary client locking for fw_device
    members
  firewire: cdev: wake up client from queue_event() only when any event
    is available
  firewire: cdev: use xchg() to exchange pointer value
  firewire: cdev: refactor event copying to remove goto statement

 drivers/firewire/core-cdev.c | 61 +++++++++++++++---------------------
 1 file changed, 26 insertions(+), 35 deletions(-)


base-commit: cc43480ac04cf909387d8b722f7491905ef7a7c3
-- 
2.53.0




