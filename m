From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core: remove unnecessary work cancellation
Date: Sun, 18 Oct 2026 00:33:37 +0900
Message-ID: <20261017153339.267337-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

The error callback work is scheduled only after the transaction instance
has been removed from the pending list, making it pointless to cancel
the work by iterating over the list.

This series removes the unnecessary cancellation and uses the existing
helper function to schedule error callbacks.


Takashi Sakamoto (2):
  firewire: core: don't disable error work for transaction
  firewire: core: reuse helper function for scheduling error callbacks

 drivers/firewire/core-transaction.c | 30 +++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)


base-commit: 82d59eb7f5431771cfc6fb074b74f466cd4e3353
-- 
2.53.0




