Subject: Re: [PATCH] firewire: fix memory leak of fw_request instances
From: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
In-Reply-To: <tkrat.32fbb3d3c7e7bfd6@s5r6.in-berlin.de>
References: <tkrat.32fbb3d3c7e7bfd6@s5r6.in-berlin.de>
Date: Wed, 18 Jul 2007 09:43:05 -0400
Message-Id: <1184766185.4542.7.camel@hinata.boston.redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2007-07-17 at 02:15 +0200, Stefan Richter wrote:
> Found and debugged by Jay Fenlason <fenlason@redhat.com>.
> The bug was especially noticeable with direct I/O over fw-sbp2.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  drivers/firewire/fw-transaction.c |    4 +++-
>  drivers/firewire/fw-transaction.h |    4 ++++
>  2 files changed, 7 insertions(+), 1 deletion(-)
> 
> Index: linux/drivers/firewire/fw-transaction.c
> ===================================================================
> --- linux.orig/drivers/firewire/fw-transaction.c
> +++ linux/drivers/firewire/fw-transaction.c
> @@ -611,8 +611,10 @@ fw_send_response(struct fw_card *card, s
>  	 * check is sufficient to ensure we don't send response to
>  	 * broadcast packets or posted writes.
>  	 */
> -	if (request->ack != ACK_PENDING)
> +	if (request->ack != ACK_PENDING) {
> +		kfree(request);
>  		return;
> +	}

Yes, that looks right, good catch.

On a related note, I just remembered that we don't handle the posted
write error interrupt.  I'm still seeing reports of problems where
fw-sbp2 stalls, and I'm wondering if that could be the problem.  It's
pretty hard to handle this error case correctly, but just acknowledging
the interrupt might help, since I think it could stall all physical I/O
until the event bit is cleared.  The SCSI stack will retry
automatically, we just need to get the data flowing again.  Hmm...

Signed-off-by: Kristian Høgsberg <krh@redhat.com>





