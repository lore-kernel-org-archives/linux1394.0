Message-ID: <1414786095.5384.13.camel@NREC-014563>
Subject: [PATCH] Fix lockup in op_release() with outstanding transactions
From: "Christopher R. Baker" <cbaker@rec.ri.cmu.edu>
Date: Fri, 31 Oct 2014 16:08:15 -0400
Content-Type: multipart/mixed; boundary="=-KqjwnBDIPU94rZVidOmA"
Mime-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-KqjwnBDIPU94rZVidOmA
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hi All,

I'm new to this list, but old to firewire, especially cameras on the
Windows platform (http://www.cs.cmu.edu/~iwan/1394)

My current work, though, makes heavy use of 1394 on linux, and I have a
problem where:
 1 - My 1394 card stops responding, until
 2 - I rmmod/insmod firewire-ohci, which
 3 - Has a good (90+%) chance of locking up rmmod (i.e., rmmod never
returns), in a way that breaks subsequent attempts to insmod, and
 4 - Requires a hard reboot of the whole system to clear.

... this is bad.

I believe the true origin of my problem to be some quirky interaction
between my 1394b controllers (LSI FW643 revs 06 and 07) and my fancy
server hardware and/or BIOS, but that this root cause is exposing an
assumption in the OHCI driver about an interrupt that "always" occurs in
response to an I/O write, leading to the situation above. My present
understanding of the typical sequence of events is:

0 - Userland: Async write some bytes

1 - Kernel-land: create transaction object, add to list of active
transactions, push down to PHY for processing

2 - PHY->Kernel (interrupt, almost immediately in response): got it!
transaction in progress.  If necessary (non-local), kernel assigns a
time-out event to the transaction that will clean it up if the
transaction times out in the PHY.

4 - Either via timeout or natural completion, the transaction is pulled
off of the active list, and userland is notified of the net result.

What I think is happening is that I'm getting into a situation where #1
is occurring, but #2 is not, so I end up with an active transaction with
no remaining path to completion, which means that in core-cdev.c near
line 1776, in fw_device_op_release():

wait_event(client->tx_flush_wait, !has_outbound_transactions(client));

... never returns.

so "client_put(client)" shortly thereafter never occurs, and thus rmmod
cannot succeed because the card is busy, and one or more locks in the
vicinity are permanently held until a hard reboot.

Sadly, repeating the problem requires that you somehow finagle your PCIe
controller into a situation where the card still appears to be present,
and I/O writes succeed, but interrupts are no longer delivered.  It may
be possible to simulate the phenomenon by selective lobotomization
somewhere in ohci.c, but I haven't gotten that far yet.

The following patch applies cleanly to the present git master and alters
the cleanup method to actively cancel pending transactions (instead of
just waiting for them to complete).  This touches a few disjoint
locations connected via a long chain of callbacks, so I've thoroughly
documented my alterations for the time being.  Any comment that begins
with "CRB" is meant to be removed before upstream submission.  I have
both inlined and attached the patch, as some lists seem to prefer one
over the other.

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 5d997a3..e8227e6 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -292,10 +292,15 @@ static void queue_event(struct client *client, struct event *event,
 	event->v[1].size = size1;
 
 	spin_lock_irqsave(&client->lock, flags);
-	if (client->in_shutdown)
-		kfree(event);
-	else
-		list_add_tail(&event->link, &client->event_list);
+
+    /* CRB: removed pre-emptive kfree here: this is an optimization and is not strictly
+     * necessary, as we iterate over client->event_list and free all items in the bottom
+     * of op_release, so at the very least we won't leak.  Furthermore, if we take it upon
+     * ourselves to cancel transactions in op_release, this could possibly free a transaction
+     * instance that we would otherwise pass into cancel_transaction
+     */
+
+	list_add_tail(&event->link, &client->event_list);
 	spin_unlock_irqrestore(&client->lock, flags);
 
 	wake_up_interruptible(&client->wait);
@@ -1749,10 +1754,33 @@ static int shutdown_resource(int id, void *p, void *data)
 	return 0;
 }
 
+/* CRB2: the IDR metaphor is super-new to me, so there is likely a way
+ * to do this more efficiently.  The goal is as named: I want the first
+ * entry on the IDR that is an outbound_transaction_resource
+ */
+static int get_next_pending_outbound_transaction(int id, void *p, void *data)
+{
+	struct client_resource *resource = p;
+	struct outbound_transaction_resource **ppotr = data;
+
+	if(*ppotr == NULL &&
+	   resource->release == release_transaction )
+	{
+		struct outbound_transaction_resource *potr = container_of(resource, struct outbound_transaction_resource, resource);
+		*ppotr = potr;
+	}
+	return 0;
+}
+
 static int fw_device_op_release(struct inode *inode, struct file *file)
 {
 	struct client *client = file->private_data;
 	struct event *event, *next_event;
+	/* CRB3: we will be cancelling pending outbound transactions here
+   * to prevent the kernel-side lockup I'm seeing, so we need an outbound_transaction ptr
+	 */
+	struct outbound_transaction_resource *potr = NULL;
+	int ret = 0;
 
 	spin_lock_irq(&client->device->card->lock);
 	list_del(&client->phy_receiver_link);
@@ -1773,6 +1801,64 @@ static int fw_device_op_release(struct inode *inode, struct file *file)
 	client->in_shutdown = true;
 	spin_unlock_irq(&client->lock);
 
+	/* CRB4: cancel any remaining outbound transactions
+	 *
+	 * This is necessary to avoid a kernel-side lockup in the wait_event(client->tx_flush_wait), which will never return
+	 * for transactions that have been sent to a card that has since lost track of them.  This at least frees
+	 * kernel-side resources and allows the userland close(fd) to complete without error, which subsequently
+	 * allows rmmod() to succeed.
+	 */
+
+	do
+	{
+		/* CRB5: the great jugglement here is that fw_cancel_transaction requires a transaction to cancel, which
+		 * we will retrieve from client->resource_idr, requiring us to lock client->lock.
+		 *
+		 * However, the call to fw_cancel_transaction will find its way to complete_transaction(), which also
+		 * locks client->lock in order to remove the entry from client->resource_idr.
+		 *
+		 * So... we cannot just hold onto the lock through this entire process without significant
+		 * restructuring of complete_transaction() above, which I think would be messy.
+		 *
+		 * FORNOW: lock, grab, unlock, *then* cancel.  This opens the possibility of a race, but my read on this is presently:
+		 *          1 - cancelling a transaction that has been completed == -ENOENT (via check of packet->ack at ohci.c:2568)
+		 *          2 - completing a transaction that has been cancelled == NOOP (guarded by check of driver_data->packet at ohci.c:1459)
+		 * TODO: determine if there is a real race condition here and unrace it.
+		 */
+		potr = NULL;
+		spin_lock_irq(&client->lock);
+		idr_for_each(&client->resource_idr,get_next_pending_outbound_transaction, &potr);
+		spin_unlock_irq(&client->lock);
+		if(potr)
+		{
+			dev_notice(client->device->card->device,
+			           "Cancelling pending oubound transaction at %p (handle = %d)\n",
+			           potr,potr->resource.handle);
+
+			ret = fw_cancel_transaction(client->device->card, &(potr->transaction));
+			if(ret != 0 && ret != -ENOENT)
+			{
+				/* CRB6: I'm not sure what we should do here if fw_cancel fails: by inspection,
+				 * ohci_cancel_packet can only return 0 or -ENOENT, but if this changes or something
+				 * else bizzarre happens, potr may still live in the list, and we would loop
+				 * indefinitely, which would be bad...
+				 *
+				 * FORNOW: complain, break out of the loop, and let the pieces fall as they may, as this
+				 *         indicates probable API breakage behind fw_cancel_transaction
+				 * TODO:   consider direct removal from client->resource_idr here, or direct invocation of
+				 *         complete_transaction()
+				 */
+				dev_err(client->device->card->device,
+				        "FAILED to cancel pending outbound transaction at %p (handle = %d)\n",
+				        potr,potr->resource.handle);
+
+				potr = NULL;
+			} /* else success: potr will have been removed from client->resource_idr in complete_transaction()*/
+		} /* else no more pending transactions: nothing to do */
+	} while(potr);
+
+	/* CRB7: not sure if this is necessary at this point, given that we just cancelled everything.
+	 * I strongly suspect that tx_flush_wait and has_outbound_transactions are deprecated at this point */
 	wait_event(client->tx_flush_wait, !has_outbound_transactions(client));
 
 	idr_for_each(&client->resource_idr, shutdown_resource, client);


--=-KqjwnBDIPU94rZVidOmA
Content-Description: 
Content-Disposition: attachment; filename="core-cdev-cancel-transactions.diff"
Content-Type: text/x-patch; name="core-cdev-cancel-transactions.diff";
	charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 5d997a3..e8227e6 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -292,10 +292,15 @@ static void queue_event(struct client *client, struct event *event,
 	event->v[1].size = size1;
 
 	spin_lock_irqsave(&client->lock, flags);
-	if (client->in_shutdown)
-		kfree(event);
-	else
-		list_add_tail(&event->link, &client->event_list);
+
+    /* CRB: removed pre-emptive kfree here: this is an optimization and is not strictly
+     * necessary, as we iterate over client->event_list and free all items in the bottom
+     * of op_release, so at the very least we won't leak.  Furthermore, if we take it upon
+     * ourselves to cancel transactions in op_release, this could possibly free a transaction
+     * instance that we would otherwise pass into cancel_transaction
+     */
+
+	list_add_tail(&event->link, &client->event_list);
 	spin_unlock_irqrestore(&client->lock, flags);
 
 	wake_up_interruptible(&client->wait);
@@ -1749,10 +1754,33 @@ static int shutdown_resource(int id, void *p, void *data)
 	return 0;
 }
 
+/* CRB2: the IDR metaphor is super-new to me, so there is likely a way
+ * to do this more efficiently.  The goal is as named: I want the first
+ * entry on the IDR that is an outbound_transaction_resource
+ */
+static int get_next_pending_outbound_transaction(int id, void *p, void *data)
+{
+	struct client_resource *resource = p;
+	struct outbound_transaction_resource **ppotr = data;
+
+	if(*ppotr == NULL &&
+	   resource->release == release_transaction )
+	{
+		struct outbound_transaction_resource *potr = container_of(resource, struct outbound_transaction_resource, resource);
+		*ppotr = potr;
+	}
+	return 0;
+}
+
 static int fw_device_op_release(struct inode *inode, struct file *file)
 {
 	struct client *client = file->private_data;
 	struct event *event, *next_event;
+	/* CRB3: we will be cancelling pending outbound transactions here
+   * to prevent the kernel-side lockup I'm seeing, so we need an outbound_transaction ptr
+	 */
+	struct outbound_transaction_resource *potr = NULL;
+	int ret = 0;
 
 	spin_lock_irq(&client->device->card->lock);
 	list_del(&client->phy_receiver_link);
@@ -1773,6 +1801,64 @@ static int fw_device_op_release(struct inode *inode, struct file *file)
 	client->in_shutdown = true;
 	spin_unlock_irq(&client->lock);
 
+	/* CRB4: cancel any remaining outbound transactions
+	 *
+	 * This is necessary to avoid a kernel-side lockup in the wait_event(client->tx_flush_wait), which will never return
+	 * for transactions that have been sent to a card that has since lost track of them.  This at least frees
+	 * kernel-side resources and allows the userland close(fd) to complete without error, which subsequently
+	 * allows rmmod() to succeed.
+	 */
+
+	do
+	{
+		/* CRB5: the great jugglement here is that fw_cancel_transaction requires a transaction to cancel, which
+		 * we will retrieve from client->resource_idr, requiring us to lock client->lock.
+		 *
+		 * However, the call to fw_cancel_transaction will find its way to complete_transaction(), which also
+		 * locks client->lock in order to remove the entry from client->resource_idr.
+		 *
+		 * So... we cannot just hold onto the lock through this entire process without significant
+		 * restructuring of complete_transaction() above, which I think would be messy.
+		 *
+		 * FORNOW: lock, grab, unlock, *then* cancel.  This opens the possibility of a race, but my read on this is presently:
+		 *          1 - cancelling a transaction that has been completed == -ENOENT (via check of packet->ack at ohci.c:2568)
+		 *          2 - completing a transaction that has been cancelled == NOOP (guarded by check of driver_data->packet at ohci.c:1459)
+		 * TODO: determine if there is a real race condition here and unrace it.
+		 */
+		potr = NULL;
+		spin_lock_irq(&client->lock);
+		idr_for_each(&client->resource_idr,get_next_pending_outbound_transaction, &potr);
+		spin_unlock_irq(&client->lock);
+		if(potr)
+		{
+			dev_notice(client->device->card->device,
+			           "Cancelling pending oubound transaction at %p (handle = %d)\n",
+			           potr,potr->resource.handle);
+
+			ret = fw_cancel_transaction(client->device->card, &(potr->transaction));
+			if(ret != 0 && ret != -ENOENT)
+			{
+				/* CRB6: I'm not sure what we should do here if fw_cancel fails: by inspection,
+				 * ohci_cancel_packet can only return 0 or -ENOENT, but if this changes or something
+				 * else bizzarre happens, potr may still live in the list, and we would loop
+				 * indefinitely, which would be bad...
+				 *
+				 * FORNOW: complain, break out of the loop, and let the pieces fall as they may, as this
+				 *         indicates probable API breakage behind fw_cancel_transaction
+				 * TODO:   consider direct removal from client->resource_idr here, or direct invocation of
+				 *         complete_transaction()
+				 */
+				dev_err(client->device->card->device,
+				        "FAILED to cancel pending outbound transaction at %p (handle = %d)\n",
+				        potr,potr->resource.handle);
+
+				potr = NULL;
+			} /* else success: potr will have been removed from client->resource_idr in complete_transaction()*/
+		} /* else no more pending transactions: nothing to do */
+	} while(potr);
+
+	/* CRB7: not sure if this is necessary at this point, given that we just cancelled everything.
+	 * I strongly suspect that tx_flush_wait and has_outbound_transactions are deprecated at this point */
 	wait_event(client->tx_flush_wait, !has_outbound_transactions(client));
 
 	idr_for_each(&client->resource_idr, shutdown_resource, client);

--=-KqjwnBDIPU94rZVidOmA--




