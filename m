From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] correct speed in hpsb_send_packet() debug output
Message-ID: <20050714214132.GF13229@phunnypharm.org>
References: <42D6CCED.1060903@s5r6.in-berlin.de> <200507142120.j6ELKhw1005298@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507142120.j6ELKhw1005298@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 14:46:21 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Committed, thanks.

On Thu, Jul 14, 2005 at 11:20:41PM +0200, Stefan Richter wrote:
> hpsb_send_packet() printed speed 100 instead of 800 or more.
> Noted by Hakan Ardo.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/ieee1394_core.c
> ===================================================================
> --- trunk/ieee1394_core.c	(revision 1313)
> +++ trunk/ieee1394_core.c	(working copy)
> @@ -70,7 +70,7 @@
>  struct class *hpsb_protocol_class;
>  
>  #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
> -static void dump_packet(const char *text, quadlet_t *data, int size)
> +static void dump_packet(const char *text, quadlet_t *data, int size, int speed)
>  {
>  	int i;
>  
> @@ -78,12 +78,15 @@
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
> @@ -544,8 +547,7 @@
>                  if (packet->data_size)
>  			memcpy(((u8*)data) + packet->header_size, packet->data, packet->data_size);
>  
> -                dump_packet("send packet local:", packet->header,
> -                            packet->header_size);
> +                dump_packet("send packet local", packet->header, packet->header_size, -1);
>  
>                  hpsb_packet_sent(host, packet, packet->expect_response ? ACK_PENDING : ACK_COMPLETE);
>                  hpsb_packet_received(host, data, size, 0);
> @@ -561,21 +563,7 @@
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
> @@ -636,7 +624,7 @@
>  
>  	if (packet == NULL) {
>                  HPSB_DEBUG("unsolicited response packet received - no tlabel match");
> -                dump_packet("contents:", data, 16);
> +                dump_packet("contents", data, 16, -1);
>  		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
>                  return;
>          }
> @@ -677,7 +665,7 @@
>          if (!tcode_match) {
>  		spin_unlock_irqrestore(&host->pending_packet_queue.lock, flags);
>                  HPSB_INFO("unsolicited response packet received - tcode mismatch");
> -                dump_packet("contents:", data, 16);
> +                dump_packet("contents", data, 16, -1);
>                  return;
>          }
>  
> @@ -914,7 +902,7 @@
>                  return;
>          }
>  
> -        dump_packet("received packet:", data, size);
> +        dump_packet("received packet", data, size, -1);
>  
>          tcode = (data[0] >> 4) & 0xf;
>  
> 
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



