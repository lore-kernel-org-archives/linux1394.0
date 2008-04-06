Message-ID: <47F8EEC3.9090203@s5r6.in-berlin.de>
Date: Sun, 06 Apr 2008 17:39:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: don't append to AT context when its
	not	active
References: <200804041705.16864.jwilson@redhat.com>
	<47F8E763.3090805@s5r6.in-berlin.de>
In-Reply-To: <47F8E763.3090805@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: Kristian Hoegsberg <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> What about
> 
> static irqreturn_t irq_handler(int irq, void *data)
> {
> ...
>     reg_write(ohci, OHCI1394_IntEventClear, event);
> 
> which will now prematurely clear OHCI1394_busReset?
> Maybe write only event & ~OHCI1394_busReset here?

Another thing:  You can obviously minimize the at_context_queue_packet hunk to:

	/* FIXME: Document how the locking works. */
-	if (ohci->generation != packet->generation) {
+	/*
+	 * Your new comment...
+	 */
+	if (ohci->generation != packet->generation ||
+	    reg_read(ohci, OHCI1394_IntEventClear) & OHCI1394_busReset) {
		if (packet->payload_length > 0)
			dma_unmap_single(ohci->card.device, payload_bus,
-- 
Stefan Richter
-=====-==--- -=-- --==-
http://arcgraph.de/sr/



