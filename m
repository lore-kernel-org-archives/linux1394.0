Date: Mon, 27 Jan 2014 15:01:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire updates post v3.13
Message-ID: <20140127150125.4c9bb5f5@stein>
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

  - make remote debugging over 1394 a runtime option instead of a
    buildtime option

  - extend remote debug access past the 4 GB barrier on respectively
    capable hardware

  - documentation update

The cross-tree changes in lib/ and in Documentation/ do not conflict with
anything else in linux-next AFAIK.


Lubomir Rintel (2):
      Documentation/: update FireWire debugging documentation
      firewire: ohci: Turn remote DMA support into a module parameter

Stefan Richter (1):
      firewire: Enable remote DMA above 4 GB

 Documentation/debugging-via-ohci1394.txt   | 41 +++++++++++++++++++----------------------
 Documentation/power/basic-pm-debugging.txt |  2 +-
 drivers/firewire/core-transaction.c        |  6 +++---
 drivers/firewire/core.h                    |  3 +++
 drivers/firewire/ohci.c                    | 27 ++++++++++++++++-----------
 lib/Kconfig.debug                          | 11 -----------
 6 files changed, 42 insertions(+), 48 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-====- ---= ==-==
http://arcgraph.de/sr/



