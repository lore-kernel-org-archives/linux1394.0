From: Clemens Ladisch <clemens@ladisch.de>
Subject: [PATCH 00/16] various FireWire patches
Date: Thu, 10 Jun 2010 10:08:29 +0200
Message-Id: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

The following patches since f9c70f9129f2d88645c3a26711302a7f6ba9afd0
("firewire: core: trivial fix for warning strings") are also available
in the git repository at:

  git://git.alsa-project.org/alsa-kprivate.git firewire-patches

Clemens Ladisch (16):
      firewire: ohci: speed up PHY register accesses
      firewire: core: retry on local errors in bus manager election
      firewire: core: add CSR STATE_CLEAR/STATE_SET support
      firewire: add read_csr_reg driver callback
      firewire: add CSR NODE_IDS support
      firewire: core: add CSR RESET_START support
      firewire: core: add CSR SPLIT_TIMEOUT support
      firewire: add CSR CYCLE_TIME write support
      firewire: add CSR BUS_TIME support
      firewire: add CSR BUSY_TIMEOUT support
      firewire: add CSR PRIORITY_BUDGET support
      firewire: core: add CSR MAINT_UTILITY support
      firewire: add CSR cmstr support
      firewire: core: add CSR abdicate support
      firewire: allocate broadcast channel in hardware
      firewire: core: always enable cycle master packets


 drivers/firewire/core-card.c        |   61 +++++-
 drivers/firewire/core-cdev.c        |    2
 drivers/firewire/core-topology.c    |    5
 drivers/firewire/core-transaction.c |  220 +++++++++++++++++++++---
 drivers/firewire/core.h             |   11 +
 drivers/firewire/ohci.c             |  329 +++++++++++++++++++++++++++---------
 drivers/firewire/ohci.h             |    2
 include/linux/firewire.h            |   15 +
 8 files changed, 518 insertions(+), 127 deletions(-)



