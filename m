Message-Id: <200402150214.i1F2Eq37027507@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: superfluous checks in sbp2
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 18:18:09 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

sbp2util_node_write_no_wait() is called at three occasions in
sbp2.c. All these calls check the return value for possible
errors. But sbp2util_node_write_no_wait() always returns 0.

Are these checks preparations for future refinement of the
sbp2util_node_write_no_wait() implementation? Or are they just
leftovers from older versions and could be removed now?
-- 
Stefan Richter
-=====-=-=-- --=- -====
http://arcgraph.de/sr/




