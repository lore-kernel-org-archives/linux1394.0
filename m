Date: Sun, 27 May 2012 17:14:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3 RFC] firewire: regAccessFail handling, O2Micro controllers
Message-ID: <20120527171402.4085250a@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ayan George <ayan.george@canonical.com>, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

Dear all,

I rebased my former regAccessFail handler patch onto current linux1394.git
master, removed retry loops from it, and added optimizations for OHCI 1.0
controllers as well as several dual-1.0/1.1 controllers:

Stefan Richter (3):
      firewire: ohci: handle register access failure in SClk domain
      firewire: ohci: skip regAccessFail checks on OHCI 1.0 controllers
      firewire: ohci: skip regAccessFail checks on Agere and VIA controllers

 drivers/firewire/core-card.c        |   13 +-
 drivers/firewire/core-cdev.c        |    4 +-
 drivers/firewire/core-iso.c         |    4 +-
 drivers/firewire/core-transaction.c |   26 +-
 drivers/firewire/core.h             |    6 +-
 drivers/firewire/net.c              |    4 +-
 drivers/firewire/ohci.c             |  474 +++++++++++++++++++++++++----------
 drivers/firewire/ohci.h             |   47 ++--
 include/linux/firewire.h            |    2 +-
 9 files changed, 393 insertions(+), 187 deletions(-)

I am sending the resulting patches in replies but have also pushed them
into a temporary branch called "regaccessfail" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git regaccessfail

As this branch is based on linux1394.git master, it contains Linux v3.4,
the FireWire updates from my post v3.4 pull request to Linus, and Clemens'
recent three patches.  I.e. one way to test-build it would be to pull the
regaccessfail branch into a kernel git repo which contains something close
to v3.4.

Ayan and Jennifer:  Could you give this a try on the Dell machines which
used to show the regAccessFail event and inability to detect devices if
they were not plugged in before boot?

All:  Provided that patch 1/3 is any good, do you think the optimizations
by patches 2/3 and 3/3 are worth the added code?
-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/



