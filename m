From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core: use macro for magic numbers related to
 bus manager work
Date: Sat, 13 Sep 2025 19:57:35 +0900
Message-ID: <20250913105737.778038-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

Some magic numbers are used for bus manager work. This patchset adds
some macros to replace the magic numbers.

* 0x3f: BUS_MANAGER_ID_NOT_REGISTERED
* 0: GAP_COUNT_MISMATCHED

Takashi Sakamoto (2):
  firewire: core: use macro expression for gap count mismatch
  firewire: core: use macro expression for not-registered state of
    BUS_MANAGER_ID

 drivers/firewire/core-card.c     | 14 +++++++++-----
 drivers/firewire/core-topology.c |  2 +-
 drivers/firewire/core.h          |  6 ++++++
 3 files changed, 16 insertions(+), 6 deletions(-)


base-commit: 136d8a6f73fee0686d163dca91fdffb35e25f092
-- 
2.48.1




