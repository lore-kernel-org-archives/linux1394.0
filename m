Message-ID: <48B53D12.5070403@s5r6.in-berlin.de>
Date: Wed, 27 Aug 2008 13:40:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] ieee1394: add hpsb_node_read() and hpsb_node_lock()
References: <tkrat.fb0fc14c5769e2f5@s5r6.in-berlin.de>
	<tkrat.64a1712287b43263@s5r6.in-berlin.de>
In-Reply-To: <tkrat.64a1712287b43263@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> --- linux.orig/drivers/ieee1394/ieee1394_core.c
> +++ linux/drivers/ieee1394/ieee1394_core.c
> @@ -1332,7 +1332,9 @@ EXPORT_SYMBOL(hpsb_set_hostinfo);
>  
>  /** nodemgr.c **/
>  EXPORT_SYMBOL(hpsb_node_fill_packet);
> +EXPORT_SYMBOL(hpsb_node_read);
>  EXPORT_SYMBOL(hpsb_node_write);
> +EXPORT_SYMBOL(hpsb_node_lock);
>  EXPORT_SYMBOL(__hpsb_register_protocol);
>  EXPORT_SYMBOL(hpsb_unregister_protocol);

I'll make them static inline functions in nodemgr.h instead.  They will 
be called only at one site, unlike hpsb_node_write.
-- 
Stefan Richter
-=====-==--- =--- ==-==
http://arcgraph.de/sr/



