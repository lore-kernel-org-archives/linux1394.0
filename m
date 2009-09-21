Date: Mon, 21 Sep 2009 20:23:36 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire updates post 2.6.31
Message-ID: <tkrat.96c67be01421d723@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus, please pull from the for-linus branch at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus

to receive a few minor IEEE 1394/ FireWire subsystem fixes.

Michael Buesch (1):
      ieee1394: raw1394: Do not leak memory on failed trylock.

Stefan Richter (7):
      firewire: ohci: fix Self ID Count register mask (safeguard against buffer overflow)
      firewire: core: header file cleanup
      firewire: core: fix race with parallel PCI device probe
      firewire: core: fix topology map response handler
      firewire: sbp2: fix status reception
      firewire: sbp2: remove a workaround for Momobay FX-3A
      ieee1394: sbp2: remove a workaround for Momobay FX-3A

 drivers/firewire/core-card.c        |   13 +++++--------
 drivers/firewire/core-transaction.c |    2 +-
 drivers/firewire/core.h             |   14 ++++++++++++++
 drivers/firewire/ohci.c             |    4 ++--
 drivers/firewire/sbp2.c             |   16 ++++++++--------
 drivers/ieee1394/raw1394.c          |    4 +++-
 drivers/ieee1394/sbp2.c             |    3 +--
 include/linux/firewire.h            |   14 --------------
 8 files changed, 34 insertions(+), 36 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-==--= =--= =-=-=
http://arcgraph.de/sr/




