Date: Sun, 14 Dec 2008 21:44:37 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4] firewire: trivia
Message-ID: <tkrat.aa7114dbd92c6a7d@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Following:
1/4 firewire: core: remove obsolete assertions
2/4 firewire: standardize a variable name
3/4 firewire: remove line breaks before function names
4/4 firewire: core: remove unused definitions

 drivers/firewire/fw-card.c        |   68 ++++---------
 drivers/firewire/fw-cdev.c        |  132 +++++++++++---------------
 drivers/firewire/fw-device.c      |   40 +++----
 drivers/firewire/fw-device.h      |    3
 drivers/firewire/fw-iso.c         |   40 +++----
 drivers/firewire/fw-ohci.c        |  151 +++++++++++++-----------------
 drivers/firewire/fw-sbp2.c        |   57 ++++-------
 drivers/firewire/fw-topology.c    |   28 ++---
 drivers/firewire/fw-topology.h    |   13 --
 drivers/firewire/fw-transaction.c |  117 ++++++++---------------
 drivers/firewire/fw-transaction.h |  121 +++++++-----------------
 11 files changed, 310 insertions(+), 460 deletions(-)
-- 
Stefan Richter
-=====-==--- ==-- -===-
http://arcgraph.de/sr/




