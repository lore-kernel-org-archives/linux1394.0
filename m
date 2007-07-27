Message-ID: <46A936BE.3070004@s5r6.in-berlin.de>
Date: Fri, 27 Jul 2007 02:05:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] raw1394 __user annotation
References: <E1IE6K3-0005T9-S0@ZenIV.linux.org.uk>
In-Reply-To: <E1IE6K3-0005T9-S0@ZenIV.linux.org.uk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to see:

Al Viro wrote at LKML:
> Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
> ---
>  drivers/ieee1394/raw1394.c |    2 +-
>  1 files changed, 1 insertions(+), 1 deletions(-)
> 
> diff --git a/drivers/ieee1394/raw1394.c b/drivers/ieee1394/raw1394.c
> index 336e5ff..cadf047 100644
> --- a/drivers/ieee1394/raw1394.c
> +++ b/drivers/ieee1394/raw1394.c
> @@ -2677,7 +2677,7 @@ static long raw1394_iso_xmit_recv_packets32(struct file *file, unsigned int cmd,
>                                            struct raw1394_iso_packets32 __user *arg)
>  {
>  	compat_uptr_t infos32;
> -	void *infos;
> +	void __user *infos;
>  	long err = -EFAULT;
>  	struct raw1394_iso_packets __user *dst = compat_alloc_user_space(sizeof(struct raw1394_iso_packets));
>  

-- 
Stefan Richter
-=====-=-=== -=== ==-==
http://arcgraph.de/sr/



