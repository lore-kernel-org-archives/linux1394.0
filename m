Date: Sun, 18 Oct 2026 19:36:34 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [GIT PULL] firewire fixes for v7.3-final
Message-ID: <20261018103634.GA346762@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stable@vger.kernel.org

Hi Linus,

Please apply the following regression fix for firewire subsystem.

The following changes since commit 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907:

  Linux 7.3-rc7 (2026-10-11 20:04:55 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.3-final

for you to fetch changes up to 7f9f2d6abc40f79e802b4063859eda343043b85c:

  firewire: core: fix race condition in split transaction handling (2026-10-18 11:59:35 +0900)

----------------------------------------------------------------
firewire fixes for 7.3-final

Fix a regression introduced in v6.19. It affects cancellation of the
timer for split transaction timeout when handling a response. The issue
is unlikely to occur in practice.

----------------------------------------------------------------
Takashi Sakamoto (1):
      firewire: core: fix race condition in split transaction handling

 drivers/firewire/core-transaction.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)



