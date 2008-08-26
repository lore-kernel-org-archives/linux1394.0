Subject: [PATCH 1/3] firewire: Add user-context callback mechanism to events
From: David Moore <dcm@MIT.EDU>
Date: Mon, 25 Aug 2008 21:40:16 -0700
Message-Id: <1219725616.9741.12.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

From: David Moore <dcm@acm.org>

This is part 1 in a series of patches that moves much of the work of
isochronous packet reception into user-context and does payload
consolidation of packets received in packet-per-buffer mode so that
there are no gaps between packets -- much like dual-buffer mode.

This patch adds a callback mechanism for the handling of events queued
up for read() by userspace.  Instead of merely copying a block of data
provided at queue-time, events can now provide a callback that will be
called from user context when the event is dequeued.  This allows
further work to be performed in user-context instead of the tasklet.  If
a particular event provides a callback, the callback is used in lieu of
the block copy.

Signed-off-by: David Moore <dcm@acm.org>
---
 drivers/firewire/fw-cdev.c |   38 +++++++++++++++++++++++++++++++-------
 1 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/drivers/firewire/fw-cdev.c b/drivers/firewire/fw-cdev.c
index 2e6d584..4b73043 100644
--- a/drivers/firewire/fw-cdev.c
+++ b/drivers/firewire/fw-cdev.c
@@ -50,8 +50,17 @@ struct client_resource {
  * the first field in the struct.
  */
 
+struct event;
+typedef int (*user_callback_t)(struct event *event,
+			       struct client *client,
+			       char __user *buffer,
+			       size_t count,
+			       void *user_data);
+
 struct event {
 	struct { void *data; size_t size; } v[2];
+	user_callback_t user_callback;
+	void *user_data;
 	struct list_head link;
 };
 
@@ -140,7 +149,8 @@ static int fw_device_op_open(struct inode *inode, struct file *file)
 }
 
 static void queue_event(struct client *client, struct event *event,
-			void *data0, size_t size0, void *data1, size_t size1)
+			void *data0, size_t size0, void *data1, size_t size1,
+			user_callback_t user_callback, void *user_data)
 {
 	unsigned long flags;
 
@@ -148,6 +158,8 @@ static void queue_event(struct client *client, struct event *event,
 	event->v[0].size = size0;
 	event->v[1].data = data1;
 	event->v[1].size = size1;
+	event->user_callback = user_callback;
+	event->user_data = user_data;
 
 	spin_lock_irqsave(&client->lock, flags);
 	list_add_tail(&event->link, &client->event_list);
@@ -164,6 +176,9 @@ dequeue_event(struct client *client, char __user *buffer, size_t count)
 	size_t size, total;
 	int i, retval;
 
+	if (!access_ok(VERIFY_WRITE, buffer, count))
+		return -EFAULT;
+
 	retval = wait_event_interruptible(client->wait,
 					  !list_empty(&client->event_list) ||
 					  fw_device_is_shutdown(client->device));
@@ -179,10 +194,16 @@ dequeue_event(struct client *client, char __user *buffer, size_t count)
 	list_del(&event->link);
 	spin_unlock_irqrestore(&client->lock, flags);
 
+	if (event->user_callback) {
+		retval = event->user_callback(event, client, buffer, count,
+				event->user_data);
+		goto out;
+	}
+
 	total = 0;
 	for (i = 0; i < ARRAY_SIZE(event->v) && total < count; i++) {
 		size = min(event->v[i].size, count - total);
-		if (copy_to_user(buffer + total, event->v[i].data, size)) {
+		if (__copy_to_user(buffer + total, event->v[i].data, size)) {
 			retval = -EFAULT;
 			goto out;
 		}
@@ -252,7 +273,8 @@ queue_bus_reset_event(struct client *client)
 	fill_bus_reset_event(&bus_reset->reset, client);
 
 	queue_event(client, &bus_reset->event,
-		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
+		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0,
+		    NULL, NULL);
 }
 
 void fw_device_cdev_update(struct fw_device *device)
@@ -392,10 +414,10 @@ complete_transaction(struct fw_card *card, int rcode,
 	 */
 	if (r->length <= sizeof(*r) - offsetof(typeof(*r), data))
 		queue_event(client, &response->event, r, sizeof(*r),
-			    r->data, r->length);
+			    r->data, r->length, NULL, NULL);
 	else
 		queue_event(client, &response->event, r, sizeof(*r) + r->length,
-			    NULL, 0);
+			    NULL, 0, NULL, NULL);
 }
 
 static int ioctl_send_request(struct client *client, void *buffer)
@@ -507,7 +529,8 @@ handle_request(struct fw_card *card, struct fw_request *r,
 	e->request.closure = handler->closure;
 
 	queue_event(client, &e->event,
-		    &e->request, sizeof(e->request), payload, length);
+		    &e->request, sizeof(e->request), payload, length,
+		    NULL, NULL);
 }
 
 static void
@@ -666,7 +689,8 @@ iso_callback(struct fw_iso_context *context, u32 cycle,
 	irq->interrupt.header_length = header_length;
 	memcpy(irq->interrupt.header, header, header_length);
 	queue_event(client, &irq->event, &irq->interrupt,
-		    sizeof(irq->interrupt) + header_length, NULL, 0);
+		    sizeof(irq->interrupt) + header_length, NULL, 0,
+		    NULL, NULL);
 }
 
 static int ioctl_create_iso_context(struct client *client, void *buffer)
-- 
1.5.5.1






