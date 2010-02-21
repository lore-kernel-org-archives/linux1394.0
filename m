Date: Sun, 21 Feb 2010 17:55:43 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/8] firewire: misc updates
Message-ID: <tkrat.70de9801677fe5e9@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Coming up as replies:  Several cleanups, one fix for a bug that went
unnoticed for an astonishingly long time, and a feature that two or so
people had asked for a while ago (a parameter for firewire-ohci similar
to firewire-sbp2.workarounds).

[PATCH 1/8] firewire: core: change type of a data buffer
[PATCH 2/8] firewire: core: combine a bit of repeated code
[PATCH 3/8] firewire: ohci: remove unused dualbuffer IR code
[PATCH 4/8] firewire: ohci: reorder struct fw_ohci for better cache efficiency
[PATCH 5/8] firewire: ohci: use an ID table for quirks detection
[PATCH 6/8] firewire: ohci: add module parameter to activate quirk fixes
[PATCH 7/8] firewire: ohci: fix IR/IT context mask mixup
[PATCH 8/8] firewire: ohci: extend initialization log message

 drivers/firewire/core-cdev.c |  342 ++++++++++++++++-------------------
 drivers/firewire/ohci.c      |  289 ++++++-----------------------
 include/linux/pci_ids.h      |    1 
 3 files changed, 223 insertions(+), 409 deletions(-)
-- 
Stefan Richter
-=====-==-=- --=- =-=-=
http://arcgraph.de/sr/




