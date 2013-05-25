From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH] Put bus_reset_work into it's own workqueue.
Date: Sat, 25 May 2013 06:22:03 +0200
Message-Id: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de
Cc: stable@kernel.org

This is necessary to ensure forward progress in case of memory pressure.
Otherwise, if work is switched to a rescuer thread, deadlock might
occur.

Cc: stable@kernel.org
Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/ohci.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 9e1db64..87a121d 100644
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
@@ -3571,10 +3573,16 @@ static int pci_probe(struct pci_dev *dev,
 		return -ENOSYS;
 	}
 
+	selfid_workqueue = alloc_workqueue("selfid",
+				       WQ_NON_REENTRANT, 0);
+	if (!selfid_workqueue)
+		err = -ENOMEM;
+		goto fail;
+
 	ohci = kzalloc(sizeof(*ohci), GFP_KERNEL);
 	if (ohci == NULL) {
 		err = -ENOMEM;
-		goto fail;
+		goto fail_free_queue;
 	}
 
 	fw_card_initialize(&ohci->card, &ohci_driver, &dev->dev);
@@ -3744,6 +3752,8 @@ static int pci_probe(struct pci_dev *dev,
  fail_free:
 	kfree(ohci);
 	pmac_ohci_off(dev);
+ fail_free_queue:
+	destroy_workqueue(selfid_workqueue);
  fail:
 	return err;
 }
@@ -3811,6 +3821,7 @@ static int pci_suspend(struct pci_dev *dev, pm_message_t state)
 	if (err)
 		ohci_err(ohci, "pci_set_power_state failed with %d\n", err);
 	pmac_ohci_off(dev);
+	destroy_workqueue(selfid_workqueue);
 
 	return 0;
 }
-- 
1.8.2.3




