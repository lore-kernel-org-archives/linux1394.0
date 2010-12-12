Date: Sun, 12 Dec 2010 16:03:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: linux1394-2.6.git rebased
Message-ID: <20101212160321.25d6794f@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I discarded one or two top commits at the fixes branch and master
branch of linux1394-2.6.git.  Then I fast-forwarded them to v2.6.37-rc5
and committed most of the presently pending patches.

v2.6.37-rc5..fixes
------------------
Stefan Richter (2):
      firewire: ohci: fix regression with VIA VT6315, disable MSI
      firewire: ohci: fix regression with Agere FW643 rev 06, disable MSI

 drivers/firewire/ohci.c |   47 +++++++++++++++++++++++++++++++++--------------
 1 files changed, 33 insertions(+), 14 deletions(-)

fixes..master
-------------
Clemens Ladisch (7):
      firewire: ohci: Asynchronous Reception rewrite
      firewire: ohci: fix AT context initialization error handling
      firewire: ohci: flush MMIO writes in the interrupt handler
      firewire: ohci: properly clear posted write errors
      firewire: make PHY packet header format consistent
      firewire: ohci: optimize iso context checks in the interrupt handler
      firewire: ohci: use common buffer for self IDs and AR descriptors

Joe Perches (1):
      firewire: core: Update WARN uses

Maxim Levitsky (3):
      firewire: ohci: restore GUID on resume.
      firewire: ohci: restart iso DMA contexts on resume from low power mode
      firewire: net: ratelimit error messages

Stefan Richter (1):
      firewire: nosy: char device is not seekable

 drivers/firewire/Kconfig            |    2 +-
 drivers/firewire/core-cdev.c        |    7 +-
 drivers/firewire/core-transaction.c |   13 +-
 drivers/firewire/core.h             |    4 +-
 drivers/firewire/net.c              |   16 +-
 drivers/firewire/nosy.c             |    3 +-
 drivers/firewire/ohci.c             |  613 +++++++++++++++++++++++------------
 7 files changed, 440 insertions(+), 218 deletions(-)
-- 
Stefan Richter
-=====-==-=- ==-- -==--
http://arcgraph.de/sr/



