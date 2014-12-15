Date: Mon, 15 Dec 2014 18:42:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) updates post v3.18
Message-ID: <20141215184231.5b006cab@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-updates" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates

to receive the following IEEE 1394 subsystem updates:
Clean up firewire-ohci's longlived vm-mapping;
use target instance lock instead of core lock in firewire-sbp2.

Clemens Ladisch (1):
      firewire: ohci: replace vm_map_ram() with vmap()

Stefan Richter (4):
      firewire: core: document fw_csr_string's truncation of long strings
      firewire: sbp2: protect a reference counter properly
      firewire: sbp2: replace some spin_lock_irqsave by spin_lock_irq
      firewire: sbp2: replace card lock by target lock

 drivers/firewire/core-device.c |  3 +++
 drivers/firewire/ohci.c        |  6 ++----
 drivers/firewire/sbp2.c        | 67 ++++++++++++++++++++++++++++++-------------------------------------
 3 files changed, 35 insertions(+), 41 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-====- ==-- -====
http://arcgraph.de/sr/



