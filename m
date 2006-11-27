Message-ID: <456B2E87.5000800@s5r6.in-berlin.de>
Date: Mon, 27 Nov 2006 19:29:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: MMIO write ordering (was Re: ieee1394: host adapter disappears on
	1394 bus reset)
References: <e6babb600611220731p67b15e51q95f524683070ae80@mail.gmail.com>	
	<4564C4C7.5060403@s5r6.in-berlin.de>	
	<e6babb600611221628nd9430c6pe3ab36e9862b3b6d@mail.gmail.com>
	<e6babb600611270739k27e1ed51va3cd82ccfa0b77ff@mail.gmail.com>
	<456B1C52.4040305@s5r6.in-berlin.de>
In-Reply-To: <456B1C52.4040305@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel <linux-kernel@vger.kernel.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> Question to others:
> 
> ohci1394.c::ohci_irq_handler() is taking a per-host spinlock around some
> register reads and writes, particularly:
> ...
> 	spin_lock_irqsave(&ohci->event_lock, flags);
> 	event = reg_read(ohci, OHCI1394_IntEventClear);
> 	reg_write(ohci, OHCI1394_IntEventClear, event &
> 						~OHCI1394_busReset);
> 	spin_unlock_irqrestore(&ohci->event_lock, flags);
> ...
> 	spin_lock_irqsave(&ohci->event_lock, flags);
> 	reg_write(ohci, OHCI1394_IntMaskClear, OHCI1394_busReset);
> 	run_an_insane_loop_as_an_alleged_fix_for_dorky_hardware;
> 	spin_unlock_irqrestore(&ohci->event_lock, flags);
> ...
> 	spin_lock_irqsave(&ohci->event_lock, flags);
> 	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
> 	reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_busReset);
> 	spin_unlock_irqrestore(&ohci->event_lock, flags);
> 
> I think these spinlocks are totally useless 1. because
> ohci_irq_handler() is only called as the hardware interrupt servicing
> routine and 2. because they don't flush the register write operations.
> Right? Wrong? [Ohci1394's reg_write() is a writel().]

Also, what is the status of ordering guarantees --- or lack thereof ---
for writel() under Linux 2.6.16 and 2.6.18? Especially in presence of a
PCI-X to PCI bridge...
-- 
Stefan Richter
-=====-=-==- =-== ==-==
http://arcgraph.de/sr/



