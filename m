From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH 2.6.14-rc1 11/13] eth1394: workaround for 1394b cards
Message-ID: <20050921184208.GA7604@swissdisk.com>
References: <200509172318.j8HNIgcH030784@einhorn.in-berlin.de> <20050921185844.GN1114@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050921185844.GN1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 12:50:19 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@steamballoon.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, dan@dennedy.org

That looks fine.

Signed-off-by: Ben Collins <bcollins@debian.org>

On Wed, Sep 21, 2005 at 02:58:44PM -0400, Jody McIntyre wrote:
> On Sun, Sep 18, 2005 at 01:18:40AM +0200, Stefan Richter wrote:
> > [...]
> 
> > @@ -222,8 +222,8 @@ static int ether1394_open (struct net_de
> >  		/* we'll try again */
> >  		priv->iso = hpsb_iso_recv_init(priv->host,
> >  					       ETHER1394_GASP_BUFFERS * 2 *
> > -					       (1 << (priv->host->csr.max_rec +
> > -						      1)),
> > +					       // XXX Workaround limitation in rawiso
> > +					       min(2048, (1 << (priv->host->csr.max_rec + 1))),
> >  					       ETHER1394_GASP_BUFFERS,
> 
> I see several problems here:
>  - does not respect 80 character "limit"
>  - hardcodes 2048, which isn't even correct for all architectures
>  - code is duplicated in 2 places
>  - uses C99 comment
> 
> How about the following patch instead, or if you don't like using
> #define, declaring a variable to hold the size.
> 
> 
> eth1394:
> Workaround limitation in rawiso routines. Required with 1394b cards on
> architectures where PAGE_SIZE is 4096.  Based on a previous patch
> by Ben Collins.
> 
> Signed-off-by: Jody McIntyre <scjody@steamballoon.com>
> 
> Index: linux-2.6.13/drivers/ieee1394/eth1394.c
> ===================================================================
> --- linux-2.6.13.orig/drivers/ieee1394/eth1394.c
> +++ linux-2.6.13/drivers/ieee1394/eth1394.c
> @@ -89,7 +89,7 @@
>  #define TRACE() printk(KERN_ERR "%s:%s[%d] ---- TRACE\n", driver_name, __FUNCTION__, __LINE__)
>  
>  static char version[] __devinitdata =
> -	"$Rev: 1264 $ Ben Collins <bcollins@debian.org>";
> +	"$Rev: 1312 $ Ben Collins <bcollins@debian.org>";
>  
>  struct fragment_info {
>  	struct list_head list;
> @@ -220,10 +220,7 @@ static int ether1394_open (struct net_de
>  	/* Something bad happened, don't even try */
>  	if (priv->bc_state == ETHER1394_BC_ERROR) {
>  		/* we'll try again */
> -		priv->iso = hpsb_iso_recv_init(priv->host,
> -					       ETHER1394_GASP_BUFFERS * 2 *
> -					       (1 << (priv->host->csr.max_rec +
> -						      1)),
> +		priv->iso = hpsb_iso_recv_init(priv->host, ISO_BUF_SIZE,
>  					       ETHER1394_GASP_BUFFERS,
>  					       priv->broadcast_channel,
>  					       HPSB_ISO_DMA_PACKET_PER_BUFFER,
> @@ -635,8 +632,8 @@ static void ether1394_add_host (struct h
>  	 * be checked when the eth device is opened. */
>  	priv->broadcast_channel = host->csr.broadcast_channel & 0x3f;
>  
> -	priv->iso = hpsb_iso_recv_init(host, (ETHER1394_GASP_BUFFERS * 2 *
> -					      (1 << (host->csr.max_rec + 1))),
> +	printk("BUF_SIZE: %d\n", ISO_BUF_SIZE);
> +	priv->iso = hpsb_iso_recv_init(host, ISO_BUF_SIZE,
>  				       ETHER1394_GASP_BUFFERS,
>  				       priv->broadcast_channel,
>  				       HPSB_ISO_DMA_PACKET_PER_BUFFER,
> @@ -1770,7 +1767,7 @@ fail:
>  static void ether1394_get_drvinfo(struct net_device *dev, struct ethtool_drvinfo *info)
>  {
>  	strcpy (info->driver, driver_name);
> -	strcpy (info->version, "$Rev: 1264 $");
> +	strcpy (info->version, "$Rev: 1312 $");
>  	/* FIXME XXX provide sane businfo */
>  	strcpy (info->bus_info, "ieee1394");
>  }
> Index: linux-2.6.13/drivers/ieee1394/eth1394.h
> ===================================================================
> --- linux-2.6.13.orig/drivers/ieee1394/eth1394.h
> +++ linux-2.6.13/drivers/ieee1394/eth1394.h
> @@ -44,6 +44,12 @@
>  
>  #define ETHER1394_GASP_BUFFERS 16
>  
> +/* rawiso buffer size - due to a limitation in rawiso, we must limit each
> + * GASP buffer to be less than PAGE_SIZE. */
> +#define ISO_BUF_SIZE	ETHER1394_GASP_BUFFERS *                               \
> +				min((unsigned int)PAGE_SIZE,                   \
> +				    2 * (1U << (priv->host->csr.max_rec + 1)))
> +
>  /* Node set == 64 */
>  #define NODE_SET			(ALL_NODES + 1)
>  

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



