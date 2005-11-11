Message-ID: <4375240B.1040803@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [-mm PATCH 21/32] ieee1394: fix-up schedule_timeout() usage
References: <20050815180514.GC2854@us.ibm.com> <20050815182254.GX2854@us.ibm.com>
In-Reply-To: <20050815182254.GX2854@us.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 11 15:11:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nishanth Aravamudan <nacc@us.ibm.com>
Cc: linux1394-devel@lists.sourceforge.net

[Cc list shortened]

Nishanth Aravamudan wrote on 2005-08-15:
> Description: Use schedule_timeout_interruptible() instead of
> set_current_state()/schedule_timeout() to reduce kernel size.
> 
> Signed-off-by: Nishanth Aravamudan <nacc@us.ibm.com>
> 
> ---
> 
>  drivers/ieee1394/amdtp.c |    3 +--
>  1 files changed, 1 insertion(+), 2 deletions(-)
[...]

I just noticed that this patch was included in Linus' tree 4 days ago. 
Remember that amdtp is about to vanish entirely. See 
Documentation/feature-removal-schedule.txt. This is the reason why I did 
not bring your patch along when I readied the last bits from 
svn.linux1394.org for merge with -mm in September. Sorry, I should have 
notified you back then.
-- 
Stefan Richter
-=====-=-=-= =-== -=-==
http://arcgraph.de/sr/



