Date: Mon, 11 Aug 2008 19:37:50 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: fw-sbp2: sbp2_release_target may block events thread for too long
Message-ID: <tkrat.e8ee656b7b2e89eb@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list, just FYI,

I noticed already a while ago that sbp2_release_target() is sometimes
executed in the context of the events kernel thread (which handles the
global workqueue, keyboard input and whatnot).  This is bad if a problem
with the transport or with the target causes huge delays in the
execution of SCSI requests during shutdown.

As a general rule, SCSI requests shouldn't be executed by the global
workqueue at all.  Or they should be failed immediately and not be
retried.

One trigger for this problem is to attach an SBP-2 disk to a CardBus
card, run something like dd if=/dev/sdX of=/dev/null on it, then eject
the card.  Surely not a wise thing to do, but the kernel should handle
it gracefully.

At the moment it causes a blockade of the events thread for a whole
minute.  Somebody impatient may have reached for the reset button before
then, although the system recovers after a minute.  So I tried this
little modification today:

 drivers/firewire/fw-ohci.c     |    9 ++++++++-
 drivers/firewire/fw-topology.c |    1 +
 drivers/firewire/fw-topology.h |    2 ++
 3 files changed, 11 insertions(+), 1 deletion(-)

Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -39,6 +39,7 @@
 #endif
 
 #include "fw-ohci.h"
+#include "fw-topology.h"
 #include "fw-transaction.h"
 
 #define DESCRIPTOR_OUTPUT_MORE		0
@@ -1351,9 +1352,15 @@ static irqreturn_t irq_handler(int irq, 
 
 	event = reg_read(ohci, OHCI1394_IntEventClear);
 
-	if (!event || !~event)
+	if (!event)
 		return IRQ_NONE;
 
+	/* card was ejected */
+	if (!~event) {
+		fw_destroy_nodes(&ohci->card);
+		return IRQ_NONE;
+	}
+
 	/* busReset must not be cleared yet, see OHCI 1.1 clause 7.2.3.2 */
 	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
 	log_irqs(event);
Index: linux/drivers/firewire/fw-topology.c
===================================================================
--- linux.orig/drivers/firewire/fw-topology.c
+++ linux/drivers/firewire/fw-topology.c
@@ -387,6 +387,7 @@ void fw_destroy_nodes(struct fw_card *ca
 	card->local_node = NULL;
 	spin_unlock_irqrestore(&card->lock, flags);
 }
+EXPORT_SYMBOL(fw_destroy_nodes);
 
 static void move_tree(struct fw_node *node0, struct fw_node *node1, int port)
 {
Index: linux/drivers/firewire/fw-topology.h
===================================================================
--- linux.orig/drivers/firewire/fw-topology.h
+++ linux/drivers/firewire/fw-topology.h
@@ -66,6 +66,8 @@ fw_node_put(struct fw_node *node)
 		kfree(node);
 }
 
+struct fw_card;
+
 void
 fw_destroy_nodes(struct fw_card *card);
 

This works just fine if the bus is quiet during card ejection (same as
before the patch).  Alas, with a busy bus like with the dd example, the
kernel panics when the card is ejected.
-- 
Stefan Richter
-=====-==--- =--- -=-==
http://arcgraph.de/sr/





