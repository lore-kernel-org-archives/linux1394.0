Message-Id: <200509272016.j8RKGM57019800@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2.6.14-rc2-mm1+1394updates 0/3] sbp2 merges
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 13:18:35 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: scjody@modernduck.com, bcollins@debian.org

The following three patches were made against 2.6.14-rc2-mm1 plus the
ieee1394 and sbp2 commits to -mm on 2005-09-22. They bring sbp2 in -mm
exactly in sync with linux1394.org's sources --- provided that "[PATCH
linux1394-svn1332] sync linux1394.org's sbp2 to -mm" was applied to
linux1394.org.

  [PATCH 2.6.14-rc2-mm1+1394updates 1/3]
  [TRIVIAL] sbp2 merges: added comment
   sbp2.c |    1 +
   1 files changed, 1 insertion(+)
  origin: svn.linux1394.org r1318

  [PATCH 2.6.14-rc2-mm1+1394updates 2/3]
  sbp2 merges: remove TYPE_RBC and 10byte handling
   sbp2.c |  153 +----------------------------------------------------------------
   sbp2.h |    1
   2 files changed, 3 insertions(+), 151 deletions(-)
  origin: svn.linux1394.org r1310

  [PATCH 2.6.14-rc2-mm1+1394updates 3/3]
  sbp2 merges: remove tracking of device type
   sbp2.c |   34 ++++++----------------------------
   sbp2.h |    7 +------
   2 files changed, 7 insertions(+), 34 deletions(-)
  origin: svn.linux1394.org r1311

Patch 3/3 depends on 2/3.

Patches 2/3 and 3/3 need field testing. They should not be forwarded to
Linus before the release of Linux 2.6.14.

Jody, would you send these patches to Andrew again? Thanks,
-- 
Stefan Richter
-=====-=-=-= =--= ==-==
http://arcgraph.de/sr/




