Message-Id: <200402291549.i1TFng79022204@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: nodemgr problems
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 08:02:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

Nodemgr produces oopses sometimes when a node is added (maybe
also when one is removed). I post the trace as soon as I get one
again.

Another thing I just noticed when toying around with the rev 1176
drivers, a hub, and 3 SBP-2 devices: Sbp2 was not able to login
to one of the drives. And when I continued to plugin/plugout, it
was finally unable to login to all of them. I unloaded and
reloaded sbp2 several times during this session, but not the
other 1394 drivers. At last I had all drives disconnected and
reconnected one of them. The following line was logged:

Feb 29 16:42:10 shuttle kernel: ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround

But the drive here does not need the inquiry workaround. The
workaround was needed by another drive that was connected
earlier! It was triggered by sbp2's sbp2_broken_inquiry_list,
i.e. sbp2 got a false firmware_revision.

So it seems nodemgr retains some node states but intermingles
them during bus topology changes.
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




