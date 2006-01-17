Message-ID: <43CD7B69.4040506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Patch] change if() BUG(); to BUG_ON() in drivers/ieee1394/cmp.c
References: <1137533116.20230.15.camel@alice>
In-Reply-To: <1137533116.20230.15.camel@alice>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 17 15:20:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eric Sesterhenn / snakebyte <snakebyte@gmx.de>
Cc: kernel-janitors <kernel-janitors@lists.osdl.org>, linux1394-devel@lists.sourceforge.net

Eric Sesterhenn / snakebyte wrote:
> this patch changes the if() BUG(); construct in
> drivers/ieee1394/cmp.c to a BUG_ON; so defining
> BUG to a no-op is safe.

"if(x) ;" should work too. But BUG_ON is better. However,

> +++ linux-2.6.15-git11/drivers/ieee1394/cmp.c	2006-01-17 22:11:29.000000000 +0100

cmp.c has been deleted recently. It was an obsolete driver which was 
scheduled for removal.
-- 
Stefan Richter
-=====-=-==- ---= =--=-
http://arcgraph.de/sr/



