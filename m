Message-ID: <43C54BA1.4010707@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] eth1394: endian annotations
References: <20060111161043.GE8686@mipter.zuzino.mipt.ru>
In-Reply-To: <20060111161043.GE8686@mipter.zuzino.mipt.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 11 10:18:19 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexey Dobriyan <adobriyan@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>, linux1394-devel@lists.sourceforge.net

Alexey Dobriyan wrote:
> Also:
> * fix __constant_ntohl(skb->nh.iph->daddr)
> * fix __constant_ntohs(ether_type), where ether_type is a function argument
> * printk shutuplet
> 
> Signed-off-by: Alexey Dobriyan <adobriyan@gmail.com>

What is it what your patch is doing? (I honestly don't know.)

> ---
> 
>  drivers/ieee1394/eth1394.c       |   40 +++++++++++++++++++--------------------
>  drivers/ieee1394/eth1394.h       |   14 ++++++-------
>  drivers/ieee1394/ieee1394_core.h |    2 -
>  3 files changed, 28 insertions(+), 28 deletions(-)
> 
> --- a/drivers/ieee1394/eth1394.c
> +++ b/drivers/ieee1394/eth1394.c
[...]
>  	if (destid == (LOCAL_BUS | ALL_NODES))
> -		dest_hw = ~0ULL;  /* broadcast */
> +		dest_hw = cpu_to_be64(~0ULL);  /* broadcast */
>  	else
>  		dest_hw = cpu_to_be64((((u64)priv->host->csr.guid_hi) << 32) |

Does this have an effect?

[...]
> @@ -1306,7 +1306,7 @@ static int ether1394_write(struct hpsb_h
>  
>  static void ether1394_iso(struct hpsb_iso *iso)
>  {
> -	quadlet_t *data;
> +	__be32 *data;

I don't think the interface between eth1394 and the Linux IEEE 1394 
stack should be touched.

[...]
> --- a/drivers/ieee1394/eth1394.h
> +++ b/drivers/ieee1394/eth1394.h
[...]
> @@ -112,7 +112,7 @@ struct eth1394_uf_hdr {
>  struct eth1394_uf_hdr {
>  	u16 res:14;
>  	u16 lf:2;
> -	u16 ether_type;
> +	__be16 ether_type;
>  } __attribute__((packed));
>  #else
>  #error Unknown bit field type
> @@ -124,7 +124,7 @@ struct eth1394_ff_hdr {
>  	u16 lf:2;
>  	u16 res1:2;
>  	u16 dg_size:12;		/* Datagram size */
> -	u16 ether_type;		/* Ethernet packet type */
> +	__be16 ether_type;	/* Ethernet packet type */
>  	u16 dgl;		/* Datagram label */
>  	u16 res2;
>  } __attribute__((packed));
> @@ -133,7 +133,7 @@ struct eth1394_ff_hdr {
>  	u16 dg_size:12;
>  	u16 res1:2;
>  	u16 lf:2;
> -	u16 ether_type;
> +	__be16 ether_type;
>  	u16 dgl;
>  	u16 res2;
>  } __attribute__((packed));

Why do you mix annotated and plain data types in packed structs?

[...]
> --- a/drivers/ieee1394/ieee1394_core.h
> +++ b/drivers/ieee1394/ieee1394_core.h
> @@ -55,7 +55,7 @@ struct hpsb_packet {
>  	 * also guaranteed to be DMA mappable.
>  	 */
>  	quadlet_t *header;
> -	quadlet_t *data;
> +	__be32 *data;
>  	size_t header_size;
>  	size_t data_size;

Did you check where and how hpsb_packet is used? Again, I don't think 
the interface between eth1394 and the Linux IEEE 1394 stack should be 
touched.
-- 
Stefan Richter
-=====-=-==- ---= -=-==
http://arcgraph.de/sr/



