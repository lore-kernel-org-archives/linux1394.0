Date: Mon, 26 Nov 2012 20:46:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: net: Fix handling of fragmented
	multicast/broadcast packets.
Message-ID: <20121126204612.10a30401@stein>
In-Reply-To: <1353957308-10947-1-git-send-email-stephan.gatzka@gmail.com>
References: <1353957308-10947-1-git-send-email-stephan.gatzka@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 26 Stephan Gatzka wrote:
> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>

Could you describe the impact of the bugs in the changelog?

> ---
>  drivers/firewire/net.c |   13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
> index 08c6749..638e1f7 100644
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -861,8 +861,8 @@ static void fwnet_receive_broadcast(struct fw_iso_context *context,
>  	if (specifier_id == IANA_SPECIFIER_ID && ver == RFC2734_SW_VERSION) {
>  		buf_ptr += 2;
>  		length -= IEEE1394_GASP_HDR_SIZE;
> -		fwnet_incoming_packet(dev, buf_ptr, length,
> -				      source_node_id, -1, true);
> +		fwnet_incoming_packet(dev, buf_ptr, length, source_node_id,
> +				      context->card->generation, true);
>  	}
>  
>  	packet.payload_length = dev->rcv_buffer_size;

This is not really an improvement.  There is nothing which ensures that
source_node_id and generation belong together (or that generation is not
newer than source_node_id, which is often a sufficient alternative).

At the moment I can't think of a good way to determine the generation
within which a packet was received by an isochronous reception DMA.

> @@ -958,7 +958,12 @@ static void fwnet_transmit_packet_done(struct fwnet_packet_task *ptask)
>  			break;
>  		}
>  
> -		skb_pull(skb, ptask->max_payload);
> +		if (ptask->dest_node == IEEE1394_ALL_NODES) {
> +			skb_pull(skb,
> +				 ptask->max_payload + IEEE1394_GASP_HDR_SIZE);
> +		} else {
> +			skb_pull(skb, ptask->max_payload);
> +		}
>  		if (ptask->outstanding_pkts > 1) {
>  			fwnet_make_sf_hdr(&ptask->hdr, RFC2374_HDR_INTFRAG,
>  					  dg_size, fg_off, datagram_label);
> @@ -1062,7 +1067,7 @@ static int fwnet_send_packet(struct fwnet_packet_task *ptask)
>  		smp_rmb();
>  		node_id = dev->card->node_id;
>  
> -		p = skb_push(ptask->skb, 8);
> +		p = skb_push(ptask->skb, IEEE1394_GASP_HDR_SIZE);
>  		put_unaligned_be32(node_id << 16 | IANA_SPECIFIER_ID >> 8, p);
>  		put_unaligned_be32((IANA_SPECIFIER_ID & 0xff) << 24
>  						| RFC2734_SW_VERSION, &p[4]);

Hmm, need to look closer at these when not tired...
-- 
Stefan Richter
-=====-===-- =-== ==-=-
http://arcgraph.de/sr/



