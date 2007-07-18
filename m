Subject: Re: [PATCH] firewire: remove bogus check in fw_core_handle_request
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.3d45690dda416fa7@s5r6.in-berlin.de>
References: <tkrat.3d45690dda416fa7@s5r6.in-berlin.de>
Date: Wed, 18 Jul 2007 10:17:05 -0400
Message-Id: <1184768225.4542.13.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2007-07-17 at 02:13 +0200, Stefan Richter wrote:
> This check is bogus:
>   - Maximum asynchronous payload size for S800...S3200 is 4096.
>   - The p->payload_length is totally uninteresting.  Only the
>     request->length of the subsequently allocated and initialized
>     struct fw_request is of significance.

Ugh... right, looks bogus.

Signed-off-by: Kristian Høgsberg <krh@redhat.com>

> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-transaction.c |    5 -----
>  1 file changed, 5 deletions(-)
> 
> Index: linux/drivers/firewire/fw-transaction.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-transaction.c
> +++ linux/drivers/firewire/fw-transaction.c
> @@ -634,11 +634,6 @@ fw_core_handle_request(struct fw_card *c
>  	unsigned long flags;
>  	int tcode, destination, source;
>  
> -	if (p->payload_length > 2048) {
> -		/* FIXME: send error response. */
> -		return;
> -	}
> -
>  	if (p->ack != ACK_PENDING && p->ack != ACK_COMPLETE)
>  		return;
>  
> 




