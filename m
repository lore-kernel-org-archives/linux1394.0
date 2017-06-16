Message-ID: <1497643924.985.1.camel@gmail.com>
Subject: Re: [PATCH] firewire: ohci: fix IRQ handling for PCIe cards
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Date: Fri, 16 Jun 2017 22:12:04 +0200
In-Reply-To: <1cdccb21-864e-a4d2-a627-96af2c6fcb94@ladisch.de>
References: <20170616080538.11564-1-stephan.gatzka@gmail.com>
	<1cdccb21-864e-a4d2-a627-96af2c6fcb94@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2017-06-16 at 12:27 +0200, Clemens Ladisch wrote:
>
> But is it really necessary to wrap the entire interrupt handler in the
> loop?

Well, not necessarily. At the beginning of irq_handler it should be possible to read and clear
OHCI1394_IntEventClear until it gets 0. Inside this loop I can OR all event reads to handle them
later. Do you think that's better?

> > The problem was seen and investigated using the TI XIO and the LSI-643
> > on both x86 and ARM systems. After applying the patch both systems run
> > stable.

> TI XIO controllers are a PCI 1394 controller duct-taped to a PCI/PCIe
> bridge; they do not use MSI and, in theory, are not affected by this
> patch.

I tend to agree, but I've seen exactly the same problem of events not leading to interrupts. Maybe
the legacy INTx handling does not reflect normal PCI interrupts exactly. I don't have the PICe
testing equipment to verify that.

> > +	while (event != 0) {
> > +		/*
> > +		 * busReset and postedWriteErr must not be cleared yet
> > +		 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
> > +		 */
> > +		reg_write(ohci, OHCI1394_IntEventClear,
> > +				event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
> > ...
> > +		event = reg_read(ohci, OHCI1394_IntEventClear);
> > +	}
> 
> Did you test the handling of OHCI1394_busReset (module parameter debug=8)?

No, I didn't. But yeah, from reading the code this introduces a problem that's not easy to
circumvent. OHCI1394_busReset is reset (very intentionally) in bus_reset_work(), leading to exactly
the same race condition I described. To avoid the race, OHCI1394_busReset must be reset in
irq_handler. In addition the DMA context have to be flushed before (in irq_handler). I'd like to
avoid this large modification.

The other options are to take out the irq logging or tie the irq logging probably to
selfid_complete. Both not very nice. I tend to discard the irq logging in favor to solve a real
problem with PCIe firewire cards. Suggestions?

Regards,

Stephan



