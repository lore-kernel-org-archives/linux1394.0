Date: Sun, 23 Jul 2006 22:53:26 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2.6.18-rc1-mm2 0/6] ieee1394: sbp2: misc updates
Message-ID: <tkrat.25e69df87688def6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@ubuntu.com>, linux-kernel@vger.kernel.org

The following patches include minor fixes and cleanups:

1/6 ieee1394: sbp2: safer last_orb and next_ORB handling
2/6 ieee1394: sbp2: discard return value of sbp2_link_orb_command
3/6 ieee1394: sbp2: optimize DMA direction of command ORBs
4/6 ieee1394: sbp2: safer initialization of status fifo
5/6 ieee1394: sbp2: more checks of status block
6/6 ieee1394: sbp2: convert sbp2util_down_timeout to waitqueue

 drivers/ieee1394/sbp2.c |  306 +++++++++++++++++-----------------------
 drivers/ieee1394/sbp2.h |   27 +--
 2 files changed, 143 insertions(+), 190 deletions(-)

I hope to follow up with further fixes that deal with command ORB
queueing during the next few weeks.
-- 
Stefan Richter
-=====-=-==- -=== =-===
http://arcgraph.de/sr/




