Date: Mon, 7 Jun 2010 17:32:06 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] GET_REQUEST_INFO ioctl
Message-ID: <20100607213205.GA1109@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This adds support for an ioctl to get additional information about an
incoming request from a remote device.  This also includes fixes for
the "responses get sent to the wrong card" bug that I posted about
earlier.  It still has no locking to prevent a card from being removed
while an incoming request is active on it.

Here's how to trigger the race.  Note that I haven't actually tried
this yet, because my laptop with a CardBus FireWire card is still
running an ancient kernel.
1: Have a machine with two firewire cards: one of which must be
PCMCIA/CardBus/ExpressCard/etc.
2: Have an application open the /dev/fw* entry for the non-CardBus/etc
firewire controller and allocate a memory region.
3: Have a remote device attached to the CardBus/etc send in a request
4: before the request times out, eject the CardBus card.
5: boom?

I tested this change locally with a modified fwhack, and confirmed
that it produces reasonable values.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

 drivers/firewire/core-cdev.c  |   50 ++++++++++++++++++++++++++++++++++++++++--
 include/linux/firewire-cdev.h |   29 ++++++++++++++++++++++++
 2 files changed, 77 insertions(+), 2 deletions(-)


--- old/include/linux/firewire-cdev.h	2010-06-07 12:31:34.000000000 -0400
+++ new/include/linux/firewire-cdev.h	2010-06-07 17:16:51.000000000 -0400
@@ -255,6 +255,7 @@
 
 /* available since kernel version 2.6.34 */
 #define FW_CDEV_IOC_GET_CYCLE_TIMER2   _IOWR('#', 0x14, struct fw_cdev_get_cycle_timer2)
+#define FW_CDEV_IOC_GET_REQUEST_INFO   _IOWR('#', 0x15, struct fw_cdev_get_request_info)
 
 /*
  * FW_CDEV_VERSION History
@@ -698,4 +699,32 @@
 	__u32 speed;
 };
 
+/**
+ * struct fw_cdev_get_request_info - get info about an incoming request
+ * @handle:	Handle of the request to get info on
+ * @source_card:	card that the request was received on
+ * @source_generation:	generation of the request on the source device
+ * @source_node_id:		node_id of the remote device
+ * @speed:	Speed the request was received at
+ * @destination_node_id:	node_id of the local node
+ *
+ * The %FW_CDEV_IOC_GET_REQUEST_INFO ioctl gets information about an
+ * incoming request that for which the client has received a
+ * %FW_CDEV_EVENT_REQUEST event but has not yet done a
+ * %%FW_CDEV_IOC_SEND_RESPONSE ioctl.  The auxiliary information returned here
+ * may be needed to perform additional communication with the remote device.
+ * (for example, if the incoming request was an FCP request), the client
+ * needs to do a SEND_REQUEST to the FCP_RESPONSE region on the remote
+ * device in order to respond.  It is the application's responsibility to
+ * open the appropriate /dev/fw* entry for the remote device.
+ */
+struct fw_cdev_get_request_info {
+	__u32 handle;
+	__u32 source_card;
+	__u32 source_generation;
+	__u32 source_node_id;
+	__u32 speed;
+	__u32 destination_node_id;
+};
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */
--- old/drivers/firewire/core-cdev.c	2010-06-07 14:56:00.000000000 -0400
+++ new/drivers/firewire/core-cdev.c	2010-06-07 16:59:41.000000000 -0400
@@ -110,6 +110,11 @@
 	struct fw_request *request;
 	void *data;
 	size_t length;
+	struct fw_card *card;
+	__u32 generation;
+	__u32 source_node_id;
+	__u32 speed;
+	__u32 destination_node_id;
 };
 
 struct descriptor_resource {
@@ -386,6 +391,7 @@
 	struct fw_cdev_allocate_iso_resource	allocate_iso_resource;
 	struct fw_cdev_send_stream_packet	send_stream_packet;
 	struct fw_cdev_get_cycle_timer2		get_cycle_timer2;
+	struct fw_cdev_get_request_info		get_request_info;
 };
 
 static int ioctl_get_info(struct client *client, union ioctl_arg *arg)
@@ -626,7 +632,7 @@
 	if (is_fcp_request(r->request))
 		kfree(r->data);
 	else
-		fw_send_response(client->device->card, r->request,
+		fw_send_response(r->card, r->request,
 				 RCODE_CONFLICT_ERROR);
 	kfree(r);
 }
@@ -651,6 +657,11 @@
 	r->request = request;
 	r->data    = payload;
 	r->length  = length;
+	r->card    = card;
+	r->generation = generation;
+	r->source_node_id = source;
+	r->destination_node_id = destination;
+	r->speed = speed;
 
 	if (is_fcp_request(request)) {
 		/*
@@ -764,7 +775,7 @@
 		kfree(r->request);
 		goto out;
 	}
-	fw_send_response(client->device->card, r->request, a->rcode);
+	fw_send_response(r->card, r->request, a->rcode);
  out:
 	kfree(r);
 
@@ -1323,6 +1334,40 @@
 	return init_request(client, &request, dest, a->speed);
 }
 
+static int ioctl_get_request_info(struct client *client, union ioctl_arg *arg)
+{
+	struct fw_cdev_get_request_info *a = &arg->get_request_info;
+	struct client_resource *resource;
+	struct inbound_transaction_resource *r;
+	int ret = 0;
+
+	/*
+	 * We can't call release_client_resource() here, so duplicate some
+	 * of its logic
+	 */
+	spin_lock_irq(&client->lock);
+	if (client->in_shutdown)
+		resource = NULL;
+	else
+		resource = idr_find(&client->resource_idr, a->handle);
+
+	if (!(resource && resource->release == release_request)) {
+		ret = -EINVAL;
+		goto done;
+	}
+	r = container_of(resource, struct inbound_transaction_resource,
+			 resource);
+	a->source_card = r->card->index;
+	a->source_generation = r->generation;
+	a->source_node_id = r->source_node_id;
+	a->speed = r->speed;
+	a->destination_node_id = r->destination_node_id;
+ done:
+	spin_unlock_irq(&client->lock);
+	return ret;
+}
+
+
 static int (* const ioctl_handlers[])(struct client *, union ioctl_arg *) = {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -1345,6 +1390,7 @@
 	ioctl_send_broadcast_request,
 	ioctl_send_stream_packet,
 	ioctl_get_cycle_timer2,
+	ioctl_get_request_info,
 };
 
 static int dispatch_ioctl(struct client *client,



