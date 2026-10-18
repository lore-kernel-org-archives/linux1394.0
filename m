From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH v2 0/2] firewire: core: invoke packet callback from workqueue
 when removing card instance
Date: Sun, 18 Oct 2026 22:29:53 +0900
Message-ID: <20261018132955.391090-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

This series is take 2 of the previous series[1].

This series updates the dummy driver used during card removal.

The first patch switches to a designated initializer for the dummy
driver, which contains mutable variables.

The second patch ensures that packet callbacks are invoked from a
workqueue in process context during card removal, maintaining a
consistent execution context for callbacks.

[1] https://lore.kernel.org/lkml/20261016135948.85343-1-o-takashi@sakamocchi.jp/

Takashi Sakamoto (2):
  firewire: core: use designated initializer for dummy driver on card
    removal
  firewire: core: invoke packet callback from workqueue when removing
    card instance

 drivers/firewire/core-card.c | 88 +++++++++++++++++++++++++-----------
 1 file changed, 61 insertions(+), 27 deletions(-)


base-commit: ae20f20e962cffe9a3baf189b12eb176f4058c63
-- 
2.53.0




