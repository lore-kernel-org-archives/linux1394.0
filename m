Message-ID: <464742F2.50506@s5r6.in-berlin.de>
Date: Sun, 13 May 2007 18:55:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: sbp2: optimize DMA direction of s/g tables
References: <tkrat.37326df2d568d12d@s5r6.in-berlin.de>
	<1168802387.2780.1.camel@mulgrave.il.steeleye.com>
	<tkrat.581ea0f6f3fe6292@s5r6.in-berlin.de>
	<tkrat.e82713a8340840b3@s5r6.in-berlin.de>
	<tkrat.61995f33104845d9@s5r6.in-berlin.de>
	<1170605197.26464.16.camel@PISCES.MIT.EDU>
	<tkrat.90c5934ce8c089ca@s5r6.in-berlin.de>
	<tkrat.1a0e41722c4878e9@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1a0e41722c4878e9@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2007-02-04:
> Unlike the name suggests, "cmd->scatter_gather_element" holds only the
> s/g table, not the actual s/g elements.  Since the table is only read
> but never written by the device, DMA_BIDIRECTIONAL can be replaced by
> DMA_TO_DEVICE which may be cheaper on some architectures.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/ieee1394/sbp2.c |   12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> Index: linux-2.6.20-rc5/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.20-rc5.orig/drivers/ieee1394/sbp2.c
> +++ linux-2.6.20-rc5/drivers/ieee1394/sbp2.c
> @@ -489,7 +489,7 @@ static int sbp2util_create_command_orb_p
>  		cmd->sge_dma = dma_map_single(hi->host->device.parent,
>  					&cmd->scatter_gather_element,
>  					sizeof(cmd->scatter_gather_element),
> -					DMA_BIDIRECTIONAL);
> +					DMA_TO_DEVICE);
>  		INIT_LIST_HEAD(&cmd->list);
>  		list_add_tail(&cmd->list, &lu->cmd_orb_completed);
>  	}
[...et cetera...]

This patch also makes sbp2 usable on platforms which don't support
DMA_BIDIRECTIONAL in the first place, notably Xen.
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=235542

The patch has been merged in Linux 2.6.22-rc1.  It is applicable to
Linux 2.6.21 and 2.6.20 too.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



