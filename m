Date: Mon, 17 Oct 2016 21:33:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) fixlet
Message-ID: <20161017213338.79fa72dd@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-update" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-update

to receive the following IEEE 1394 subsystem patch:
  - catch an initialization error in the packet sniffer nosy

Alexey Khoroshilov (1):
      firewire: nosy: do not ignore errors in ioremap_nocache()

 drivers/firewire/nosy.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

Thanks.
-- 
Stefan Richter
-======----- =-=- =---=
http://arcgraph.de/sr/



