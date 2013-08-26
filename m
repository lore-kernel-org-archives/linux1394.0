From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH 2/2] firewire: Fix deadlock at bus reset
Date: Mon, 26 Aug 2013 20:50:05 +0200
Message-Id: <1377543005-1255-2-git-send-email-stephan.gatzka@gmail.com>
In-Reply-To: <1377543005-1255-1-git-send-email-stephan.gatzka@gmail.com>
References: <1377543005-1255-1-git-send-email-stephan.gatzka@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

Put bus_reset_work into it's own workqueue. By doing this forward
progress of bus_reset_work() is guaranteed if the work is switched over
to a rescuer thread.

Switching work to a rescuer thread happens if a new worker thread could
not be allocated in certain time (MAYDAY_INITIAL_TIMEOUT, typically 10
ms). This might not be possible under high memory pressure or even on a
heavily loaded embedded system running a slow serial console.

The former deadlock occured in the following situation: The rescuer
thread ran
fw_device_init->read_config_rom->read_rom->fw_run_transaction.
fw_run_transaction blocked waiting for the completion object. This
completion object would have been completed in bus_reset_work, but this
work was never executed in the rescuer thread due to its strictly
sequential behaviour.

Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/ohci.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 80830d6..99f587a 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -242,6 +242,8 @@ struct fw_ohci {
 	u32 self_id_buffer[512];
 };
 
+static struct workqueue_struct *selfid_workqueue;
+
 static inline struct fw_ohci *fw_ohci(struct fw_card *card)
 {
 	return container_of(card, struct fw_ohci, card);
@@ -2087,7 +2089,7 @@ static irqreturn_t irq_handler(int irq, void *data)
 	log_irqs(ohci, event);
 
 	if (event & OHCI1394_selfIDComplete)
-		queue_work(fw_workqueue, &ohci->bus_reset_work);
+		queue_work(selfid_workqueue, &ohci->bus_reset_work);
 
 	if (event & OHCI1394_RQPkt)
 		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
@@ -3872,11 +3874,16 @@ static struct pci_driver fw_ohci_pci_driver = {
 
 static int __init fw_ohci_init(void)
 {
+	selfid_workqueue = alloc_workqueue(KBUILD_MODNAME,
+		WQ_NON_REENTRANT | WQ_MEM_RECLAIM, 0);
+	if (!selfid_workqueue)
+		return -ENOMEM;
 	return pci_register_driver(&fw_ohci_pci_driver);
 }
 
 static void __exit fw_ohci_cleanup(void)
 {
+	destroy_workqueue(selfid_workqueue);
 	pci_unregister_driver(&fw_ohci_pci_driver);
 }
 
-- 
1.8.3.4




