Message-ID: <464804F8.8020602@s5r6.in-berlin.de>
Date: Mon, 14 May 2007 08:43:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
References: <20070507021447.GA22197@vana.vc.cvut.cz>	<200705102258.46443.dan@dennedy.org>
	<4647F044.8000909@vandrovec.name>
In-Reply-To: <4647F044.8000909@vandrovec.name>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Vandrovec <petr@vandrovec.name>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Petr Vandrovec wrote:
>   while playing with libiec61883 I've noticed that async_send is broken
> because it was doing copy_from_user(...., packet->data_size) before
> packet->data_size was set to any useful value.  It got broken when
> packet->allocated_data_size got introduced, as hpsb_alloc_packet does
> not set packet->data_size anymore.
[...]

Oops, another oversight of mine when I removed skb_ API accesses.

> --- linux-2.6.22-rc1-7059/drivers/ieee1394/raw1394.c.orig	2007-05-13 16:12:27.000000000 -0700
> +++ linux-2.6.22-rc1-7059/drivers/ieee1394/raw1394.c	2007-05-13 21:55:33.000000000 -0700
> @@ -936,6 +936,7 @@
>  	struct hpsb_packet *packet;
>  	int header_length = req->req.misc & 0xffff;
>  	int expect_response = req->req.misc >> 16;
> +	size_t data_size;
>  
>  	if (header_length > req->req.length || header_length < 12 ||
>  	    header_length > FIELD_SIZEOF(struct hpsb_packet, header)) {
> @@ -945,7 +946,8 @@
>  		return sizeof(struct raw1394_request);
>  	}
>  
> -	packet = hpsb_alloc_packet(req->req.length - header_length);
> +	data_size = req->req.length - header_length;
> +	packet = hpsb_alloc_packet(data_size);
>  	req->packet = packet;
>  	if (!packet)
>  		return -ENOMEM;
> @@ -960,7 +962,7 @@
>  
>  	if (copy_from_user
>  	    (packet->data, int2ptr(req->req.sendb) + header_length,
> -	     packet->data_size)) {
> +	     data_size)) {
>  		req->req.error = RAW1394_ERROR_MEMFAULT;
>  		req->req.length = 0;
>  		queue_complete_req(req);
> @@ -974,7 +976,7 @@
>  	packet->host = fi->host;
>  	packet->expect_response = expect_response;
>  	packet->header_size = header_length;
> -	packet->data_size = req->req.length - header_length;
> +	packet->data_size = data_size;
>  
>  	req->req.length = 0;
>  	hpsb_set_packet_complete_task(packet,
> 
> 

I shall thoroughly look again over what I did to hpsb_packet.  Perhaps
ieee1394_core rather than raw1394 should be corrected.
-- 
Stefan Richter
-=====-=-=== -=-= -===-
http://arcgraph.de/sr/



