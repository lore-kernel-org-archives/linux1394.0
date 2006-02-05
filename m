From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ieee1394: set read permission for parameter disable_irm
Message-ID: <20060206040156.GP22002@conscoop.ottawa.on.ca>
References: <tkrat.9d0c5efed2d08c99@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.9d0c5efed2d08c99@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 20:04:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 06, 2006 at 01:24:00AM +0100, Stefan Richter wrote:
> ieee1394: set read permission for parameter disable_irm
> No need to hide it from /sys/module/ieee1394/parameters/.

Wow, you work quickly :)

Applied.

Thanks,
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: linux-2.6.16-rc2/drivers/ieee1394/ieee1394_core.c
> ===================================================================
> --- linux-2.6.16-rc2.orig/drivers/ieee1394/ieee1394_core.c	2006-02-05 20:58:04.000000000 +0100
> +++ linux-2.6.16-rc2/drivers/ieee1394/ieee1394_core.c	2006-02-06 01:16:15.000000000 +0100
> @@ -58,7 +58,7 @@ MODULE_PARM_DESC(disable_nodemgr, "Disab
>  
>  /* Disable Isochronous Resource Manager functionality */
>  int hpsb_disable_irm = 0;
> -module_param_named(disable_irm, hpsb_disable_irm, bool, 0);
> +module_param_named(disable_irm, hpsb_disable_irm, bool, 0444);
>  MODULE_PARM_DESC(disable_irm,
>  		 "Disable Isochronous Resource Manager functionality.");
>  
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



