Message-ID: <43FB5C84.30309@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update comment in sbp2_broken_inquiry_list
References: <tkrat.c8b4bc29bf6990c8@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c8b4bc29bf6990c8@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 10:33:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net

I wrote:
> sbp2: update comment in sbp2_broken_inquiry_list
> 
> Document fix for another SBP-2 bridge.  Follow-up to patch "sbp2: update
> 36byte inquiry workaround (fix compatibility regression)"
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: linux-2.6.16-rc3/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.16-rc3.orig/drivers/ieee1394/sbp2.c	2006-02-15 17:01:40.000000000 +0100
> +++ linux-2.6.16-rc3/drivers/ieee1394/sbp2.c	2006-02-19 12:28:43.000000000 +0100
> @@ -270,10 +270,11 @@ static struct hpsb_protocol_driver sbp2_
>   * Yields a few false positives but did not break other devices so far.
>   */
>  static u32 sbp2_broken_inquiry_list[] = {
> -	0x00002800,	/* Stefan Richter <stefanr@s5r6.in-berlin.de> */
> -			/* DViCO Momobay CX-1 */
> -	0x00000200	/* Andreas Plesch <plesch@fas.harvard.edu> */
> -			/* QPS Fire DVDBurner */
> +	/* DViCO Momobay CX-1; Stefan Richter <stefanr@s5r6.in-berlin.de> */
> +	0x00002800,
> +	/* QPS Fire DVDBurner; Andreas Plesch <plesch@fas.harvard.edu>,
> +	 * AVLAB 1394b-to-IDE 2.5" Drive Kit; <stefanr@s5r6.in-berlin.de> */
> +	0x00000200
>  };
>  
>  /**************************************
> 

Jody,

I retract this patch. There are many more bridges with the same bugs and 
(sometimes) the same firmware match pattern --- therefore it is not 
particularly useful to add more models to the comments.
-- 
Stefan Richter
-=====-=-==- --=- =-=-=
http://arcgraph.de/sr/



