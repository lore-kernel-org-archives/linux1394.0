Date: Tue, 3 Jun 2014 23:08:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire updates post v3.15
Message-ID: <20140603230800.03d32ca4@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-updates" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates

to receive the following IEEE 1394 (FireWire) subsystem changes:
One optimization for some VIA controllers, one fix, one kconfig brushup.

Daeseok Youn (1):
      firewire: net: fix NULL derefencing in fwnet_probe()

Jean Delvare (1):
      firewire: Use COMPILE_TEST for build testing

Stefan Richter (1):
      firewire: ohci: enable MSI for VIA VT6315 rev 1, drop cycle timer quirk

 drivers/firewire/Kconfig | 2 +-
 drivers/firewire/net.c   | 4 ++--
 drivers/firewire/ohci.c  | 7 +++++++
 3 files changed, 10 insertions(+), 3 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-====- -==- ---==
http://arcgraph.de/sr/



