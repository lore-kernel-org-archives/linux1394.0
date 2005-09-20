From: Jody McIntyre <scjody@steamballoon.com>
Subject: Re: [PATCH 2.6.14-rc1 7/13] ieee1394: fix for debug output
Message-ID: <20050920213135.GC1114@conscoop.ottawa.on.ca>
References: <200509172315.j8HNEwcH030572@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200509172315.j8HNEwcH030572@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 14:33:34 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, dan@dennedy.org

On Sun, Sep 18, 2005 at 01:14:56AM +0200, Stefan Richter wrote:
> ieee1394:
> Fix debug code so it prints the correct speed (was defaulting to 100, so
> anything > 400 showed only 100).

This is a duplicate of patch 6.

[more review to follow, but probably tomorrow]

Jody

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Signed-off-by: Ben Collins <bcollins@debian.org>
> 
> --- linux-2.6.14-rc1.orig/drivers/ieee1394/ieee1394_core.c	2005-09-13 05:12:09.000000000 +0200
> +++ linux-2.6.14-rc1/drivers/ieee1394/ieee1394_core.c	2005-09-17 20:21:15.000000000 +0200
> @@ -70,7 +70,7 @@ const char *hpsb_speedto_str[] = { "S100
>  struct class *hpsb_protocol_class;
>  
>  #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
> -static void dump_packet(const char *text, quadlet_t *data, int size)
> +static void dump_packet(const char *text, quadlet_t *data, int size, int speed)
>  {
>  	int i;
>  
> @@ -78,12 +78,15 @@ static void dump_packet(const char *text
>  	size = (size > 4 ? 4 : size);
>  
>  	printk(KERN_DEBUG "ieee1394: %s", text);
> +	if (speed > -1 && speed < 6)
> +		printk(" at %s", hpsb_speedto_str[speed]);
> +	printk(":");
>  	for (i = 0; i < size; i++)
>  		printk(" %08x", data[i]);
>  	printk("\n");
>  }
>  #else
> -#define dump_packet(x,y,z)
> +#define dump_packet(a,b,c,d)
>  #endif
>  
>  static void abort_requests(struct hpsb_host *host);
> @@ -544,8 +547,7 @@ int hpsb_send_packet(struct hpsb_packet 
>                  if (packet->data_size)
>  			memcpy(((u8*)data) + packet->header_size, packet->data, packet->data_size);
>  
> -                dump_packet("send packet local:", packet->header,
> -                            packet->header_size);
> +                dump_packet("send packet local", packet->header, packet->header_size, -1);
>  
>                  hpsb_packet_sent(host, packet, packet->expect_response ? ACK_PENDING : ACK_COMPLETE);
>                  hpsb_packet_received(host, data, size, 0);
> @@ -561,21 +563,7 @@ int hpsb_send_packet(struct hpsb_packet 
>                                         + NODEID_TO_NODE(packet->node_id)];
>          }
>  
> -#ifdef CONFIG_IEEE1394_VERBOSEDEBUG
> -        switch (packet->speed_code) {
> -        case 2:
> -                dump_packet("send packet 400:", packet->header,
> -                            packet->header_size);
> -                break;
> -        case 1:
> -                dump_packet("send packet 200:", packet->header,
> -                            packet->header_size);
> -                break;
> -        default:
> -                dump_packet("send packet 100:", packet->header,
> -                            packet->header_size);
> -        }
> -#endif
> +        dump_packet("send packet", packet->header, packet->header_size, packet->speed_code);
>  
>          return host->driver->transmit_packet(host, packet);
>  }
> @@ -636,7 +624,7 @@ static void handle_packet_response(struc
>  
>  	if (packet == NULL) {
>                  HPSB_DEBUG("unsolicited response packet received - no tlabel match");
> -                dump_packet("contents:", data, 16);
> +                dump_packet("contents", data, 16, -1);
>  		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
>                  return;
>          }
> @@ -677,7 +665,7 @@ static void handle_packet_response(struc
>          if (!tcode_match) {
>  		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
>                  HPSB_INFO("unsolicited response packet received - tcode mismatch");
> -                dump_packet("contents:", data, 16);
> +                dump_packet("contents", data, 16, -1);
>                  return;
>          }
>  
> @@ -914,7 +902,7 @@ void hpsb_packet_received(struct hpsb_ho
>                  return;
>          }
>  
> -        dump_packet("received packet:", data, size);
> +        dump_packet("received packet", data, size, -1);
>  
>          tcode = (data[0] >> 4) & 0xf;
>  

-- 



