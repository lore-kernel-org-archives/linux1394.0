From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH update] ieee1394: allow building with absolute SUBDIRS path
Message-ID: <20060131052115.GE9667@conscoop.ottawa.on.ca>
References: <tkrat.99beba89f85eb443@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.99beba89f85eb443@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 21:23:06 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Johannes Berg <johannes@sipsolutions.net>

On Sun, Jan 29, 2006 at 06:18:00PM +0100, Stefan Richter wrote:
> ieee1394: allow building with absolute SUBDIRS path

Already applied Johannes' version.  Oh well, too many patches is better
than too few :)

Cheers,
Jody

> 
> This patch allows building the modules with an absolute SUBDIRS path,
> especially for building them out of tree.
> 
> Signed-off-by: Johannes Berg <johannes@sipsolutions.net>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> (update: rediff against current tree)
> 
> Index: linux-2.6.16-rc1/drivers/ieee1394/Makefile
> ===================================================================
> --- linux-2.6.16-rc1.orig/drivers/ieee1394/Makefile	2006-01-17 08:44:47.000000000 +0100
> +++ linux-2.6.16-rc1/drivers/ieee1394/Makefile	2006-01-27 18:59:11.000000000 +0100
> @@ -16,7 +16,7 @@ obj-$(CONFIG_IEEE1394_DV1394) += dv1394.
>  obj-$(CONFIG_IEEE1394_ETH1394) += eth1394.o
>  
>  quiet_cmd_oui2c = OUI2C   $@
> -      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
> +      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@
>  
>  targets := oui.c
>  $(obj)/oui.o: $(obj)/oui.c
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



