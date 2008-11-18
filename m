Date: Tue, 18 Nov 2008 11:41:27 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [Patch V4] Add ISO resource management support
Message-ID: <20081118164127.GA15768@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 drivers/firewire/fw-cdev.c        |  335 +++++++++++++++++---
 drivers/firewire/fw-iso.c         |  633 ++++++++++++++++++++++++++++++++++++++
 drivers/firewire/fw-transaction.h |   21 +
 include/linux/firewire-cdev.h     |   76 ++++
 4 files changed, 1022 insertions(+), 43 deletions(-)

Unlike previous versions, this one contains no broadcast channel
manipulation code.  That will have to be added in a separate patch.

---

This implements two new ioctl, to allocate and free resources (ISO
channels and bandwidth) on the IRM.

This also changes how resources are stored in fw-cdev.c from a linked
list to an idr, and ensures that when freeing a resource, it is of the
correct type.  So resource numbers cannot be made to conflict by
wrapping them, also userspace can no longer free a pending transaction
by guessing its resource number.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr linux-for-next/include/linux/firewire-cdev.h linux-resource-4/include/linux/firewire-cdev.h
--- linux-for-next/include/linux/firewire-cdev.h	2008-10-07 11:25:19.000000000 -0400
+++ linux-resource-4/include/linux/firewire-cdev.h	2008-11-18 11:22:15.000000000 -0500
@@ -29,6 +29,8 @@
 #define FW_CDEV_EVENT_RESPONSE		0x01
 #define FW_CDEV_EVENT_REQUEST		0x02
 #define FW_CDEV_EVENT_ISO_INTERRUPT	0x03
+#define FW_CDEV_EVENT_ISO_RESOURCE_AVAILABLE	0x04
+#define FW_CDEV_EVENT_ISO_RESOURCE_UNAVAILABLE	0x05
 
 /**
  * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
@@ -147,12 +149,42 @@ struct fw_cdev_event_iso_interrupt {
 };
 
 /**
+ * struct fw_cdev_event_iso_resource status - Sent when the status of an ISO resource changes.
+ * @closure:	See &fw_cdev_event_common;
+ *		This is the closure that was passed in to the %FW_CDEV_ALLOCATE_ISO_RESOURCE
+ *		call that created this ISO resource.
+ * @type:	See &fw_cdev_event_common; either
+ *		%FW_CDEV_EVENT_ISO_RESOURCE_AVAILABLE
+ *		or %FW_CDEV_EVENT_ISO_RESOURCE_UNAVAILABLE
+ * @handle:	The handle of the ISO resource that is now available or now
+ *		unavailable.
+ * @channels:	A bitmask showing which channel (of the ones in the original
+ *		%FW_CDEV_ALLOCATE_ISO_RESOURCE request) is now available or
+ *		not.
+ * @bandwidth:	The bandwidth that is now available or not.
+ *
+ * This event is sent when the device has either successfully allocated
+ * an ISO resource after a bus reset event or a %FW_CDEV_ALLOCATE_ISO_RESOURCE
+ * ioctl, or when the device has failed to allocate an ISO resource.
+ *
+ */
+struct fw_cdev_event_iso_resource_status {
+	__u64 closure;
+	__u32 type;
+	__u32 handle;
+	__u64 channels;
+	__u32 bandwidth;
+};
+
+/**
  * union fw_cdev_event - Convenience union of fw_cdev_event_ types
  * @common:        Valid for all types
  * @bus_reset:     Valid if @common.type == %FW_CDEV_EVENT_BUS_RESET
  * @response:      Valid if @common.type == %FW_CDEV_EVENT_RESPONSE
  * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
  * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
+ * @iso_resource_status Valid if @common.type == %FW_CDEV_EVENT_ISO_RESOURCE_AVAILABLE
+ *		   or %FW_CDEV_EVENT_ISO_RESOURCE_UNAVAILABLE
  *
  * Convenience union for userspace use.  Events could be read(2) into an
  * appropriately aligned char buffer and then cast to this union for further
@@ -168,6 +200,7 @@ union fw_cdev_event {
 	struct fw_cdev_event_response response;
 	struct fw_cdev_event_request request;
 	struct fw_cdev_event_iso_interrupt iso_interrupt;
+	struct fw_cdev_event_iso_resource_status iso_resource_status;
 };
 
 #define FW_CDEV_IOC_GET_INFO		_IOWR('#', 0x00, struct fw_cdev_get_info)
@@ -185,6 +218,9 @@ union fw_cdev_event {
 #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)
 #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
 
+#define FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE	_IOW('#', 0x0e, struct fw_cdev_iso_resource_request)
+#define FW_CDEV_IOC_FREE_ISO_RESOURCE	_IOW('#', 0x0f, struct fw_cdev_iso_resource_handle)
+
 /* FW_CDEV_VERSION History
  *
  * 1	Feb 18, 2007:  Initial version.
@@ -479,4 +515,44 @@ struct fw_cdev_get_cycle_timer {
 	__u32 cycle_timer;
 };
 
+#define FW_ISO_RESOURCE_REALLOCATE_AFTER_BUS_RESET	0x01
+
+/**
+ * struct fw_cdev_iso_resource_request - attempt to allocate an ISO resource
+ * @closure:	Closure to pass back in ISO resource status events about this
+ *		ISO resource.
+ * @channels:	Bitmask of channels that may be allocated for this ISO resource,
+ *		where 1<<(63-channel_number) is set for each applicable channel.
+ *		Only one of the requested channels will be allocated.
+ *		This is 0 if only bandwidth is being allocated.
+ * @bandwidth:	Bandwidth to allocate for this ISO resource, in IEE1394 bandwidth
+ *		units.  This is 0 if only an ISO channel is being allocated.
+ * @flags:	0 or %FW_ISO_RESOURCE_REALLOCATE_AFTER_BUS_RESET
+ *		If 0, the ISO resource will be automatically freed by a bus reset.
+ *		Other flags may also be defined in the future.
+ *
+ * The %FW_CDEV_ALLOCATE_ISO_RESOURCE ioctl requests that an ISO resource (some
+ * amount of bandwidth and/or an ISO channel) be allocated on the device's
+ * Isochronous Resource Manager.  The resource will be automatically freed when
+ * the device is closed.
+ */
+struct fw_cdev_iso_resource_request {
+	__u64 closure;
+	__u64 channels;
+	__u32 bandwidth;
+	__u32 flags;
+};
+
+/**
+ * struct fw_cdev_iso_resource_handle - pass an iso resource handle to %FW_CDEV_FREE_ISO_RESOURCE
+ * @handle:	The resource which is being freed or queried.
+ *
+ * The %FW_CDEV_FREE_ISO_RESOURCE ioctl frees a resource allocated by
+ * %FW_CDEV_ALLOCATE_ISO_RESOURCE.
+ */
+
+struct fw_cdev_iso_resource_handle {
+	__u32 handle;
+};
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */
diff -upr linux-for-next/drivers/firewire/fw-cdev.c linux-resource-4/drivers/firewire/fw-cdev.c
--- linux-for-next/drivers/firewire/fw-cdev.c	2008-10-16 11:37:28.000000000 -0400
+++ linux-resource-4/drivers/firewire/fw-cdev.c	2008-11-10 17:03:39.000000000 -0500
@@ -41,10 +41,29 @@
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
+};
+
+struct client_iso_resource {
+	struct client_resource resource;
+	struct client *client;
+	void (*on_bus_reset)(struct client_iso_resource *);
+	u64 closure;
+	struct fw_iso_resource iso_resource;
+	struct completion deallocation_done;
 };
 
 /*
@@ -75,12 +94,17 @@ struct iso_interrupt {
 	struct fw_cdev_event_iso_interrupt interrupt;
 };
 
+struct iso_resource_status {
+	struct event event;
+	struct fw_cdev_event_iso_resource_status status;
+};
+
 struct client {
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
@@ -127,7 +151,7 @@ static int fw_device_op_open(struct inod
 
 	client->device = device;
 	INIT_LIST_HEAD(&client->event_list);
-	INIT_LIST_HEAD(&client->resource_list);
+	idr_init(&client->resources);
 	spin_lock_init(&client->lock);
 	init_waitqueue_head(&client->wait);
 
@@ -240,9 +264,80 @@ for_each_client(struct fw_device *device
 }
 
 static void
-queue_bus_reset_event(struct client *client)
+iso_resource_release_and_flag_callback(struct fw_iso_resource *r, int status)
+{
+	struct client_iso_resource *c;
+
+	c = container_of(r, struct client_iso_resource, iso_resource);
+	complete(&c->deallocation_done);
+}
+
+static void
+release_iso_resource_and_flag(struct client *client,
+			      struct client_resource *resource)
+{
+	struct client_iso_resource *c;
+	int freed;
+
+	c = container_of(resource, struct client_iso_resource, resource);
+	init_completion(&c->deallocation_done);
+	freed = fw_free_iso_resource(&c->iso_resource,
+				     iso_resource_release_and_flag_callback);
+	if (freed < 0)
+		fw_error("Failed to free iso resource\n");
+	else
+		wait_for_completion(&c->deallocation_done);
+}
+
+static void
+iso_resource_release_callback(struct fw_iso_resource *r, int status)
+{
+	struct client_iso_resource *c;
+	struct iso_resource_status *e;
+	struct client *client;
+
+	c = container_of(r, struct client_iso_resource, iso_resource);
+
+	client = c->client;
+	e = kmalloc(sizeof(*e), GFP_KERNEL);
+	if (e) {
+		e->status.closure = c->closure;
+		e->status.type = FW_CDEV_EVENT_ISO_RESOURCE_UNAVAILABLE;
+		e->status.handle = c->resource.handle;
+		/* detect u32 overflow? */
+		BUG_ON(e->status.handle != c->resource.handle);
+		e->status.channels = c->iso_resource.channels;
+		e->status.bandwidth = c->iso_resource.bandwidth;
+		queue_event(client, &e->event, &e->status, sizeof(e->status),
+			    NULL, 0);
+	} else {
+		fw_error("Failed to allocate ISO resource loss event\n");
+	}
+	kfree(c);
+}
+
+static void
+release_iso_resource(struct client *client, struct client_resource *resource)
+{
+	struct client_iso_resource *c;
+	int freed;
+
+	c = container_of(resource, struct client_iso_resource, resource);
+	freed = fw_free_iso_resource(&c->iso_resource,
+				     iso_resource_release_callback);
+	if (freed < 0) {
+		fw_error("Failed to free iso resource\n");
+		iso_resource_release_callback(&c->iso_resource, -1);
+	}
+}
+
+static void
+client_device_bus_reset(struct client *client)
 {
 	struct bus_reset *bus_reset;
+	u32 handle;
+	struct client_resource *r;
+	struct client_iso_resource *c;
 
 	bus_reset = kzalloc(sizeof(*bus_reset), GFP_KERNEL);
 	if (bus_reset == NULL) {
@@ -254,11 +349,28 @@ queue_bus_reset_event(struct client *cli
 
 	queue_event(client, &bus_reset->event,
 		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
+
+	/*
+	 * We can't use idr_for_each here because the on_bus_reset function
+	 * may free the handle on us, which isn't allowed during an idr_for_each
+	 * call.  So fake it with a loop.
+	 * FIXME: this will hang if 2^32 handles are allocated.
+	 */
+	handle = 0;
+	do {
+		r = idr_find(&client->resources, handle);
+		if (r && r->release == release_iso_resource) {
+			c = container_of(r, struct client_iso_resource,
+					 resource);
+			c->on_bus_reset(c);
+		}
+		handle++;
+	} while (handle <= client->max_handle);
 }
 
 void fw_device_cdev_update(struct fw_device *device)
 {
-	for_each_client(device, queue_bus_reset_event);
+	for_each_client(device, client_device_bus_reset);
 }
 
 static void wake_up_client(struct client *client)
@@ -310,34 +422,39 @@ static int ioctl_get_info(struct client 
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
-release_client_resource(struct client *client, u32 handle,
-			struct client_resource **resource)
+release_client_resource(struct client *client,
+				u32 handle, client_resource_releaser release,
+				struct client_resource **resource)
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
@@ -372,7 +489,7 @@ complete_transaction(struct fw_card *car
 		memcpy(r->data, payload, r->length);
 
 	spin_lock_irqsave(&client->lock, flags);
-	list_del(&response->resource.link);
+	idr_remove(&client->resources, response->resource.handle);
 	spin_unlock_irqrestore(&client->lock, flags);
 
 	r->type   = FW_CDEV_EVENT_RESPONSE;
@@ -398,6 +515,7 @@ static int ioctl_send_request(struct cli
 	struct fw_device *device = client->device;
 	struct fw_cdev_send_request *request = buffer;
 	struct response *response;
+	int added;
 
 	/* What is the biggest size we'll accept, really? */
 	if (request->length > 4096)
@@ -419,7 +537,11 @@ static int ioctl_send_request(struct cli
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
@@ -477,23 +599,21 @@ handle_request(struct fw_card *card, str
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
-
+	added = add_client_resource(client, &request->resource, GFP_ATOMIC);
+	if (added < 0)
+		goto failed;
 	e->request.type    = FW_CDEV_EVENT_REQUEST;
 	e->request.tcode   = tcode;
 	e->request.offset  = offset;
@@ -503,6 +623,13 @@ handle_request(struct fw_card *card, str
 
 	queue_event(client, &e->event,
 		    &e->request, sizeof(e->request), payload, length);
+	return;
+
+ failed:
+	kfree(request);
+	kfree(e);
+	fw_send_response(card, r, RCODE_CONFLICT_ERROR);
+	return;
 }
 
 static void
@@ -521,6 +648,7 @@ static int ioctl_allocate(struct client 
 	struct fw_cdev_allocate *request = buffer;
 	struct address_handler *handler;
 	struct fw_address_region region;
+	int added;
 
 	handler = kmalloc(sizeof(*handler), GFP_KERNEL);
 	if (handler == NULL)
@@ -540,7 +668,11 @@ static int ioctl_allocate(struct client 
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
@@ -550,7 +682,8 @@ static int ioctl_deallocate(struct clien
 {
 	struct fw_cdev_deallocate *request = buffer;
 
-	return release_client_resource(client, request->handle, NULL);
+	return release_client_resource(client, request->handle,
+				       release_address_handler, NULL);
 }
 
 static int ioctl_send_response(struct client *client, void *buffer)
@@ -559,7 +692,8 @@ static int ioctl_send_response(struct cl
 	struct client_resource *resource;
 	struct request *r;
 
-	if (release_client_resource(client, request->handle, &resource) < 0)
+	if (release_client_resource(client, request->handle,
+				    release_transaction, &resource) < 0)
 		return -EINVAL;
 	r = container_of(resource, struct request, resource);
 	if (request->length < r->length)
@@ -631,7 +765,12 @@ static int ioctl_add_descriptor(struct c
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
@@ -641,7 +780,8 @@ static int ioctl_remove_descriptor(struc
 {
 	struct fw_cdev_remove_descriptor *request = buffer;
 
-	return release_client_resource(client, request->handle, NULL);
+	return release_client_resource(client, request->handle,
+				       release_descriptor, NULL);
 }
 
 static void
@@ -866,6 +1006,94 @@ static int ioctl_get_cycle_timer(struct 
 	return 0;
 }
 
+static void
+iso_resource_allocate_callback(struct fw_iso_resource *r, int status)
+{
+	struct client_iso_resource *c;
+	struct iso_resource_status *e;
+
+	c = container_of(r, struct client_iso_resource, iso_resource);
+	if (status >= 0 && c->resource.handle == ~0) {
+		c->resource.release = release_iso_resource;
+		status = add_client_resource(c->client, &c->resource,
+					     GFP_ATOMIC);
+		if (status < 0)
+			fw_error("Failed to add client ISO resource\n");
+	}
+	e = kmalloc(sizeof(*e), GFP_ATOMIC);
+	if (e) {
+		e->status.closure = c->closure;
+		if (status < 0)
+			e->status.type = FW_CDEV_EVENT_ISO_RESOURCE_UNAVAILABLE;
+		else
+			e->status.type = FW_CDEV_EVENT_ISO_RESOURCE_AVAILABLE;
+		e->status.handle = c->resource.handle;
+		e->status.channels = c->iso_resource.channels;
+		e->status.bandwidth = c->iso_resource.bandwidth;
+		queue_event(c->client, &e->event, &e->status, sizeof(e->status),
+			    NULL, 0);
+	} else
+		fw_error("Failed to allocate ISO resource transition event\n");
+	if (status < 0)
+		kfree(c);
+}
+
+static void
+free_iso_resource(struct client_iso_resource *c)
+{
+	release_client_resource(c->client, c->resource.handle,
+				release_iso_resource, NULL);
+}
+
+static void
+reallocate_iso_resource(struct client_iso_resource *c)
+{
+	fw_allocate_iso_resource(&c->iso_resource,
+				 iso_resource_allocate_callback);
+}
+
+static int
+ioctl_allocate_iso_resource(struct client *client, void *buffer)
+{
+	int retval = -ENOMEM;
+	struct fw_cdev_iso_resource_request *request = buffer;
+	struct client_iso_resource *c;
+
+	c = kzalloc(sizeof(*c), GFP_KERNEL);
+	if (c == NULL)
+		return retval;
+	c->client = client;
+	if (request->flags & FW_ISO_RESOURCE_REALLOCATE_AFTER_BUS_RESET)
+		c->on_bus_reset = reallocate_iso_resource;
+	else
+		c->on_bus_reset = free_iso_resource;
+	c->closure = request->closure;
+
+	c->iso_resource.device = client->device;
+	c->iso_resource.channels = request->channels;
+	c->iso_resource.bandwidth = request->bandwidth;
+	c->resource.handle = ~0;
+	retval = fw_allocate_iso_resource(&c->iso_resource,
+					  iso_resource_allocate_callback);
+	if (retval < 0)
+		kfree(c);
+	return retval;
+}
+
+static int
+ioctl_free_iso_resource(struct client *client, void *buffer)
+{
+	struct fw_cdev_iso_resource_handle *request = buffer;
+
+	return release_client_resource(client, request->handle,
+				       release_iso_resource, NULL);
+}
+
+static int ioctl_unused(struct client *client, void *buffer)
+{
+	return -EINVAL;
+}
+
 static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -880,6 +1108,9 @@ static int (* const ioctl_handlers[])(st
 	ioctl_start_iso,
 	ioctl_stop_iso,
 	ioctl_get_cycle_timer,
+	ioctl_unused, /* Avoid stomping on the broadcast-request entry */
+	ioctl_allocate_iso_resource,
+	ioctl_free_iso_resource,
 };
 
 static int
@@ -984,16 +1215,34 @@ static int fw_device_op_release(struct i
 {
 	struct client *client = file->private_data;
 	struct event *e, *next_e;
-	struct client_resource *r, *next_r;
+	struct fw_device *device = client->device;
+	u32 handle;
+	struct client_resource *r;
 
 	if (client->buffer.pages)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
+		fw_iso_buffer_destroy(&client->buffer, device->card);
 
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
+		if (r) {
+			if (r->release == release_iso_resource)
+				release_iso_resource_and_flag(client, r);
+			else
+				r->release(client, r);
+		}
+		handle++;
+	} while (handle <= client->max_handle);
+	idr_destroy(&client->resources);
 
 	/*
 	 * FIXME: We should wait for the async tasklets to stop
@@ -1003,11 +1252,11 @@ static int fw_device_op_release(struct i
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
diff -upr linux-for-next/drivers/firewire/fw-iso.c linux-resource-4/drivers/firewire/fw-iso.c
--- linux-for-next/drivers/firewire/fw-iso.c	2008-10-07 13:43:45.000000000 -0400
+++ linux-resource-4/drivers/firewire/fw-iso.c	2008-11-10 17:22:34.000000000 -0500
@@ -28,6 +28,32 @@
 #include "fw-topology.h"
 #include "fw-device.h"
 
+/*
+ * Maybe this should be in firewire-constants.h
+ * It's a global constant defined in the firewire specifications.
+ */
+#define MAXIMUM_BANDWIDTH               4915
+
+#define HI_CHANNELS 0xFFFFFFFF00000000ULL
+#define LO_CHANNELS 0x00000000FFFFFFFFULL
+
+#define DEFAULT_RETRIES 2
+
+struct iso_resource_request {
+	struct fw_transaction transaction;
+	u32 generation;
+	u32 got_data;
+	u32 node_id;
+	u32 max_speed;
+	u32 retries;
+	__be32 lock_data[2];
+	struct completion done;
+	struct fw_iso_resource *resource;
+	void (*callback)(struct fw_iso_resource *, int);
+	u64 trying_channel;
+};
+
+
 int
 fw_iso_buffer_init(struct fw_iso_buffer *buffer, struct fw_card *card,
 		   int page_count, enum dma_data_direction direction)
@@ -156,3 +182,610 @@ fw_iso_context_stop(struct fw_iso_contex
 {
 	return ctx->card->driver->stop_iso(ctx);
 }
+
+/* ------------------------------------------------------------------ */
+/* code to handle ISO resource management on the IRM */
+
+static void
+unroll_bandwidth_callback(struct fw_card *card, int rcode, void *payload,
+			   size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u32 bandwidth;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("unroll_bandwidth call failed (%x %x)\n",
+			 rcode, length);
+		(*a->callback)(a->resource, -3);
+		kfree(a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		(*a->callback)(a->resource, -3);
+		kfree(a);
+		return;
+	}
+	a->lock_data[0] = lout;
+	bandwidth = be32_to_cpu(lout);
+	if (bandwidth + a->resource->bandwidth > MAXIMUM_BANDWIDTH)
+		a->lock_data[1] = cpu_to_be32(MAXIMUM_BANDWIDTH);
+	else
+		a->lock_data[1] = cpu_to_be32(bandwidth+a->resource->bandwidth);
+	a->retries = DEFAULT_RETRIES;
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			 a->node_id, a->generation, a->max_speed,
+			 CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
+			 &a->lock_data[0], 8, unroll_bandwidth_callback, a);
+}
+
+/*
+ * Bandwidth allocation succeeded, but channel allocation failed.
+ * Free up the allocated bandwidth and fail the operation
+ */
+static void
+unroll_bandwidth(struct fw_card *card, struct iso_resource_request *a)
+{
+	if (a->resource->bandwidth == 0) {
+		(*a->callback)(a->resource, -3);
+		kfree(a);
+		return;
+	}
+	a->lock_data[0] = cpu_to_be32(0);
+	a->lock_data[1] = cpu_to_be32(a->resource->bandwidth);
+	a->retries = DEFAULT_RETRIES;
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
+			&a->lock_data[0], 8, unroll_bandwidth_callback, a);
+}
+
+
+static void
+allocate_lo_channel_callback(struct fw_card *card, int rcode, void *payload,
+			     size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	u32 lout;
+	u32 lo_channels;
+	u32 channels;
+	u32 ch;
+	u32 to_try;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("allocate_lo_channel call failed (%x %x)\n",
+			 rcode, length);
+		unroll_bandwidth(card, a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		/* successfully allocated the channel! */
+		a->resource->channels = a->trying_channel;
+		(*a->callback)(a->resource, 0);
+		kfree(a);
+		return;
+	}
+	lo_channels = be32_to_cpu(lout);
+	if ((a->resource->channels & lo_channels) == 0) {
+		/* lose! */
+		unroll_bandwidth(card, a);
+		return;
+	}
+	/* There's channels to try and allocate: go for it */
+	channels = lo_channels & a->resource->channels;
+	to_try = fls(channels)-1;
+	ch = 1<<to_try;
+	a->trying_channel = 1ULL<<to_try;
+	lo_channels &= ~ch;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(lo_channels);
+	a->retries = DEFAULT_RETRIES;
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+			&a->lock_data[0], 8,
+			allocate_lo_channel_callback, a);
+}
+
+static void
+find_lo_channel_callback(struct fw_card *card, int rcode, void *payload,
+			 size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u32 lo_channels;
+	u32 channels;
+	u32 ch;
+	u32 to_try;
+
+	if (rcode == RCODE_BUSY && a->retries--) {
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 4, find_lo_channel_callback,
+				a);
+		return;
+	}
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("find_lo_channel call failed (%x %x)\n",
+			 rcode, length);
+		unroll_bandwidth(card, a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	lo_channels = be32_to_cpu(lout);
+	if ((a->resource->channels & lo_channels) == 0) {
+		/* lose! */
+		unroll_bandwidth(card, a);
+		return;
+	}
+	/* There's channels to try and allocate: go for it */
+	channels = lo_channels & a->resource->channels;
+	to_try = fls(channels)-1;
+	ch = 1<<to_try;
+	a->trying_channel = 1ULL<<to_try;
+	lo_channels &= ~ch;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(lo_channels);
+	a->retries = DEFAULT_RETRIES;
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+			&a->lock_data[0], 8,
+			allocate_lo_channel_callback, a);
+}
+
+static void
+allocate_hi_channel_callback(struct fw_card *card, int rcode, void *payload,
+			     size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	u32 lout;
+	u32 hi_channels;
+	u32 channels;
+	u32 ch;
+	u32 to_try;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("allocate_hi_channel call failed (%x %x)\n",
+			 rcode, length);
+		unroll_bandwidth(card, a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		/* successfully allocated the channel! */
+		a->resource->channels = a->trying_channel;
+		(*a->callback)(a->resource, 0);
+		kfree(a);
+		return;
+	}
+	hi_channels = be32_to_cpu(lout);
+	if (((a->resource->channels>>32) & hi_channels) == 0) {
+		/* No hi channels to allocate, see if a lo channel will do */
+		if ((a->resource->channels&LO_CHANNELS) == 0) {
+			/* lose! */
+			unroll_bandwidth(card, a);
+			return;
+		}
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 4,
+				find_lo_channel_callback, a);
+		return;
+	}
+	/* There's channels to try and allocate: go for it */
+	channels = hi_channels & (a->resource->channels>>32);
+	to_try = fls(channels)-1;
+	ch = 1<<to_try;
+	a->trying_channel = 1ULL<<(to_try+32);
+	hi_channels &= ~ch;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(hi_channels);
+	a->retries = DEFAULT_RETRIES;
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+			&a->lock_data[0], 8,
+			allocate_hi_channel_callback, a);
+}
+
+static void
+find_hi_channel_callback(struct fw_card *card, int rcode, void *payload,
+			 size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	u32 lout;
+	u32 hi_channels;
+	u32 channels;
+	u32 ch;
+	u32 to_try;
+
+	if (rcode == RCODE_BUSY && a->retries--) {
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+				&a->lock_data[0], 4, find_hi_channel_callback,
+				a);
+		return;
+	}
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("find_hi_channel call failed (%x %x)\n",
+			 rcode, length);
+		unroll_bandwidth(card, a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	hi_channels = be32_to_cpu(lout);
+	if ((a->resource->channels>>32) & hi_channels) {
+		/* There's channels to try and allocate: go for it */
+		channels = hi_channels & (a->resource->channels>>32);
+		to_try = fls(channels)-1;
+		ch = 1<<to_try;
+		a->trying_channel = 1ULL<<(to_try+32);
+		hi_channels &= ~ch;
+		a->lock_data[0] = lout;
+		a->lock_data[1] = cpu_to_be32(hi_channels);
+		a->retries = DEFAULT_RETRIES;
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+				a->node_id, a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+				&a->lock_data[0], 8,
+				allocate_hi_channel_callback, a);
+		return;
+	}
+	/* No hi channels to allocate, see if a lo channel will do */
+	if (a->resource->channels&LO_CHANNELS) {
+		a->retries = DEFAULT_RETRIES;
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 4, find_lo_channel_callback,
+				a);
+		return;
+	}
+	/* lose! */
+	unroll_bandwidth(card, a);
+}
+
+static void
+allocate_bandwidth_callback(struct fw_card *card, int rcode, void *payload,
+		       size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u64 offset;
+	u32 bandwidth;
+	void (*callback)(struct fw_card *, int, void *, size_t, void *);
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("allocate bandwidth call failed (%x %x)\n",
+			 rcode, length);
+		(a->callback)(a->resource, -1);
+		kfree(a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		if (a->resource->channels == 0) {
+			(a->callback)(a->resource, 0);
+			kfree(a);
+			return;
+		}
+		if (a->resource->channels & HI_CHANNELS) {
+			offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+			callback = find_hi_channel_callback;
+		} else {
+			offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+			callback = find_lo_channel_callback;
+		}
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed, offset,
+				&a->lock_data[0], 4, callback, a);
+		return;
+	}
+	bandwidth = be32_to_cpu(lout);
+	if (bandwidth < a->resource->bandwidth) {
+		(a->callback)(a->resource, -2);
+		kfree(a);
+		return;
+	}
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(bandwidth-a->resource->bandwidth);
+	a->retries = DEFAULT_RETRIES;
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
+			&a->lock_data[0], 8, allocate_bandwidth_callback, a);
+}
+
+int
+fw_allocate_iso_resource(struct fw_iso_resource *r,
+		     void (*callback)(struct fw_iso_resource *, int))
+{
+	struct iso_resource_request *a;
+	struct fw_card *card;
+	struct fw_node *irm_node;
+
+	if (r->bandwidth > MAXIMUM_BANDWIDTH)
+		return -EINVAL;
+
+	a = kzalloc(sizeof(*a), GFP_KERNEL);
+	if (a == 0)
+		return -ENOMEM;
+	card = r->device->card;
+	a->resource = r;
+	a->callback = callback;
+	a->generation = r->device->generation;
+	smp_rmb();
+	irm_node = fw_node_get(r->device->card->irm_node);
+	a->node_id = irm_node->node_id;
+	a->max_speed = irm_node->max_speed;
+	fw_node_put(irm_node);
+
+	a->retries = DEFAULT_RETRIES;
+	if (r->bandwidth) {
+		a->lock_data[0] = cpu_to_be32(MAXIMUM_BANDWIDTH);
+		a->lock_data[1] = cpu_to_be32(MAXIMUM_BANDWIDTH-r->bandwidth);
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+				a->node_id, a->generation,
+				a->max_speed,
+				CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
+				&a->lock_data[0], 8,
+				allocate_bandwidth_callback, a);
+		return 0;
+	}
+	if (r->channels & HI_CHANNELS) {
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+				&a->lock_data[0], 4, find_hi_channel_callback,
+				a);
+		return 0;
+	}
+	if (r->channels & LO_CHANNELS) {
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 4, find_lo_channel_callback,
+				a);
+		return 0;
+	}
+	kfree(a);
+	return -EINVAL;
+}
+
+static void
+free_lo_channels_callback(struct fw_card *card, int rcode, void *payload,
+			  size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u32 old_channels;
+	u32 new_channels;
+	u32 to_free_channels;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("free lo_channels call failed (%x %x)\n",
+			 rcode, length);
+		(a->callback)(a->resource, -1);
+		kfree(a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		(a->callback)(a->resource, 0);
+		kfree(a);
+		return;
+	}
+	to_free_channels = a->resource->channels;
+	old_channels = be32_to_cpu(lout);
+	if (to_free_channels & old_channels)
+		fw_notify("Freeing free lo channels %x %x", to_free_channels,
+			  old_channels);
+	new_channels = old_channels|to_free_channels;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(new_channels);
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+			&a->lock_data[0], 8, free_lo_channels_callback, a);
+}
+
+static void
+free_hi_channels_callback(struct fw_card *card, int rcode, void *payload,
+			 size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u32 new_channels;
+	u32 to_free_channels;
+	u32 old_channels;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("free hi channels call failed (%x %x)\n",
+			 rcode, length);
+		(a->callback)(a->resource, -1);
+		kfree(a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		if ((a->resource->channels&LO_CHANNELS) == 0) {
+			(a->callback)(a->resource, 0);
+			kfree(a);
+			return;
+		}
+		new_channels = a->resource->channels;
+		a->lock_data[0] = cpu_to_be32(0);
+		a->lock_data[1] = cpu_to_be32(new_channels);
+		fw_send_request(card, &a->transaction,
+				TCODE_LOCK_COMPARE_SWAP, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 8, free_lo_channels_callback,
+				a);
+		return;
+	}
+	to_free_channels = a->resource->channels>>32;
+	old_channels = be32_to_cpu(lout);
+	if (old_channels&to_free_channels)
+		fw_notify("Freeing free hi channels %x %x", old_channels,
+			  to_free_channels);
+	new_channels = old_channels|to_free_channels;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(new_channels);
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+			&a->lock_data[0], 8, free_hi_channels_callback, a);
+}
+
+static void
+free_bandwidth_callback(struct fw_card *card, int rcode, void *payload,
+			size_t length, void *data)
+{
+	struct iso_resource_request *a = data;
+	__be32 lout;
+	u64 offset;
+	u32 bandwidth;
+	u32 channels;
+	void (*callback)(struct fw_card *, int, void *, size_t, void *);
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("free bandwidth call failed (%x %x)\n",
+			 rcode, length);
+		(a->callback)(a->resource, -1);
+		kfree(a);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0]) {
+		if (a->resource->channels == 0) {
+			(a->callback)(a->resource, 0);
+			kfree(a);
+			return;
+		}
+		if (a->resource->channels & HI_CHANNELS) {
+			offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+			callback = free_hi_channels_callback;
+			channels = a->resource->channels>>32;
+		} else {
+			offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+			callback = free_lo_channels_callback;
+			channels = a->resource->channels;
+		}
+		a->lock_data[0] = cpu_to_be32(0);
+		a->lock_data[1] = cpu_to_be32(channels);
+		fw_send_request(card, &a->transaction,
+				TCODE_LOCK_COMPARE_SWAP, a->node_id,
+				a->generation, a->max_speed, offset,
+				&a->lock_data[0], 8, callback, a);
+		return;
+	}
+	bandwidth = be32_to_cpu(lout);
+	if (bandwidth + a->resource->bandwidth > MAXIMUM_BANDWIDTH)
+		bandwidth = MAXIMUM_BANDWIDTH;
+	else
+		bandwidth += a->resource->bandwidth;
+	a->lock_data[0] = lout;
+	a->lock_data[1] = cpu_to_be32(bandwidth);
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE,
+			&a->lock_data[0], 8, free_bandwidth_callback, a);
+}
+
+
+int
+fw_free_iso_resource(struct fw_iso_resource *r,
+		 void (*callback)(struct fw_iso_resource *, int))
+{
+	struct iso_resource_request *a;
+	struct fw_card *card;
+	u64 offset;
+	u32 channels;
+	struct fw_node *irm_node;
+
+	if (r->bandwidth > MAXIMUM_BANDWIDTH)
+		return -EINVAL;
+	a = kzalloc(sizeof(*a), GFP_KERNEL);
+	if (a == 0)
+		return -ENOMEM;
+	card = r->device->card;
+	a->resource = r;
+	a->callback = callback;
+	a->generation = r->device->generation;
+	smp_rmb();
+	irm_node = fw_node_get(r->device->card->irm_node);
+	a->node_id = irm_node->node_id;
+	a->max_speed = irm_node->max_speed;
+	fw_node_put(irm_node);
+
+	a->retries = DEFAULT_RETRIES;
+	if (r->bandwidth) {
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		a->lock_data[0] = cpu_to_be32(0);
+		a->lock_data[1] = cpu_to_be32(r->bandwidth);
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+				a->node_id, a->generation,
+				a->max_speed, offset,
+				&a->lock_data[0], 8, free_bandwidth_callback,
+				a);
+		return 0;
+	}
+	if (r->channels & HI_CHANNELS) {
+		channels = r->channels>>32;
+		a->lock_data[0] = cpu_to_be32(0);
+		a->lock_data[1] = cpu_to_be32(channels);
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+				a->node_id, a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+				&a->lock_data[0], 8, free_hi_channels_callback,
+				a);
+		return 0;
+	}
+	if (r->channels & LO_CHANNELS) {
+		channels = r->channels;
+		a->lock_data[0] = cpu_to_be32(0);
+		a->lock_data[1] = cpu_to_be32(channels);
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+				a->node_id, a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+				&a->lock_data[0], 8, free_lo_channels_callback,
+				a);
+		return 0;
+	}
+	return -EINVAL;
+}
diff -upr linux-for-next/drivers/firewire/fw-transaction.h linux-resource-4/drivers/firewire/fw-transaction.h
--- linux-for-next/drivers/firewire/fw-transaction.h	2008-10-27 15:25:19.000000000 -0400
+++ linux-resource-4/drivers/firewire/fw-transaction.h	2008-11-18 11:26:52.000000000 -0500
@@ -81,6 +81,27 @@
 #define CSR_SPEED_MAP			0x2000
 #define CSR_SPEED_MAP_END		0x3000
 
+/*
+ * An iso_resource is something that must be allocated on the IRM (Isochronus
+ * Resource Manager) before the corresponding ISO channel(s) and bandwidth may
+ * be used.
+ */
+struct fw_iso_resource {
+	struct fw_device *device;
+	/*
+	* channels is a bitmask of acceptable channels, represented as
+	* 1<<(63-N) where N is the channel number
+	*/
+	u64 channels;
+	u32 bandwidth;
+};
+
+extern int fw_allocate_iso_resource(struct fw_iso_resource *r,
+				void (*callback)(struct fw_iso_resource *,
+						 int));
+extern int fw_free_iso_resource(struct fw_iso_resource *r,
+			    void (*callback)(struct fw_iso_resource *, int));
+
 #define BROADCAST_CHANNEL_INITIAL	(1 << 31 | 31)
 #define BROADCAST_CHANNEL_VALID		(1 << 30)
 



