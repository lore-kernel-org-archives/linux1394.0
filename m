Date: Fri, 18 Mar 2016 18:24:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) updates post v4.5
Message-ID: <20160318182449.4eaed97a@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-updates" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates

to receive the following IEEE 1394 subsystem patches:
  - move away from outmoded timekeeping API,
  - error reporting fix,
  - documentation bits.

Amitoj Kaur Chawla (1):
      firewire: nosy: Replace timeval with timespec64

Stefan Richter (3):
      firewire: ohci: propagate return code from soft_reset to probe and resume
      firewire: ABI documentation: jujuutils were renamed to linux-firewire-utils
      firewire: ABI documentation: libhinawa uses firewire-cdev

 Documentation/ABI/stable/firewire-cdev |  3 ++-
 drivers/firewire/nosy.c                | 10 ++++++----
 drivers/firewire/ohci.c                |  5 +++--
 3 files changed, 11 insertions(+), 7 deletions(-)

Thanks,
-- 
Stefan Richter
-======----- --== =--=-
http://arcgraph.de/sr/



