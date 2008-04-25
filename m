Date: Fri, 25 Apr 2008 18:26:32 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [GIT PULL] ieee1394 updates
Message-ID: <tkrat.13caca57c4b06678@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus, please pull from the for-linus branch at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus

to receive the following IEEE 1394 subsystem updates.

Pieter Palmers (1):
      ieee1394: rawiso: requeue packet for transmission after skipped cycle

Tony Breeds (1):
      ieee1394: silence defined but not used warning in non-modular builds

 drivers/ieee1394/dv1394.c    |    2 ++
 drivers/ieee1394/iso.h       |    2 ++
 drivers/ieee1394/ohci1394.c  |   34 ++++++++++++++++++++++++++++++++++
 drivers/ieee1394/raw1394.c   |    9 ++++++++-
 drivers/ieee1394/video1394.c |    2 ++
 5 files changed, 48 insertions(+), 1 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-==--- -=-- ==--=
http://arcgraph.de/sr/




