Date: Wed, 12 Dec 2012 22:26:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire updates post v3.7
Message-ID: <20121212222618.4344c2f8@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-updates" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates

to receive the following IEEE 1394 (FireWire) subsystem changes:
  - IPv4-over-1394: fixes for broadcast and multicast
  - SBP-2: allow thin-provisioning related commands
  - trivia
Thanks.

Stefan Richter (2):
      tools/firewire: nosy-dump: check for allocation failure
      firewire: sbp2: allow WRITE SAME and REPORT SUPPORTED OPERATION CODES

Stephan Gatzka (1):
      firewire: net: Fix handling of fragmented multicast/broadcast packets.

Wei Yongjun (1):
      firewire: net: remove unused variable in fwnet_receive_broadcast()

 drivers/firewire/net.c     | 15 +++++++++------
 drivers/firewire/sbp2.c    |  2 --
 tools/firewire/nosy-dump.c |  4 ++++
 3 files changed, 13 insertions(+), 8 deletions(-)
-- 
Stefan Richter
-=====-===-- ==-- -==--
http://arcgraph.de/sr/



