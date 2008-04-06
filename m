From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: don't append to AT context when its
	=?iso-8859-1?q?not=09active?=
Date: Sun, 6 Apr 2008 19:45:28 -0400
References: <200804041705.16864.jwilson@redhat.com>
	<47F8E763.3090805@s5r6.in-berlin.de>
	<47F8EEC3.9090203@s5r6.in-berlin.de>
In-Reply-To: <47F8EEC3.9090203@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804061945.28482.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian Hoegsberg <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Sunday 06 April 2008 11:39:47 am Stefan Richter wrote:
> Another thing:  You can obviously minimize the at_context_queue_packet hunk to:
> 
> 	/* FIXME: Document how the locking works. */
> -	if (ohci->generation != packet->generation) {
> +	/*
> +	 * Your new comment...
> +	 */
> +	if (ohci->generation != packet->generation ||
> +	    reg_read(ohci, OHCI1394_IntEventClear) & OHCI1394_busReset) {
> 		if (packet->payload_length > 0)
> 			dma_unmap_single(ohci->card.device, payload_bus,

Yeah, lemme whip up something along those lines and resend. The split was an artifact of an earlier version I was kicking around before Kristian pointed out that the card was indeed not complying with the spec.

-- 
Jarod Wilson
jwilson@redhat.com



