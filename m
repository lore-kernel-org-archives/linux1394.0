From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 2.6.14-rc2-mm1+1394updates 1/3] [TRIVIAL] sbp2 merges: added comment
Message-ID: <20050927205740.GH8095@conscoop.ottawa.on.ca>
References: <200509272018.j8RKIB57019955@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200509272018.j8RKIB57019955@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 14:00:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

On Tue, Sep 27, 2005 at 10:17:49PM +0200, Stefan Richter wrote:
> sbp2: Trivial addition of a comment. Left over from diverging -Wundef fixes.

I already sent this change in as part of the last series.

Cheers,
Jody


> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Signed-off-by: Ben Collins <bcollins@debian.org>
> 
> diff -pru linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394.orig/sbp2.c linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394/sbp2.c
> --- linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394.orig/sbp2.c	2005-09-27 21:22:36.000000000 +0200
> +++ linux-2.6.14-rc2-mm1+1394updates/drivers/ieee1394/sbp2.c	2005-09-27 21:46:19.000000000 +0200
> @@ -169,6 +169,7 @@ MODULE_DEVICE_TABLE(ieee1394, sbp2_id_ta
>  
>  /*
>   * Debug levels, configured via kernel config, or enable here.
> + * 0 = no debugging, 1 = verbose log, 2 = excessive debug log
>   */
>  
>  #define CONFIG_IEEE1394_SBP2_DEBUG 0

-- 



