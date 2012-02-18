Date: Sat, 18 Feb 2012 21:58:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4] firewire, some more logging related patches
Message-ID: <20120218215824.5b2359bf@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Forthcoming:
  * firewire: sbp2: identify to driver core as "firewire_sbp2", not "sbp2"
  * firewire: net: identify to driver core as "firewire_net", not "net"
  * firewire: net: prefix all log messages with interface name
  * firewire: core: prefix log messages with card name

 drivers/firewire/core-card.c        |   28 ++++++++++---
 drivers/firewire/core-cdev.c        |   10 ++--
 drivers/firewire/core-device.c      |   60 +++++++++++++---------------
 drivers/firewire/core-topology.c    |   18 ++++----
 drivers/firewire/core-transaction.c |    4 -
 drivers/firewire/core.h             |    6 ++
 drivers/firewire/net.c              |   45 ++++++++++++---------
 drivers/firewire/sbp2.c             |    6 --
 include/linux/firewire.h            |    3 -
 9 files changed, 100 insertions(+), 80 deletions(-)
-- 
Stefan Richter
-=====-===-- --=- =--=-
http://arcgraph.de/sr/



