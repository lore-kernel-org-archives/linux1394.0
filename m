From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: log number of supported concurrent logins
Message-ID: <20060418094133.GJ5346@conscoop.ottawa.on.ca>
References: <tkrat.1d610350100634f0@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.1d610350100634f0@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 02:44:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 14, 2006 at 03:05:30PM +0200, Stefan Richter wrote:
> sbp2: log number of supported concurrent logins
> 
> Since this is useful information, promote it from a debug macro to
> a regular log message.  The message appears only if the user set
> exclusive_login=0, therefore won't clutter the logs in normal use.
> Also update the comment on exclusive_login.

Applied.  Also added Lustre to the comment.

Cheers,
Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
>  drivers/ieee1394/sbp2.c |   16 ++++++++--------
>  1 files changed, 8 insertions(+), 8 deletions(-)
> 
> 
> Index: linux-2.6.17-rc1/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.17-rc1.orig/drivers/ieee1394/sbp2.c	2006-04-14 13:20:28.000000000 +0200
> +++ linux-2.6.17-rc1/drivers/ieee1394/sbp2.c	2006-04-14 13:20:30.000000000 +0200
> @@ -127,10 +127,12 @@ MODULE_PARM_DESC(max_sectors, "Change ma
>   * talking to a single sbp2 device at the same time (filesystem coherency,
>   * etc.). If you're running an sbp2 device that supports multiple logins,
>   * and you're either running read-only filesystems or some sort of special
> - * filesystem supporting multiple hosts (one such filesystem is OpenGFS,
> - * see opengfs.sourceforge.net for more info), then set exclusive_login
> - * to zero. Note: The Oxsemi OXFW911 sbp2 chipset supports up to four
> - * concurrent logins.
> + * filesystem supporting multiple hosts, e.g. OpenGFS or Oracle Cluster
> + * File System, then set exclusive_login to zero.
> + *
> + * So far only bridges from Oxford Semiconductor are known to support
> + * concurrent logins. Depending on firmware, four or two concurrent logins
> + * are possible on OXFW911 and newer Oxsemi bridges.
>   */
>  static int exclusive_login = 1;
>  module_param(exclusive_login, int, 0644);
> @@ -1209,13 +1211,11 @@ static int sbp2_query_logins(struct scsi
>  	SBP2_DEBUG("length_max_logins = %x",
>  		   (unsigned int)scsi_id->query_logins_response->length_max_logins);
>  
> -	SBP2_DEBUG("Query logins to SBP-2 device successful");
> -
>  	max_logins = RESPONSE_GET_MAX_LOGINS(scsi_id->query_logins_response->length_max_logins);
> -	SBP2_DEBUG("Maximum concurrent logins supported: %d", max_logins);
> +	SBP2_INFO("Maximum concurrent logins supported: %d", max_logins);
>  
>  	active_logins = RESPONSE_GET_ACTIVE_LOGINS(scsi_id->query_logins_response->length_max_logins);
> -	SBP2_DEBUG("Number of active logins: %d", active_logins);
> +	SBP2_INFO("Number of active logins: %d", active_logins);
>  
>  	if (active_logins >= max_logins) {
>  		return -EIO;
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by xPML, a groundbreaking scripting language
> that extends applications into web and mobile media. Attend the live webcast
> and join the prime developer group breaking into this new coding territory!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=110944&bid=241720&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



