Date: Mon, 24 Nov 2008 11:37:28 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] firewire: us an idr rather than a linked list for resources
Message-ID: <20081124163728.GA5826@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 fw-cdev.c |  126 +++++++++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 89 insertions(+), 37 deletions(-)

---
The current code uses a linked list and a counter for storing
resources and the corresponding handle numbers.  By changing to an idr
we can be safe from counter wrap-around giving two resources the same
handle.

As mentioned in the comments, there is a theoretical problem with this
code if someone manages to allocate 2^31 resources on a 32-bit
machine, or 2^32+1 resources on a 64+-bit machine.  Since the
linked-list implementation would have become unusably slow long before
then, this is not a practical problem.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr linux-for-next/drivers/firewire/fw-cdev.c linux-idr-resources/drivers/firewire/fw-cdev.c
--- linux-for-next/drivers/firewire/fw-cdev.c	2008-10-16 11:37:28.000000000 -0400
+++ linux-idr-resources/drivers/firewire/fw-cdev.c	2008-11-24 11:26:30.000000000 -0500
@@ -41,10 +41,20 @@
 #include "fw-device.h"
 
 struct client;
+struct client_resource;
+/* This code is just too hard to read without this typedef */
+typedef void(*client_resource_releaser)(struct client *,
+					struct client_resource *);
 struct client_resource {
-	struct list_head link;
-	void (*release)(struct client *client, struct client_resource *r);
-	u32 handle;
+	client_resource_releaser release;
+	/*
+	 * FIXME:
+	 * Note that while idr uses an int, the abi uses a u32, which will
+	 * cause problems as soon as someone manages to allocate more than
+	 * 2^31 resources on a 32-bit machine, or more than 2^32 resources
+	 * on a machine with ints larger than 32 bits.
+	 */
+	int handle;
 };
 
 /*
@@ -79,8 +89,8 @@ struct client {
 	u32 version;
 	struct fw_device *device;
 	spinlock_t lock;
-	u32 resource_handle;
-	struct list_head resource_list;
+	u32 max_handle;
+	struct idr resources;
 	struct list_head event_list;
 	wait_queue_head_t wait;
 	u64 bus_reset_closure;
@@ -127,7 +137,7 @@ static int fw_device_op_open(struct inod
 
 	client->device = device;
 	INIT_LIST_HEAD(&client->event_list);
-	INIT_LIST_HEAD(&client->resource_list);
+	idr_init(&client->resources);
 	spin_lock_init(&client->lock);
 	init_waitqueue_head(&client->wait);
 
@@ -310,34 +320,39 @@ static int ioctl_get_info(struct client 
 	return 0;
 }
 
-static void
-add_client_resource(struct client *client, struct client_resource *resource)
+static int
+add_client_resource(struct client *client, struct client_resource *resource,
+		    gfp_t mode)
 {
 	unsigned long flags;
+	int added;
 
+	added = idr_pre_get(&client->resources, mode);
+	if (added == 0)
+		return -ENOMEM;
 	spin_lock_irqsave(&client->lock, flags);
-	list_add_tail(&resource->link, &client->resource_list);
-	resource->handle = client->resource_handle++;
+	added = idr_get_new(&client->resources, resource, &resource->handle);
 	spin_unlock_irqrestore(&client->lock, flags);
+	if (added >= 0 && resource->handle > client->max_handle)
+		client->max_handle = resource->handle;
+	return added < 0 ? -ENOMEM : 0;
 }
 
 static int
 release_client_resource(struct client *client, u32 handle,
+			client_resource_releaser release,
 			struct client_resource **resource)
 {
 	struct client_resource *r;
 	unsigned long flags;
 
 	spin_lock_irqsave(&client->lock, flags);
-	list_for_each_entry(r, &client->resource_list, link) {
-		if (r->handle == handle) {
-			list_del(&r->link);
-			break;
-		}
-	}
+	r = idr_find(&client->resources, handle);
+	if (r && r->release == release)
+		idr_remove(&client->resources, handle);
 	spin_unlock_irqrestore(&client->lock, flags);
 
-	if (&r->link == &client->resource_list)
+	if (r == NULL || r->release != release)
 		return -EINVAL;
 
 	if (resource)
@@ -372,7 +387,7 @@ complete_transaction(struct fw_card *car
 		memcpy(r->data, payload, r->length);
 
 	spin_lock_irqsave(&client->lock, flags);
-	list_del(&response->resource.link);
+	idr_remove(&client->resources, response->resource.handle);
 	spin_unlock_irqrestore(&client->lock, flags);
 
 	r->type   = FW_CDEV_EVENT_RESPONSE;
@@ -398,6 +413,7 @@ static int ioctl_send_request(struct cli
 	struct fw_device *device = client->device;
 	struct fw_cdev_send_request *request = buffer;
 	struct response *response;
+	int added;
 
 	/* What is the biggest size we'll accept, really? */
 	if (request->length > 4096)
@@ -419,7 +435,11 @@ static int ioctl_send_request(struct cli
 	}
 
 	response->resource.release = release_transaction;
-	add_client_resource(client, &response->resource);
+	added = add_client_resource(client, &response->resource, GFP_KERNEL);
+	if (added < 0) {
+		kfree(response);
+		return added;
+	}
 
 	fw_send_request(device->card, &response->transaction,
 			request->tcode & 0x1f,
@@ -477,22 +497,21 @@ handle_request(struct fw_card *card, str
 	struct request *request;
 	struct request_event *e;
 	struct client *client = handler->client;
+	int added;
 
 	request = kmalloc(sizeof(*request), GFP_ATOMIC);
 	e = kmalloc(sizeof(*e), GFP_ATOMIC);
-	if (request == NULL || e == NULL) {
-		kfree(request);
-		kfree(e);
-		fw_send_response(card, r, RCODE_CONFLICT_ERROR);
-		return;
-	}
+	if (request == NULL || e == NULL)
+		goto failed;
 
 	request->request = r;
 	request->data    = payload;
 	request->length  = length;
 
 	request->resource.release = release_request;
-	add_client_resource(client, &request->resource);
+	added = add_client_resource(client, &request->resource, GFP_ATOMIC);
+	if (added < 0)
+		goto failed;
 
 	e->request.type    = FW_CDEV_EVENT_REQUEST;
 	e->request.tcode   = tcode;
@@ -503,6 +522,12 @@ handle_request(struct fw_card *card, str
 
 	queue_event(client, &e->event,
 		    &e->request, sizeof(e->request), payload, length);
+	return;
+
+ failed:
+	kfree(request);
+	kfree(e);
+	fw_send_response(card, r, RCODE_CONFLICT_ERROR);
 }
 
 static void
@@ -521,6 +546,7 @@ static int ioctl_allocate(struct client 
 	struct fw_cdev_allocate *request = buffer;
 	struct address_handler *handler;
 	struct fw_address_region region;
+	int added;
 
 	handler = kmalloc(sizeof(*handler), GFP_KERNEL);
 	if (handler == NULL)
@@ -540,7 +566,11 @@ static int ioctl_allocate(struct client 
 	}
 
 	handler->resource.release = release_address_handler;
-	add_client_resource(client, &handler->resource);
+	added = add_client_resource(client, &handler->resource, GFP_KERNEL);
+	if (added < 0) {
+		release_address_handler(client, &handler->resource);
+		return added;
+	}
 	request->handle = handler->resource.handle;
 
 	return 0;
@@ -550,7 +580,8 @@ static int ioctl_deallocate(struct clien
 {
 	struct fw_cdev_deallocate *request = buffer;
 
-	return release_client_resource(client, request->handle, NULL);
+	return release_client_resource(client, request->handle,
+				       release_address_handler, NULL);
 }
 
 static int ioctl_send_response(struct client *client, void *buffer)
@@ -559,7 +590,8 @@ static int ioctl_send_response(struct cl
 	struct client_resource *resource;
 	struct request *r;
 
-	if (release_client_resource(client, request->handle, &resource) < 0)
+	if (release_client_resource(client, request->handle,
+				    release_transaction, &resource) < 0)
 		return -EINVAL;
 	r = container_of(resource, struct request, resource);
 	if (request->length < r->length)
@@ -631,7 +663,12 @@ static int ioctl_add_descriptor(struct c
 	}
 
 	descriptor->resource.release = release_descriptor;
-	add_client_resource(client, &descriptor->resource);
+	retval = add_client_resource(client, &descriptor->resource, GFP_KERNEL);
+	if (retval < 0) {
+		fw_core_remove_descriptor(&descriptor->d);
+		kfree(descriptor);
+		return retval;
+	}
 	request->handle = descriptor->resource.handle;
 
 	return 0;
@@ -641,7 +678,8 @@ static int ioctl_remove_descriptor(struc
 {
 	struct fw_cdev_remove_descriptor *request = buffer;
 
-	return release_client_resource(client, request->handle, NULL);
+	return release_client_resource(client, request->handle,
+				       release_descriptor, NULL);
 }
 
 static void
@@ -984,7 +1022,9 @@ static int fw_device_op_release(struct i
 {
 	struct client *client = file->private_data;
 	struct event *e, *next_e;
-	struct client_resource *r, *next_r;
+	struct fw_device *device = client->device;
+	u32 handle;
+	struct client_resource *r;
 
 	if (client->buffer.pages)
 		fw_iso_buffer_destroy(&client->buffer, client->device->card);
@@ -992,8 +1032,20 @@ static int fw_device_op_release(struct i
 	if (client->iso_context)
 		fw_iso_context_destroy(client->iso_context);
 
-	list_for_each_entry_safe(r, next_r, &client->resource_list, link)
-		r->release(client, r);
+	/*
+	 * We can't use idr_for_each here because the release function
+	 * may free the handle on us, which isn't allowed during an idr_for_each
+	 * call.  So fake it with a loop.
+	 * FIXME: this will hang if 2^32 handles are allocated.
+	 */
+	handle = 0;
+	do {
+		r = idr_find(&client->resources, handle);
+		if (r)
+			r->release(client, r);
+		handle++;
+	} while (handle <= client->max_handle);
+	idr_destroy(&client->resources);
 
 	/*
 	 * FIXME: We should wait for the async tasklets to stop
@@ -1003,11 +1055,11 @@ static int fw_device_op_release(struct i
 	list_for_each_entry_safe(e, next_e, &client->event_list, link)
 		kfree(e);
 
-	mutex_lock(&client->device->client_list_mutex);
+	mutex_lock(&device->client_list_mutex);
 	list_del(&client->link);
-	mutex_unlock(&client->device->client_list_mutex);
+	mutex_unlock(&device->client_list_mutex);
 
-	fw_device_put(client->device);
+	fw_device_put(device);
 	kfree(client);
 
 	return 0;



