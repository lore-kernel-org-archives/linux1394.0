Date: Fri, 8 Sep 2006 01:25:05 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/2] ieee1394: nodemgr: locking issues
Message-ID: <tkrat.ceacd93d10b62e13@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Miles Lane <miles.lane@gmail.com>

The following two patches went into -mm some hours ago. I crossposted
them to lkml and linux1394-devel yesterday but I think the latter didn't
get them since sf.net trusts SpamCop.

 - ieee1394: nodemgr: fix rwsem recursion
   (spotted due to rwsem checks in -mm)
 - ieee1394: nodemgr: grab class.subsys.rwsem in nodemgr_resume_ne
   (potential problem seen when I wrote the former patch)
-- 
Stefan Richter
-=====-=-==- =--= -=---
http://arcgraph.de/sr/




