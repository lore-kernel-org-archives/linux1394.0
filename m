Date: Sun, 27 Jan 2013 15:34:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Cancel transaction after timeout.
Message-ID: <20130127153449.009ed237@stein>
In-Reply-To: <1358614802-22588-1-git-send-email-stephan.gatzka@gmail.com>
References: <e89e21ae537c4999a5d668045aaf994b@kabelmail.de>
	<1358614802-22588-1-git-send-email-stephan.gatzka@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 19 Stephan Gatzka wrote:
> If bus resets occur during a running locked transaction, the whole
> transaction state machine might deadlock. This patch cancels a
> transaction if the transaction does not complete after a certain time.
> 
> Implemented by: Ralf Moder <ralf.moder@hbm.com>
> Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
> ---
>  drivers/firewire/core-transaction.c |    7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index 28a94c7..d3c5ec6 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -422,13 +422,18 @@ int fw_run_transaction(struct fw_card *card, int tcode, int destination_id,
>  {
>  	struct transaction_callback_data d;
>  	struct fw_transaction t;
> +	unsigned long timeout;
> +	unsigned long completed;
>  
>  	init_timer_on_stack(&t.split_timeout_timer);
>  	init_completion(&d.done);
>  	d.payload = payload;
>  	fw_send_request(card, &t, tcode, destination_id, generation, speed,
>  			offset, payload, length, transaction_callback, &d);
> -	wait_for_completion(&d.done);
> +	timeout = msecs_to_jiffies(100);
> +	completed = wait_for_completion_timeout(&d.done, timeout);
> +	if (!completed)
> +		fw_cancel_transaction(card, &t);
>  	destroy_timer_on_stack(&t.split_timeout_timer);
>  
>  	return d.rcode;

This is only a quick preliminary response to let you know that this patch
is wrong on a few counts.  I will follow up with an explanation in a
subsequent post.

Could you tell us whether you actually observed such deadlocks, and if so,
with which OHCI-1394 chips, and whether this patch made these OHCIs
fully work for you?
-- 
Stefan Richter
-=====-===-= ---= ==-==
http://arcgraph.de/sr/



