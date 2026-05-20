From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/3] firewire: core: more code refactoring for cdev layer
Date: Wed, 20 May 2026 22:08:37 +0900
Message-ID: <20260520130840.629934-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

Some paths could still be refactored to remove redundant paths after
the previous cdev layer refactoring patchset[1].


[1] https://lore.kernel.org/lkml/20260501135823.241940-1-o-takashi@sakamocchi.jp/


Takashi Sakamoto (3):
  firewire: core: minor code refactoring for case-dependent parameters
    of iso resources management
  firewire: core: rename member name for channel mask of isoc resource
  firewire: core: cancel using delayed work for iso_resource_once
    management

 drivers/firewire/core-cdev.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)


base-commit: 8208d94f149a53311ac7687c051cb3a6d58063f7
-- 
2.53.0




