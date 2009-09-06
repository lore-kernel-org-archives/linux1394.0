Date: Sun, 6 Sep 2009 18:46:17 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/6] firewire: minor fixes and cleanups
Message-ID: <tkrat.85bb80d9295444c1@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: PaX Team <pageexec@freemail.hu>, linux-kernel@vger.kernel.org

Following as replies to this message:

[1/6 update] firewire: core: reduce stack usage in bus reset tasklet
[2/6] firewire: ohci: fix Self ID Count register mask (safeguard against buffer overflow)
[3/6] firewire: core: header file cleanup
[4/6] firewire: core: fix race with parallel PCI device probe
[5/6] firewire: reduce some memsets
[6/6] firewire: sbp2: fix status reception

 drivers/firewire/core-card.c     |   32 +++++++++++++++----------------
 drivers/firewire/core-topology.c |    2 -
 drivers/firewire/core.h          |   16 ++++++++++++++-
 drivers/firewire/ohci.c          |   21 +++++++++++++-------
 drivers/firewire/sbp2.c          |   13 ++++++------
 include/linux/firewire.h         |   28 ---------------------------
 6 files changed, 53 insertions(+), 59 deletions(-)
-- 
Stefan Richter
-=====-==--= =--= --==-
http://arcgraph.de/sr/




