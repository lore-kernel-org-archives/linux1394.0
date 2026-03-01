Date: Sun, 1 Mar 2026 12:04:05 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [GIT PULL] firewire fixes for v7.0-rc2
Message-ID: <20260301030405.GA958286@workstation.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, john.ogness@linutronix.de

Hi Linus,

Please apply a single fix for 1394 OHCI PCI driver.


The following changes since commit 6de23f81a5e08be8fbf5e8d7e9febc72a5b5f27f:

  Linux 7.0-rc1 (2026-02-22 13:18:59 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.0-rc2

for you to fetch changes up to 7b7a12aec17d5605678e9d170faf8ba3e9f9e42c:

  firewire: ohci: initialize page array to use alloc_pages_bulk() correctly (2026-03-01 11:43:28 +0900)

----------------------------------------------------------------
firewire fixes for 7.0-rc2

Fix a bug to pass uninitialized pointer for page structure to vmap(). The
bug was reported by John Ogness with PowerMac7,2 (ppc64be machine) and
could be regenerated in the other types of machines.

----------------------------------------------------------------
Takashi Sakamoto (1):
      firewire: ohci: initialize page array to use alloc_pages_bulk() correctly

 drivers/firewire/ohci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)


Regards

Takashi Sakamoto



