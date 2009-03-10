Date: Tue, 10 Mar 2009 21:06:12 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/5] firewire: some simplifications in firewire-core + a fix
Message-ID: <tkrat.be62682e320707a0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Next up:

 firewire: core: drop unused call parameters of close_transaction
 firewire: core: increase bus manager grace period
 firewire: core: simplify broadcast channel allocation
 firewire: core: optimize propagation of BROADCAST_CHANNEL

 drivers/firewire/fw-card.c        |  214 +++++-------------------------
 drivers/firewire/fw-device.c      |   45 +++++-
 drivers/firewire/fw-device.h      |    5
 drivers/firewire/fw-topology.c    |    1
 drivers/firewire/fw-transaction.c |   17 +-
 drivers/firewire/fw-transaction.h |    6
 6 files changed, 96 insertions(+), 192 deletions(-)
-- 
Stefan Richter
-=====-==--= --== -=-=-
http://arcgraph.de/sr/




