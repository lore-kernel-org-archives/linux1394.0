From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core: use XArray to maintain firewire device
 nodes
Date: Mon, 12 Aug 2024 10:42:49 +0900
Message-ID: <20240812014251.165492-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

In core function, the instances of fw_device corresponding to firewire device
node in system are maintained by IDR. As of kernel v6.0, IDR has been
superseded by XArray and deprecated.

This series of changes is to obsolete the usage of IDR with XArray.

Takashi Sakamoto (2):
  firewire: core: replace IDR with XArray to maintain fw_device
  firewire: core: use lock in Xarray instead of local R/W semaphore

 drivers/firewire/core-device.c      | 30 ++++++++++++-----------------
 drivers/firewire/core-transaction.c |  3 +--
 drivers/firewire/core.h             |  3 ++-
 3 files changed, 15 insertions(+), 21 deletions(-)

-- 
2.43.0




