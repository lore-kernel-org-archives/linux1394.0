Message-Id: <200402150215.i1F2Ex37027528@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: transaction retry
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 18:18:10 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am just beginning to learn how IEEE 1394 and the Linux 1394
drivers work. Questions arise quicker still than I catch up with
reading and understanding. Here are two:

Transactions should be retried, depending on situation, /a/ by
hardware, /b/ by the transaction software layer (i.e. the mid
level driver), or /c/ by the application software layer (i.e.
nodemgr, high level drivers, or userspace) AFAIK.

About /b/: Don't we have any "retry state machine" in the mid
level? Wouldn't we need one?

I wondered about /c/ and the sbp2 driver in another posting.
Thanks for your time,
-- 
Stefan Richter
-=====-=-=-- --=- -====
http://arcgraph.de/sr/




