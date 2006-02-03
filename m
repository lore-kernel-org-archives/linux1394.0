From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ieee1394: remove amdtp remains from ieee1394_core.h
Message-ID: <20060204040035.GE22002@conscoop.ottawa.on.ca>
References: <tkrat.a4c71f4fa22aeddf@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.a4c71f4fa22aeddf@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  3 20:03:00 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jan 26, 2006 at 07:40:26PM +0100, Stefan Richter wrote:
> ieee1394: remove amdtp remains from ieee1394_core.h
> since amdtp driver was deleted

Thanks, must have missed these.
Applied.

Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: linux/drivers/ieee1394/ieee1394_core.h
> ===================================================================
> --- linux.orig/drivers/ieee1394/ieee1394_core.h	2006-01-21 18:56:00.000000000 +0100
> +++ linux/drivers/ieee1394/ieee1394_core.h	2006-01-26 19:35:16.000000000 +0100
> @@ -202,14 +202,12 @@ void hpsb_packet_received(struct hpsb_ho
>  #define IEEE1394_MINOR_BLOCK_RAW1394	   0
>  #define IEEE1394_MINOR_BLOCK_VIDEO1394	   1
>  #define IEEE1394_MINOR_BLOCK_DV1394	   2
> -#define IEEE1394_MINOR_BLOCK_AMDTP	   3
>  #define IEEE1394_MINOR_BLOCK_EXPERIMENTAL 15
>  
>  #define IEEE1394_CORE_DEV	  MKDEV(IEEE1394_MAJOR, 0)
>  #define IEEE1394_RAW1394_DEV	  MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16)
>  #define IEEE1394_VIDEO1394_DEV	  MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_VIDEO1394 * 16)
>  #define IEEE1394_DV1394_DEV	  MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_DV1394 * 16)
> -#define IEEE1394_AMDTP_DEV	  MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_AMDTP * 16)
>  #define IEEE1394_EXPERIMENTAL_DEV MKDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_EXPERIMENTAL * 16)
>  
>  /* return the index (within a minor number block) of a file */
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



