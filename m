Date: Sat, 2 Feb 2013 18:02:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
Message-ID: <20130202180221.7175df8f@stein>
In-Reply-To: <510919A2.7070207@kabelmail.de>
References: <c02e484bcacc4470b31803d6455453b7@kabelmail.de>
	<20130127165647.0b80d1e4@stein> <510919A2.7070207@kabelmail.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@kabelmail.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 30 Ralf Moder wrote:
> Am 27.01.2013 16:56, schrieb Stefan Richter:
> > Not sure whether the following information ever made it to the list,
> > probably not.
> >
> > On Dec 17 ralf.moder@kabelmail.de wrote:
> >> I see neither a AT-req interrupt nor a AT-resp interrupt in case of failure.
> >> What i see is a bus reset after calling fw_iso_resource_manage(..). In the
> >> good case (bandwidth allocation successful), i didn't see this bus reset.
> >> Is it possible, that a bus reset at wrong time can cause this failure?
> >> Perhaps wrong handling of such a bus reset? Or fw_send_request(..) don't
> >> recognize this bus reset (generation change)?
> >>
> >>   Ralf Moder
> > By seeing bus reset, do you mean you observe this bus reset with the bus
> > analyzer, or/and do you also get a subsequent self-ID-complete interrupt
> > in firewire-ohci?
> 
> Yes to all. If the deadlock occurs, i see a bus reset with our bus 
> analyzer and get a self-ID-complete interrupt.

Thanks for this information.  In this case, the self-ID-complete handler
(firewire-ohci's bus_reset_work() in global workqueue process context) is
supposed to send transaction completion notification to anything that
queued a request shortly before or during the bus reset:

If a request is queued before the
	ohci->generation = -1; /* prevent AT packet queueing */
of bus_reset_work() happens, it gets inserted into the AT DMA queue
(unless it is a local request in the current generation).  From there, it
will either be processed by the AT context_tasklet() due to an AT DMA IRQ
event raised by the controller, or be processed by bus_reset_work() ->
at_context_flush() -> context_tasklet().

If a request is queued after the
	ohci->generation = -1; /* prevent AT packet queueing */
of bus_reset_work(), then the
	/* FIXME: Document how the locking works. */
	if (ohci->generation != packet->generation) {
		if (packet->payload_mapped)
			dma_unmap_single(ohci->card.device, payload_bus,
					 packet->payload_length, DMA_TO_DEVICE);
		packet->ack = RCODE_GENERATION;
		return -1;
	}
branch of at_context_queue_packet() will be taken, the request won't be
appended to the AT DMA, and at_context_transmit() will call the packet
callback of the request with RCODE_GENERATION status.

Yet neither of this happens for you, so I am puzzled what we are still
missing.
-- 
Stefan Richter
-=====-===-= --=- ---=-
http://arcgraph.de/sr/



