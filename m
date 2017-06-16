From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH] firewire: ohci: fix IRQ handling for PCIe cards
Date: Fri, 16 Jun 2017 10:05:38 +0200
Message-Id: <20170616080538.11564-1-stephan.gatzka@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The OHCI specification is not very clear about when an processor
interrupt is generated: "A processor interrupt is generated when one or
more unmasked bits are set in the IntEvent register". All firewire PCI
device I'm aware of don't use MSIs but INTx interrupt handling. The
latter is always a level triggered interrupt.

The IRQ handler in ohci.c was written with level triggered interrupts in
mind. If between reading OHCI1394_IntEventClear and resetting
OHCI1394_IntEventClear another interrupt event comes up in the OHCI
hardware, the INTx line stays asserted and the IRQ handler is entered
again.

This handling is no longer valid if it comes to MSIs. MSIs are always
edge triggered. Unfortunately, neither the OHCI specification nor the
the datasheets of PCIe firewire devices (TI XIO, LSI-643) states when an
MSI is signaled. It seems that the transition from
OHCI1394_IntEventClear == 0 to OHCI1394_IntEventClear != 0 signals an
MSI. If OHCI1394_IntEventClear is already != 0 and another event comes
up in the OHCI hardware, no new MSI is signaled. The MSI signalization
is rearmed when all events are handled and therefore
OHCI1394_IntEventClear == 0.

This patch circumvents the problem by reading OHCI1394_IntEventClear and
resetting OHCI1394_IntEventClear in a loop until OHCI1394_IntEventClear
gets 0.

The problem was seen and investigated using the TI XIO and the LSI-643
on both x86 and ARM systems. After applying the patch both systems run
stable.

Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/ohci.c | 148 +++++++++++++++++++++++++-----------------------
 1 file changed, 78 insertions(+), 70 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 8bf89267dc25..76d54a7b9343 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2079,92 +2079,100 @@ static irqreturn_t irq_handler(int irq, void *data)
 	if (!event || !~event)
 		return IRQ_NONE;
 
-	/*
-	 * busReset and postedWriteErr must not be cleared yet
-	 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
-	 */
-	reg_write(ohci, OHCI1394_IntEventClear,
-		  event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
-	log_irqs(ohci, event);
+	while (event != 0) {
+		/*
+		 * busReset and postedWriteErr must not be cleared yet
+		 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
+		 */
+		reg_write(ohci, OHCI1394_IntEventClear,
+				event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
+		log_irqs(ohci, event);
 
-	if (event & OHCI1394_selfIDComplete)
-		queue_work(selfid_workqueue, &ohci->bus_reset_work);
+		if (event & OHCI1394_selfIDComplete)
+			queue_work(selfid_workqueue, &ohci->bus_reset_work);
 
-	if (event & OHCI1394_RQPkt)
-		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
+		if (event & OHCI1394_RQPkt)
+			tasklet_schedule(&ohci->ar_request_ctx.tasklet);
 
-	if (event & OHCI1394_RSPkt)
-		tasklet_schedule(&ohci->ar_response_ctx.tasklet);
+		if (event & OHCI1394_RSPkt)
+			tasklet_schedule(&ohci->ar_response_ctx.tasklet);
 
-	if (event & OHCI1394_reqTxComplete)
-		tasklet_schedule(&ohci->at_request_ctx.tasklet);
+		if (event & OHCI1394_reqTxComplete)
+			tasklet_schedule(&ohci->at_request_ctx.tasklet);
 
-	if (event & OHCI1394_respTxComplete)
-		tasklet_schedule(&ohci->at_response_ctx.tasklet);
+		if (event & OHCI1394_respTxComplete)
+			tasklet_schedule(&ohci->at_response_ctx.tasklet);
 
-	if (event & OHCI1394_isochRx) {
-		iso_event = reg_read(ohci, OHCI1394_IsoRecvIntEventClear);
-		reg_write(ohci, OHCI1394_IsoRecvIntEventClear, iso_event);
+		if (event & OHCI1394_isochRx) {
+			iso_event =
+				reg_read(ohci, OHCI1394_IsoRecvIntEventClear);
+			reg_write(ohci,
+				OHCI1394_IsoRecvIntEventClear, iso_event);
 
-		while (iso_event) {
-			i = ffs(iso_event) - 1;
-			tasklet_schedule(
-				&ohci->ir_context_list[i].context.tasklet);
-			iso_event &= ~(1 << i);
+			while (iso_event) {
+				i = ffs(iso_event) - 1;
+				tasklet_schedule(
+					&ohci->ir_context_list[i].context.tasklet);
+				iso_event &= ~(1 << i);
+			}
 		}
-	}
 
-	if (event & OHCI1394_isochTx) {
-		iso_event = reg_read(ohci, OHCI1394_IsoXmitIntEventClear);
-		reg_write(ohci, OHCI1394_IsoXmitIntEventClear, iso_event);
-
-		while (iso_event) {
-			i = ffs(iso_event) - 1;
-			tasklet_schedule(
-				&ohci->it_context_list[i].context.tasklet);
-			iso_event &= ~(1 << i);
+		if (event & OHCI1394_isochTx) {
+			iso_event = reg_read(ohci,
+				OHCI1394_IsoXmitIntEventClear);
+			reg_write(ohci,
+				OHCI1394_IsoXmitIntEventClear, iso_event);
+
+			while (iso_event) {
+				i = ffs(iso_event) - 1;
+				tasklet_schedule(
+					&ohci->it_context_list[i].context.tasklet);
+				iso_event &= ~(1 << i);
+			}
 		}
-	}
 
-	if (unlikely(event & OHCI1394_regAccessFail))
-		ohci_err(ohci, "register access failure\n");
+		if (unlikely(event & OHCI1394_regAccessFail))
+			ohci_err(ohci, "register access failure\n");
 
-	if (unlikely(event & OHCI1394_postedWriteErr)) {
-		reg_read(ohci, OHCI1394_PostedWriteAddressHi);
-		reg_read(ohci, OHCI1394_PostedWriteAddressLo);
-		reg_write(ohci, OHCI1394_IntEventClear,
-			  OHCI1394_postedWriteErr);
-		if (printk_ratelimit())
-			ohci_err(ohci, "PCI posted write error\n");
-	}
+		if (unlikely(event & OHCI1394_postedWriteErr)) {
+			reg_read(ohci, OHCI1394_PostedWriteAddressHi);
+			reg_read(ohci, OHCI1394_PostedWriteAddressLo);
+			reg_write(ohci, OHCI1394_IntEventClear,
+					OHCI1394_postedWriteErr);
+			if (printk_ratelimit())
+				ohci_err(ohci, "PCI posted write error\n");
+		}
 
-	if (unlikely(event & OHCI1394_cycleTooLong)) {
-		if (printk_ratelimit())
-			ohci_notice(ohci, "isochronous cycle too long\n");
-		reg_write(ohci, OHCI1394_LinkControlSet,
-			  OHCI1394_LinkControl_cycleMaster);
-	}
+		if (unlikely(event & OHCI1394_cycleTooLong)) {
+			if (printk_ratelimit())
+				ohci_notice(ohci, "isochronous cycle too long\n");
+			reg_write(ohci, OHCI1394_LinkControlSet,
+					OHCI1394_LinkControl_cycleMaster);
+		}
 
-	if (unlikely(event & OHCI1394_cycleInconsistent)) {
-		/*
-		 * We need to clear this event bit in order to make
-		 * cycleMatch isochronous I/O work.  In theory we should
-		 * stop active cycleMatch iso contexts now and restart
-		 * them at least two cycles later.  (FIXME?)
-		 */
-		if (printk_ratelimit())
-			ohci_notice(ohci, "isochronous cycle inconsistent\n");
-	}
+		if (unlikely(event & OHCI1394_cycleInconsistent)) {
+			/*
+			 * We need to clear this event bit in order to make
+			 * cycleMatch isochronous I/O work.  In theory we should
+			 * stop active cycleMatch iso contexts now and restart
+			 * them at least two cycles later.  (FIXME?)
+			 */
+			if (printk_ratelimit())
+				ohci_notice(ohci, "isochronous cycle inconsistent\n");
+		}
 
-	if (unlikely(event & OHCI1394_unrecoverableError))
-		handle_dead_contexts(ohci);
+		if (unlikely(event & OHCI1394_unrecoverableError))
+			handle_dead_contexts(ohci);
 
-	if (event & OHCI1394_cycle64Seconds) {
-		spin_lock(&ohci->lock);
-		update_bus_time(ohci);
-		spin_unlock(&ohci->lock);
-	} else
-		flush_writes(ohci);
+		if (event & OHCI1394_cycle64Seconds) {
+			spin_lock(&ohci->lock);
+			update_bus_time(ohci);
+			spin_unlock(&ohci->lock);
+		} else
+			flush_writes(ohci);
+
+		event = reg_read(ohci, OHCI1394_IntEventClear);
+	}
 
 	return IRQ_HANDLED;
 }
-- 
2.13.1




