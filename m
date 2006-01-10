Message-ID: <43C4078A.1020302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: ieee1394 mismerge
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 10 11:15:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody,

I just noticed that your "Remove amdtp, cmp drivers" patch was only 
partially applied in your git tree. amdtp.[ch] and cmp.[ch] are still 
there. The same partial patch is seen in Linus' tree.

http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commitdiff;h=7301c8d3a05dc52d33598364da7c4eb6ab6357eb
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=7301c8d3a05dc52d33598364da7c4eb6ab6357eb

It became apparent because people are still busy fixing amdtp:
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=7ff92053ddff48d9d7908a353bd85f893944463e

I have not checked yet for any other discrepancies in your or Linus' tree.
-- 
Stefan Richter
-=====-=-==- ---= -=-=-
http://arcgraph.de/sr/



