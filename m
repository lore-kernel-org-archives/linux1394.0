Message-ID: <445FBCCF.5060101@gmx.net>
From: Jens Maurer <Jens.Maurer@gmx.net>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be>
In-Reply-To: <445FAA60.1070107@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  8 14:49:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

Pieter Palmers wrote:
> The optimisations are:
> iso.c:
>  - implement the increment_and_wrap(x,n) function to implement (x+1)%n

I would suggest to implement that function only once in a
(possibly new) header file instead of duplicating it in
various .c files.

>  - split the ohci_schedule_iso_tasklets into a TX and a RX specific 
> inline function

Good.

>  - introduce a new variable event_left to break the depencies between an 
> variable modification and a branch dependant on this variable.

event_left is basically unused, I suggest to just remove all the
bit-clearing.

>  - reorder the processing of interrupt events by the frequency at which 
> they (can) occur, and allow early exit of the interrupt routine when no 
> more events are to be processed.

Good.

> @@ -2298,9 +2333,26 @@
>  	list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
>  		mask = 1 << t->context;
>  
> -		if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
> +		if (t->type == OHCI_ISO_TRANSMIT && (tx_event & mask))
>  			tasklet_schedule(&t->tasklet);
> -		else if (rx_event & mask)
> +	}
> +

Why not go one step further and have two separate tasklet lists,
one for transmit and one for receive?  The we can avoid the
t->type == OHCI_ISO_... comparison, too.

> +	/* 
> +	 * Isochronous interrupt, very high-frequent if running.
> +	 */
> +	if (event & OHCI1394_isochRx) {
> +		quadlet_t rx_event;
> +
> +		rx_event = reg_read(ohci, OHCI1394_IsoRecvIntEventSet);
> +		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, rx_event);
> +		ohci_schedule_iso_rx_tasklet(ohci, rx_event);
> +		// this is horrible for branch prediction / pipelining: 
> +		// the next branch depends on the value calculated here
> +		// let's hope the compiler reorders this to the top of the 
> +		// code.
> +		event_left &= ~OHCI1394_isochRx; 
> +	}

The comment seems to no longer apply given the introduction of
event_left.

> +	if (!event_left) {
> +		/* nothing more to do, exit the handler */
> +		return IRQ_HANDLED;
> +	}

Instead of the bit-clearing, why not remove it and just say

    if (!(event & ~(OHCI1394_isochRx | OHCI1394_isochTx))
        return IRQ_HANDLED;

The seemingly complicated expression resolves to an "and" with
a constant.

> +	if (likely(!event_left)) {
> +		/* nothing more to do, exit the handler */
> +		return IRQ_HANDLED;
> +	}

See above.

>  	/* Make sure we handle everything, just in case we accidentally
>  	 * enabled an interrupt that we didn't write a handler for.  */
> -	if (event)
> +	if (event_left)
>  		PRINT(KERN_ERR, "Unhandled interrupt(s) 0x%08x",
> -		      event);
> +		      event_left);
>  
>  	return IRQ_HANDLED;
>  }

Why not just check for ~(bitmask of all handled stuff), as
shown above?

Jens Maurer




