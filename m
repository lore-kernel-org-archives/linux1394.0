Date: Fri, 2 Feb 2018 14:36:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) updates post v4.15
Message-ID: <20180202143649.4f5cc982@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Linus,

please pull from the tag "firewire-updates" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-updates

to receive the following
IEEE 1394 subsystem patches:

  - make JMicron JMB38x controllers work with IOMMU-equipped systems
  - IP-over-1394: allow user-configured MTU of up to 4096 bytes

Hector Martin (1):
      firewire-ohci: work around oversized DMA reads on JMicron controllers

Stefan Richter (1):
      firewire: net: max MTU off by one

 drivers/firewire/net.c  | 7 ++++++-
 drivers/firewire/ohci.c | 8 +++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

Thanks,
-- 
Stefan Richter
-======---=- --=- ---=-
http://arcgraph.de/sr/



