Date: Fri, 25 Mar 2016 09:49:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] another FireWire (IEEE 1394) update
Message-ID: <20160325094917.05d06ccd@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-update2" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-update2

to receive the following IEEE 1394 subsystem patch:

  - Occurrences of timeval were supposed to be eliminated last round,
    now remove a last forgotten one.

Tina Ruchandani (1):
      firewire: nosy: Replace timeval with timespec64

 drivers/firewire/nosy.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
-- 
Stefan Richter
-======----- --== ==--=
http://arcgraph.de/sr/



