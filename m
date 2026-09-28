From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/3] firewire: core/cdev: use kzalloc_flex() to allocate
 structure with flexible array
Date: Mon, 28 Sep 2026 21:57:14 +0900
Message-ID: <20260928125718.50974-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

Some structures are defined with a trailing flexible array member to store
data. kmalloc_flex() and its variants are useful for allocating these
structures.

This series replaces kmalloc() with kzalloc_flex() where appropriate.

Takashi Sakamoto (3):
  firewire: core: use kzalloc_flex() to allocate structure with quadlet
    array
  firewire: cdev: use kzalloc_flex() to allocate structure with quadlet
    array
  firewire: cdev: use kzalloc_flex() to allocate structure with byte
    array

 drivers/firewire/core-cdev.c        | 11 ++++++-----
 drivers/firewire/core-transaction.c |  4 ++--
 2 files changed, 8 insertions(+), 7 deletions(-)


base-commit: a781263c292e7bda50812ba2347459e8ce9d778b
-- 
2.53.0




