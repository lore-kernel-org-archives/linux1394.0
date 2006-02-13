Message-ID: <43F108F7.6080601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] raw1394: Eliminate incorrect down_interruptible()
References: <20060213041331.GG3072@conscoop.ottawa.on.ca>
In-Reply-To: <20060213041331.GG3072@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 14:34:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> down_interruptible() should not be used without checking its return status.
> In this case, down() is the correct thing to do.
> 
> Signed-off-by: Jody McIntyre <scjody@modernduck.com>
> 
> Index: linux/drivers/ieee1394/raw1394.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/raw1394.c
> +++ linux/drivers/ieee1394/raw1394.c
> @@ -2800,7 +2800,7 @@ static int raw1394_release(struct inode 
>  		spin_unlock_irqrestore(&fi->reqlists_lock, flags);
>  
>  		if (!done)
> -			down_interruptible(&fi->complete_sem);
> +			down(&fi->complete_sem);
>  	}
>  
>  	/* Remove any sub-trees left by user space programs */

Will all pending requests eventually complete? (E.g. by timeout?)
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



