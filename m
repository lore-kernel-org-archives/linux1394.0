Date: Tue, 20 Dec 2011 21:30:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3] firewire: some simple kernel log changes
Message-ID: <20111220213017.75ff380c@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, Carl Karsten <carl@personnelware.com>

I wanted to hold off with posting the following few patches because I still
want to add some firewire-core and firewire-net logging related updates as
well.  But since Carl may be interested in patch 2/3 right now, here they are.

1/3 firewire: do not expose globally unique IDs in the kernel log
2/3 firewire: ohci: use dev_printk API
3/3 firewire: sbp2: use dev_printk API

 drivers/firewire/core-device.c |    8 -
 drivers/firewire/net.c         |    8 -
 drivers/firewire/ohci.c        |  185 +++++++++++++++++++++++------------------
 drivers/firewire/sbp2.c        |   93 +++++++++++---------
 4 files changed, 165 insertions(+), 129 deletions(-)
-- 
Stefan Richter
-=====-==-== ==-- =-=--
http://arcgraph.de/sr/



