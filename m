Date: Sun, 1 Dec 2019 19:53:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) update post v5.4
Message-ID: <20191201195308.363d0b83@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Linus,

please pull from the tag "firewire-update" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-update

to receive the following FireWire (IEEE 1394) subsystem updates:

  - another y2038 fix

  - janitorial: code movement

Arnd Bergmann (1):
      firewire: ohci: stop using get_seconds() for BUS_TIME

Stefan Richter (1):
      firewire: core: code cleanup after vm_map_pages_zero introduction

 drivers/firewire/core-cdev.c | 3 ++-
 drivers/firewire/core-iso.c  | 7 -------
 drivers/firewire/core.h      | 2 --
 drivers/firewire/ohci.c      | 2 +-
 4 files changed, 3 insertions(+), 11 deletions(-)

Tanks,
-- 
Stefan Richter
-======---== ==-- ----=
http://arcgraph.de/sr/



