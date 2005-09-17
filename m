Message-ID: <432BD15B.3090101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire HD Enclosure using Genesys chip
References: <432A8EDE.7010407@users.sourceforge.net> <432AB941.5090509@s5r6.in-berlin.de>
In-Reply-To: <432AB941.5090509@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 17 01:19:04 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> In case the corrected serialize_io parameter would still not help, try 
> running the disk with CFQ scheduler:
> echo cfq > /sys/block/sda/queue/scheduler
> Or add elevator=cfq to the bootloader's kernel parameter line.

Actually, CFQ may even be worse than other schedulers.

My StorageLynx based disks recently developed the bad habit of "aborting 
sbp2 command" too. It seems like a regression in some component of 
Linux. Anyway, these failures occur much more frequently with CFQ 
scheduler than with anticipatory or deadline scheduler.

(The problems disappear either with serialize_io=1 or, curiously enough, 
with gap count optimization, regardless of the scheduler.)
-- 
Stefan Richter
-=====-=-=-= =--= =---=
http://arcgraph.de/sr/



