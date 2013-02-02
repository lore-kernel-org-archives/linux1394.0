Date: Sat, 2 Feb 2013 18:43:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Cancel transaction after timeout.
Message-ID: <20130202184329.23702b5c@stein>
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
> transaction state machine might deadlock.

It should not.  In such a case (as well as with any other kind of outbound
asynchronous transaction), one of two things is supposed to happen:

  - The OHCI writes OHCI1394_evt_flushed or OHCI1394_evt_missing_ack
    transfer status into the request packet's descriptor and raises an AT
    DMA interrupt, and firewire-ohci's AT context tasklet will cause
    firewire-core's close_transaction() to call the transaction callback
    with RCODE_GENERATION; or

  - AT DMA stops, a self-ID-complete interrupt is eventually raised,
    firewire-ohci's bus_reset_work goes through the pending AT-req
    descriptors, gets to see all unprocessed descriptors with their
    initial value of d.transfer_status of 0 (due to memset(d, 0, ...) in
    context_get_descriptors which is called from at_context_queue_packet)
    which is the same as OHCI1394_evt_no_status, and causes
    firewire-core's close_transaction() to call the transaction callback
    with RCODE_GENERATION.

Why is none of this happening?

Ralf reported in the meantime that he does get a self-ID-complete
interrupt.

> This patch cancels a
> transaction if the transaction does not complete after a certain time.

Before we implement something like this, it needs to be determined why
the above described mechanisms do not do the work.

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

The timeout which you chose is by far shorter than a valid SPLIT_TIMEOUT
can be and than the default SPLIT_TIMEOUT is.

fw_cancel_transaction() is unsafe since it is prone to races between
controller and CPU.  It can only be safely used after the controller's DMA
unit has been shut down for good.  firewire-sbp2's use of
fw_cancel_transaction is unsafe and a bug waiting to be fixed.
-- 
Stefan Richter
-=====-===-= --=- ---=-
http://arcgraph.de/sr/



