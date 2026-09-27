From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core/ohci: misc fixes for transaction
 cancellation
Date: Sun, 27 Sep 2026 13:44:05 +0900
Message-ID: <20260927044407.65497-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

This series includes the misc fixes for the transaction cancellation.

Takashi Sakamoto (2):
  firewire: ohci: remove unnecessary branch for timestamping when
    cancelling transaction request packets
  firewire: ohci: run work immediately when re-enabled in packet
    cancellation

 drivers/firewire/core-transaction.c | 17 ++++++-----------
 drivers/firewire/ohci.c             |  2 +-
 2 files changed, 7 insertions(+), 12 deletions(-)


base-commit: cc43480ac04cf909387d8b722f7491905ef7a7c3
-- 
2.53.0




