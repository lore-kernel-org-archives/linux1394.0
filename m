Message-ID: <4603A229.7090002@s5r6.in-berlin.de>
Date: Fri, 23 Mar 2007 10:47:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: raw1394: prevent buffer overflow on
	RAW1394_REQ_ASYNC_SEND
References: <tkrat.454a60d72145e799@s5r6.in-berlin.de>
In-Reply-To: <tkrat.454a60d72145e799@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

I wrote:
> A userspace program could overwrite kernel memory if a too large header
> argument was fed into an ASYNC_SEND request.

This was false alarm.

Due to an implementation detail of hpsb_alloc_packet(),
handle_async_send() will _not_ write beyond allocated memory.
Nevertheless...

> The fix rejects requests which exceed the buffer limit (minus the CRC
> tail of the buffer).  In addition it forbids header sizes which are not
> a multiple of a quadlet.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
> Dan, please check if this is correct. IMO this should go to mainline and
> -stable sooner than later. Affected are libraw1394 clients which call
> raw1394_async_send or raw1394_start_async_send.
> 
> Index: linux/drivers/ieee1394/raw1394.c
> ===================================================================
> --- linux.orig/drivers/ieee1394/raw1394.c
> +++ linux/drivers/ieee1394/raw1394.c
> @@ -938,7 +938,8 @@ static int handle_async_send(struct file
>  	int header_length = req->req.misc & 0xffff;
>  	int expect_response = req->req.misc >> 16;
>  
> -	if ((header_length > req->req.length) || (header_length < 12)) {
> +	if ((header_length != 12 && header_length != 16) ||
> +	    header_length > req->req.length) {
>  		req->req.error = RAW1394_ERROR_INVALID_ARG;
>  		req->req.length = 0;
>  		queue_complete_req(req);
> 

...I will send a different patch for handle_async_send() which
eliminates the reliance on this ieee1394_core implementation detail.
-- 
Stefan Richter
-=====-=-=== --== =-===
http://arcgraph.de/sr/



