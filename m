From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core: misc fixes
Date: Mon, 19 Oct 2026 21:25:53 +0900
Message-ID: <20261019122555.328060-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

This series fixes a few bugs introduced by recent changes.

Takashi Sakamoto (2):
  firewire: core: adjust context_unsafe() usage for lockdep checks
  firewire: core: replace drain_workqueue() with flush_workqueue()

 drivers/firewire/core-card.c        | 4 ++--
 drivers/firewire/core-transaction.c | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)


base-commit: 9a513d9f68461294a6a615986becf619b9549f37
-- 
2.53.0




