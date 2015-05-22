Date: Sat, 23 May 2015 00:00:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: OHCI bug when PAGE_SIZE is >32K
Message-ID: <20150523000033.3f372f9b@kant>
In-Reply-To: <FBBFE249EB65AE4DA87AB1530882E21869D4B0C4@pasmbx02c.guidancesoftware.com>
References: <FBBFE249EB65AE4DA87AB1530882E21869D4B0C4@pasmbx02c.guidancesoftware.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Whiting, Mark" <mark.whiting@guidancesoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 22 Whiting, Mark wrote:
> @@ -1392,10 +1413,17 @@ static int at_context_queue_packet(struct context *ctx,
>  			payload_bus = d_bus + 3 * sizeof(*d);
>  		}
>  
> -		d[2].req_count    = cpu_to_le16(packet->payload_length);
> -		d[2].data_address = cpu_to_le32(payload_bus);
> -		last = &d[2];
> -		z = 3;
> +		ohci_notice(ohci, "Setting payload descriptors: payload_z=%d\n", payload_z);
> +		for (i=0; i<payload_z; i++) {
> +			d[2+i].req_count =
> +				cpu_to_le16(min((size_t)(32*1024),
> +					    packet->payload_length - (i*32*1024)));
> +			d[2+i].data_address = cpu_to_le32(payload_bus + (i * 32*1024));
> +			ohci_notice(ohci, "  [%d] req_count=%u", 2+i, d[2+i].req_count);
> +			ohci_notice(ohci, "  [%d] data_address=%x", 2+i, d[2+i].data_address);
> +		}
> +		last = &d[2+(payload_z-1)];
> +		z = 2 + payload_z;
>  	} else {
>  		last = &d[0];
>  		z = 2;

This is not necessary, as asynchronous packets carry at most 4096 bytes
payload [IEEE 1394 clause 16.3.4.1].

Isochronous packets can have up to 32 kB payload per spec, or up to 8 kB
in existing S800 implementations. Some S800 IIDC cameras are able to send
slightly oversized isochronous packets (9216 bytes payload or so), but I
don't know whether this currently works under Linux.  (Furthermore, there
are S1600 link-layer controller implementations exing too which might
support 16 kB isochronous packet payload, but I am not sure whether they
are OHCI-1394 implementations or vendor specific.)
-- 
Stefan Richter
-=====-===== -=-= =-==-
http://arcgraph.de/sr/



