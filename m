Date: Sat, 26 Jul 2014 10:48:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire regression fix
Message-ID: <20140726104809.504aa527@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-fix-vt6315" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-fix-vt6315

to receive an IEEE 1394 (FireWire) subsystem fix:  MSI don't work on
VIA PCIe controllers with some isochronous workloads (regression since
v3.16-rc1).

Stefan Richter (1):
      firewire: ohci: disable MSI for VIA VT6315 again

 drivers/firewire/ohci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Thank you,
-- 
Stefan Richter
-=====-====- -=== ==-=-
http://arcgraph.de/sr/



