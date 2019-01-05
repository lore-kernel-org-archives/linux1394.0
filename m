Date: Sat, 5 Jan 2019 17:05:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) update post v4.20
Message-ID: <20190105170540.23961069@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Linus,

please pull from the tag "firewire-update" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-update

to receive the following firewire subsystem patch:

  - remove an explicit dependency in Kconfig which is implied by another dependency

Geert Uytterhoeven (1):
      firewire: Remove depends on HAS_DMA in case of platform dependency

 drivers/firewire/Kconfig | 1 -
 1 file changed, 1 deletion(-)

Thanks,
-- 
Stefan Richter
-======---== ---= --=-=
http://arcgraph.de/sr/



