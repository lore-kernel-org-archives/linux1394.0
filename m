Message-ID: <43FB6383.9050302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 patch release status
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 11:03:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody,

there are three sbp2 fixes in -mm (or just being enqueued for -mm) which 
I recommend to be forwared to Linus before 2.6.16 is released, or rather 
before 2.6.16 goes into its final -rc stage:
"sbp2: fix another deadlock after disconnection"
"sbp2: variable status FIFO address (fix login timeout)"
"sbp2: update 36byte inquiry workaround (fix compatibility regression)"

I am not sure if "sbp2: prevent unloading of 1394 low-level driver" is 
2.6.16 material. It does prevent data loss --- and this is actually the 
sole reason why I submitted the patch. But it is also somewhat of an 
administrative change or feature change.

When the deadlock patch and inquiry+mode_sense patch are in Linus tree, 
I plan to post downsized versions for -stable.

(BTW, I had hoped to accomplish much bigger things with sbp2 in February 
but then other unexpected duties came along...)

Thanks,
-- 
Stefan Richter
-=====-=-==- --=- =-=-=
http://arcgraph.de/sr/



