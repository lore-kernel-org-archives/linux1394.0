Message-ID: <43E8F626.9000308@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: system froze when running sbp2 with physical DMA disabled
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 11:35:07 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all, I just tried something new and thought I should mention the result:

I ran a workload on a 1394a disk which quit reliably produces (mostly
recoverable) "aborting sbp2 command" if sbp2 is not serialized and gap
count is not optimized. This time I also disabled ohci1394's physical
DMA option. Shortly after IO started and I expected SCSI commands to
start to time out, the whole system froze solid.

I repeated the experiment, now with klogd running in a text console. I 
got a message about kernel panic in interrupt; alas I could not make 
much sense of the logged trace since half of it was already scrolled away.

This was with 2.6.15.2 tainted by nvidia, running current 1394 
development drivers.
-- 
Stefan Richter
-=====-=-==- --=- --===
http://arcgraph.de/sr/




