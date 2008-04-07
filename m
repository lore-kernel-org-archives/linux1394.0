From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: fw-ohci: don't append to AT context when
	its not active
Date: Mon, 7 Apr 2008 12:54:00 -0400
References: <200804041705.16864.jwilson@redhat.com>
	<200804071228.15292.jwilson@redhat.com>
	<tkrat.18969adb4d4aaefb@s5r6.in-berlin.de>
In-Reply-To: <tkrat.18969adb4d4aaefb@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804071254.00197.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?iso-8859-1?q?H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On Monday 07 April 2008 12:50:06 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > On Sunday 06 April 2008 08:02:58 pm Jarod Wilson wrote:
> >> +	 * some controllers (like a JMicron JM2380 PCI-e) misbehave and wind
> > 
> > Note to self: your memory is faulty. Despite the PCI device ID being 2380,
> > the chipset is actually JMB381.
> > 
> > http://www.jmicron.com/Product_JMB38X.htm
> 
> I'll change this in the comment.
> I will also add the following hunk unless you find a way to stop me.
> :-)
> 
> @@ -1317,7 +1330,8 @@ static irqreturn_t irq_handler(int irq, 
>  	if (!event || !~event)
>  		return IRQ_NONE;
>  
> -	reg_write(ohci, OHCI1394_IntEventClear, event);
> +	/* busReset must not be cleared yet, see OHCI 1.1 clause 7.2.3.2 */
> +	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
>  	log_irqs(event);
>  
>  	if (event & OHCI1394_selfIDComplete)
> 

Ah, I'd not managed to find that snippet of the doc. Indeed, we should leave busReset alone for the bus_reset_tasklet to clear, since it takes care of all the other required bits there. Good call.


-- 
Jarod Wilson
jwilson@redhat.com



