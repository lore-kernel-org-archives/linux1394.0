From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/2] firewire: core: Add kerneldoc for transaction-related
 symbols
Date: Tue, 13 Oct 2026 20:15:07 +0900
Message-ID: <20261013111509.612518-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

The core provides helper functions and structures for handling outbound
and inbound asynchronous transactions, but some of the related symbols
lack sufficient kerneldoc comments.

Add kerneldoc comments for these symbols and document them in the FireWire
driver API documentation.

Takashi Sakamoto (2):
  firewire: core: add kerneldoc for outbound transaction-related symbols
  firewire: core: add kerneldoc for inbound transaction-related symbols

 Documentation/driver-api/firewire.rst |  5 ++
 drivers/firewire/core-transaction.c   | 39 +++++++-----
 include/linux/firewire.h              | 89 +++++++++++++++++++++++++--
 3 files changed, 113 insertions(+), 20 deletions(-)


base-commit: 74706ef1a0c26432ec4d19b540117f83e4b3d206
-- 
2.53.0




