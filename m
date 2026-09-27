From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: cdev: replace spin lock with mutex
Date: Mon, 28 Sep 2026 08:07:22 +0900
Message-ID: <20260927230724.119305-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

All execution paths in the cdev layer now run in process context.

This series replaces the spin lock with mutex to avoid CPU consumption
while waiting for the lock.


Takashi Sakamoto (2):
  firewire: cdev: use atomic_t for iso_resource_auto todo member
  firewire: cdev: use mutex for client locking

 drivers/firewire/core-cdev.c | 89 ++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 44 deletions(-)


base-commit: a781263c292e7bda50812ba2347459e8ce9d778b
-- 
2.53.0




