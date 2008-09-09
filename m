Date: Tue, 9 Sep 2008 16:59:55 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] v3: add support for ISO resource management
Message-ID: <20080909205955.GB3954@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here's a third version of the resource management patch.

This is against the Fedora Rawhide kernel 2.6.27-0.314.rc5.git9.fc10.i686

Checkpatch.pl only complains about the ioctls in firewire-cdev.h being
over 80 columns, and I don't want to fix them without fixing all the
others too.

This is closer in design to the first version than the second.
Requests are async, with an event that says whether the (de)allocation
was successful.  After a bus reset, the program will receive a
RESOURCE_AVAILABLE or RESOURCE_UNAVAILABLE event as soon as the kernel
knows whether that resource was reallocated or not.

As usual, let me know if you'd like to see the patches to modify
the userspace libraries to use these ioctl.

I have two other patches to send out (not included here, although
their ioctl numbers are allocated).  One adds a SEND_BROADCAST_REQUEST
ioctl, the other allows multiple iso contexts and mmap()s in the same
client, and adds a DELETE_ISO_CONTEXT ioctl.

 drivers/firewire/fw-cdev.c        |  285 ++++++++++++-
 drivers/firewire/fw-device.c      |    8 
 drivers/firewire/fw-device.h      |    6 
 drivers/firewire/fw-iso.c         |  777 ++++++++++++++++++++++++++++++++++++++
 drivers/firewire/fw-transaction.h |   33 +
 include/linux/firewire-cdev.h     |   92 ++++
 6 files changed, 1175 insertions(+), 26 deletions(-)

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-2.6.26.rawhide/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
+++ linux-resource-3/include/linux/firewire-cdev.h	2008-09-09 15:45:51.000000000 -0400
@@ -29,6 +29,8 @@
 #define FW_CDEV_EVENT_RESPONSE		0x01
 #define FW_CDEV_EVENT_REQUEST		0x02
 #define FW_CDEV_EVENT_ISO_INTERRUPT	0x03
+#define FW_CDEV_EVENT_RESOURCE_AVAILABLE	0x04
+#define FW_CDEV_EVENT_RESOURCE_UNAVAILABLE	0x05
 
 /**
  * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
@@ -147,15 +149,47 @@ struct fw_cdev_event_iso_interrupt {
 };
 
 /**
+ * struct fw_cdev_event_resource status - Sent when the status of a resource
+ * changes.
+ * @closure:	See &fw_cdev_event_common;
+ *		the same as the bus reset closure set by a previous
+ *		%FW_CDEV_GET_INFO ioctl
+ * @type:	See &fw_cdev_event_common; either
+ *		%FW_CDEV_EVENT_RESOURCE_AVAILABLE
+ *		or %FW_CDEV_EVENT_RESOURCE_UNAVAILABLE
+ * @handle:	The handle of the resource that is now available or not.
+ * @channels:	A bitmask showing which channel (of the ones in the original
+ *		%FW_CDEV_ALLOCATE_RESOURCE request) is now available or not.
+ * @bandwidth:	The bandwidth that is now available or not.
+ *
+ * This event is sent when the device has either successfully allocated
+ * a resource after a bus reset event or a %FW_CDEV_ALLOCATE_RESOURCE ioctl,
+ * or when the device has failed to allocate a resource.
+ *
+ * This event is also sent in response to a %FW_CDEV_QUERY_RESOURCE ioctl.
+ */
+struct fw_cdev_event_resource_status {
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
+ * @resource_status Valid if @common.type == %FW_CDEV_EVENT_RESOURCE_AVAILABLE
+ *		   or %FW_CDEV_EVENT_RESOURCE_UNAVAILABLE
  *
- * Convenience union for userspace use.  Events could be read(2) into a char
- * buffer and then cast to this union for further processing.
+ * Convenience union for userspace use.  Events could be read(2) into an
+ * appropriately aligned char buffer and then cast to this union for further
+ * processing.  Note that for a request or response event, the data[] may make
+ * the size of the full event larger than sizeof(union fw_cdev_event).
  */
 union fw_cdev_event {
 	struct fw_cdev_event_common common;
@@ -163,6 +197,7 @@ union fw_cdev_event {
 	struct fw_cdev_event_response response;
 	struct fw_cdev_event_request request;
 	struct fw_cdev_event_iso_interrupt iso_interrupt;
+	struct fw_cdev_event_resource_status resource_status;
 };
 
 #define FW_CDEV_IOC_GET_INFO		_IOWR('#', 0x00, struct fw_cdev_get_info)
@@ -180,11 +215,16 @@ union fw_cdev_event {
 #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)
 #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
 
+#define FW_CDEV_IOC_ALLOCATE_RESOURCE	_IOW('#', 0x0e, struct fw_cdev_resource_request)
+#define FW_CDEV_IOC_FREE_RESOURCE	_IOW('#', 0x0f, struct fw_cdev_resource_handle)
+#define FW_CDEV_IOC_QUERY_RESOURCE	_IOW('#', 0x10, struct fw_cdev_resource_handle)
+
 /* FW_CDEV_VERSION History
  *
  * 1	Feb 18, 2007:  Initial version.
+ * 2	Sep 19, 2008:  ALLOCATE_RESOURCE, FREE_RESOURCE and QUERY_RESOURCE added
  */
-#define FW_CDEV_VERSION		1
+#define FW_CDEV_VERSION		2
 
 /**
  * struct fw_cdev_get_info - General purpose information ioctl
@@ -474,4 +514,50 @@ struct fw_cdev_get_cycle_timer {
 	__u32 cycle_timer;
 };
 
+#define FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET	0x01
+
+/**
+ * struct fw_cdev_resource_request - attempt to allocate a resource
+ * @closure:	Closure to pass back in resource status events about this
+ *		resource.
+ * @channels:	Bitmask of channels that may be allocated for this resource,
+ *		where 1<<(63-channel_number) is set for each applicable channel.
+ *		Only one of the requested channels will be allocated.
+ *		If only bandwidth is being allocated, this should be 0.
+ * @bandwidth:	Bandwidth to allocate for this resource.  If only a channel is
+ *		being allocated, this should be 0.
+ * @flags:	0 or %FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET
+ *		If 0, the resource will be automatically freed by a bus reset.
+ *		Other flags may also be defined in the future.
+ *
+ * The %FW_CDEV_ALLOCATE_RESOURCE ioctl requests that an ISO resource (some
+ * amount of bandwidth and/or an ISO channel) be allocated on the device's
+ * Isyncronous Resource Manager.  The resource will be automatically freed when
+ * the device is closed.
+ */
+struct fw_cdev_resource_request {
+	__u64 closure;
+	__u64 channels;
+	__u32 bandwidth;
+	__u32 flags;
+};
+
+/**
+ * struct fw_cdev_resource_handle - pass a resource handle to
+ * %FW_CDEV_FREE_RESOURCE or %FW_CDEV_QUERY_RESOURCE
+ * @handle:	The resource which is being freed or queried.
+ *
+ * The %FW_CDEV_FREE_RESOURCE ioctl frees a resource allocated by
+ * %FW_CDEV_ALLOCATE_RESOURCE.
+ *
+ * The %FW_CDEV_QUERY_RESOURCE ioctl provides information about a resource
+ * allocated by %FW_CDEV_ALLOCATE_RESOURCE.  If the resource handle passed
+ * to %FW_CDEV_QUERY_RESOURCE is ~0, information about all currently allocated
+ * resources will be generated.
+ */
+
+struct fw_cdev_resource_handle {
+	__u32 handle;
+};
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */
--- linux-2.6.26.rawhide/drivers/firewire/fw-device.h	2008-09-09 11:58:16.000000000 -0400
+++ linux-resource-3/drivers/firewire/fw-device.h	2008-09-09 15:50:43.000000000 -0400
@@ -62,6 +62,12 @@ struct fw_device {
 	bool cmc;
 	struct fw_card *card;
 	struct device device;
+	/*
+	 * Take this lock while manipulating the client_list.
+	 * This is a separate lock so that functions like for_each_client()
+	 * in fw-cdev.c can call functions that take the card lock.
+	 */
+	spinlock_t client_list_lock;
 	struct list_head client_list;
 	u32 *config_rom;
 	size_t config_rom_length;
--- linux-2.6.26.rawhide/drivers/firewire/fw-transaction.h	2008-09-09 12:02:13.000000000 -0400
+++ linux-resource-3/drivers/firewire/fw-transaction.h	2008-09-09 15:26:46.000000000 -0400
@@ -81,6 +81,39 @@
 #define CSR_SPEED_MAP			0x2000
 #define CSR_SPEED_MAP_END		0x3000
 
+/*
+ * An iso_resource is something that must be allocated on the IRM (Isynchronus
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
+extern int fw_allocate_resource(struct fw_iso_resource *r,
+				void (*callback)(struct fw_iso_resource *,
+						 int));
+extern int fw_free_resource(struct fw_iso_resource *r,
+			    void (*callback)(struct fw_iso_resource *, int));
+
+/*
+ * Call this during bus reset if this device is the IRM.
+ * This sets up the broadcast channel.
+ */
+extern void fw_iso_irm_update(struct fw_device *device);
+
+/*
+ * Maybe this should be in firewire-constants.h
+ * It's a global constant defined in the firewire specifications.
+ */
+#define MAXIMUM_BANDWIDTH               4915
+
 #define BROADCAST_CHANNEL_INITIAL	(1 << 31 | 31)
 #define BROADCAST_CHANNEL_VALID		(1 << 30)
 
--- linux-2.6.26.rawhide/drivers/firewire/fw-cdev.c	2008-09-09 11:58:16.000000000 -0400
+++ linux-resource-3/drivers/firewire/fw-cdev.c	2008-09-09 15:35:02.000000000 -0400
@@ -45,9 +45,23 @@ struct client_resource {
 	u32 handle;
 };
 
+struct client_iso_resource {
+	/*
+	 * This list is sorted by handle number so that the lowest free
+	 * number is easy to find.  Since there is only one place where
+	 * resources are placed on this list, the sorting is easy.
+	 */
+	struct list_head iso_resource_list;
+	struct client *client;
+	void (*on_bus_reset)(struct client_iso_resource *);
+	u64 closure;
+	u32 handle;
+	struct fw_iso_resource res;
+};
+
 /*
  * dequeue_event() just kfree()'s the event, so the event has to be
- * the first field in the struct.
+ * the first field in any struct that is passed to queue_event().
  */
 
 struct event {
@@ -73,6 +87,11 @@ struct iso_interrupt {
 	struct fw_cdev_event_iso_interrupt interrupt;
 };
 
+struct resource_status {
+	struct event event;
+	struct fw_cdev_event_resource_status status;
+};
+
 struct client {
 	u32 version;
 	struct fw_device *device;
@@ -89,6 +108,8 @@ struct client {
 	unsigned long vm_start;
 
 	struct list_head link;
+	struct list_head iso_resource_list;
+	struct completion deallocation_done;
 };
 
 static inline void __user *
@@ -127,20 +148,22 @@ static int fw_device_op_open(struct inod
 	client->device = device;
 	INIT_LIST_HEAD(&client->event_list);
 	INIT_LIST_HEAD(&client->resource_list);
+	INIT_LIST_HEAD(&client->iso_resource_list);
 	spin_lock_init(&client->lock);
 	init_waitqueue_head(&client->wait);
+	init_completion(&client->deallocation_done);
 
 	file->private_data = client;
 
-	spin_lock_irqsave(&device->card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_add_tail(&client->link, &device->client_list);
-	spin_unlock_irqrestore(&device->card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 
 	return 0;
 }
 
-static void queue_event(struct client *client, struct event *event,
-			void *data0, size_t size0, void *data1, size_t size1)
+static void queue_event(struct client *client, struct event *event, void *data0,
+			size_t size0, void *data1, size_t size1)
 {
 	unsigned long flags;
 
@@ -156,6 +179,22 @@ static void queue_event(struct client *c
 	wake_up_interruptible(&client->wait);
 }
 
+/*
+ * This must be called with client->lock held.
+ * The caller must call wake_up_interruptible() after client->lock is freed.
+ */
+static void queue_event_locked(struct client *client, struct event *event,
+			       void *data0, size_t size0, void *data1,
+			       size_t size1)
+{
+	event->v[0].data = data0;
+	event->v[0].size = size0;
+	event->v[1].data = data1;
+	event->v[1].size = size1;
+
+	list_add_tail(&event->link, &client->event_list);
+}
+
 static int
 dequeue_event(struct client *client, char __user *buffer, size_t count)
 {
@@ -210,8 +249,10 @@ static void
 fill_bus_reset_event(struct fw_cdev_event_bus_reset *event,
 		     struct client *client)
 {
+	unsigned long flags;
 	struct fw_card *card = client->device->card;
 
+	spin_lock_irqsave(&card->lock, flags);
 	event->closure	     = client->bus_reset_closure;
 	event->type          = FW_CDEV_EVENT_BUS_RESET;
 	event->generation    = client->device->generation;
@@ -220,44 +261,49 @@ fill_bus_reset_event(struct fw_cdev_even
 	event->bm_node_id    = 0; /* FIXME: We don't track the BM. */
 	event->irm_node_id   = card->irm_node->node_id;
 	event->root_node_id  = card->root_node->node_id;
+	spin_unlock_irqrestore(&card->lock, flags);
 }
 
 static void
 for_each_client(struct fw_device *device,
 		void (*callback)(struct client *client))
 {
-	struct fw_card *card = device->card;
 	struct client *c;
 	unsigned long flags;
 
-	spin_lock_irqsave(&card->lock, flags);
-
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_for_each_entry(c, &device->client_list, link)
 		callback(c);
-
-	spin_unlock_irqrestore(&card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 }
 
 static void
-queue_bus_reset_event(struct client *client)
+client_device_bus_reset(struct client *client)
 {
 	struct bus_reset *bus_reset;
+	struct fw_card *card;
+	int generation;
+	struct client_iso_resource *r, *next_r;
 
 	bus_reset = kzalloc(sizeof(*bus_reset), GFP_ATOMIC);
 	if (bus_reset == NULL) {
 		fw_notify("Out of memory when allocating bus reset event\n");
 		return;
 	}
-
+	generation = client->device->generation;
+	card = client->device->card;
 	fill_bus_reset_event(&bus_reset->reset, client);
 
 	queue_event(client, &bus_reset->event,
 		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
+	list_for_each_entry_safe(r, next_r, &client->iso_resource_list,
+				 iso_resource_list)
+		r->on_bus_reset(r);
 }
 
 void fw_device_cdev_update(struct fw_device *device)
 {
-	for_each_client(device, queue_bus_reset_event);
+	for_each_client(device, client_device_bus_reset);
 }
 
 static void wake_up_client(struct client *client)
@@ -300,12 +346,7 @@ static int ioctl_get_info(struct client 
 	client->bus_reset_closure = get_info->bus_reset_closure;
 	if (get_info->bus_reset != 0) {
 		void __user *uptr = u64_to_uptr(get_info->bus_reset);
-		unsigned long flags;
-
-		spin_lock_irqsave(&card->lock, flags);
 		fill_bus_reset_event(&bus_reset, client);
-		spin_unlock_irqrestore(&card->lock, flags);
-
 		if (copy_to_user(uptr, &bus_reset, sizeof(bus_reset)))
 			return -EFAULT;
 	}
@@ -871,6 +912,194 @@ static int ioctl_get_cycle_timer(struct 
 	return 0;
 }
 
+static void
+resource_allocate_callback(struct fw_iso_resource *r, int status)
+{
+	struct client_iso_resource *c;
+	struct resource_status *e;
+
+	c = container_of(r, struct client_iso_resource, res);
+	e = kmalloc(sizeof(*e), GFP_KERNEL);
+	if (e) {
+		e->status.closure = c->closure;
+		if (status < 0)
+			e->status.type = FW_CDEV_EVENT_RESOURCE_UNAVAILABLE;
+		else
+			e->status.type = FW_CDEV_EVENT_RESOURCE_AVAILABLE;
+		e->status.handle = c->handle;
+		e->status.channels = c->res.channels;
+		e->status.bandwidth = c->res.bandwidth;
+		queue_event(c->client, &e->event, &e->status, sizeof(e->status),
+			    NULL, 0);
+	} else
+		fw_error("Failed to allocate resource state change event");
+	if (status < 0) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&c->client->lock, flags);
+		list_del(&c->iso_resource_list);
+		spin_unlock_irqrestore(&c->client->lock, flags);
+		kfree(c);
+	}
+}
+
+static void
+resource_free_callback(struct fw_iso_resource *r, int status)
+{
+	struct client_iso_resource *c;
+	struct resource_status *e;
+	struct client *client;
+
+	c = container_of(r, struct client_iso_resource, res);
+	client = c->client;
+	e = kmalloc(sizeof(*e), GFP_KERNEL);
+	if (e) {
+		e->status.closure = c->closure;
+		e->status.type = FW_CDEV_EVENT_RESOURCE_UNAVAILABLE;
+		e->status.handle = c->handle;
+		e->status.channels = c->res.channels;
+		e->status.bandwidth = c->res.bandwidth;
+		queue_event(client, &e->event, &e->status, sizeof(e->status),
+			    NULL, 0);
+	} else
+		fw_error("Failed to allocate resource state change event");
+	kfree(c);
+	complete(&client->deallocation_done);
+}
+
+static void
+free_iso_resource(struct client_iso_resource *c)
+{
+	int status;
+	unsigned long flags;
+
+	spin_lock_irqsave(&c->client->lock, flags);
+	list_del(&c->iso_resource_list);
+	spin_unlock_irqrestore(&c->client->lock, flags);
+	status = fw_free_resource(&c->res, resource_free_callback);
+	if (status < 0)
+		resource_free_callback(&c->res, -1);
+}
+
+static void
+reallocate_iso_resource(struct client_iso_resource *c)
+{
+	fw_allocate_resource(&c->res, resource_allocate_callback);
+}
+
+static int
+ioctl_allocate_resource(struct client *client, void *buffer)
+{
+	int status = -EIO;
+	struct fw_cdev_resource_request *resource = buffer;
+	struct client_iso_resource *c;
+	unsigned long flags;
+	unsigned long long *pull;
+
+	pull = buffer;
+	c = kzalloc(sizeof(*client), GFP_KERNEL);
+	if (c == NULL)
+		return -ENOMEM;
+	c->client = client;
+	if (resource->flags & FW_RESOURCE_REALLOCATE_AFTER_BUS_RESET)
+		c->on_bus_reset = reallocate_iso_resource;
+	else
+		c->on_bus_reset = free_iso_resource;
+	c->closure = resource->closure;
+
+	c->res.device = client->device;
+	c->res.channels = resource->channels;
+	c->res.bandwidth = resource->bandwidth;
+	spin_lock_irqsave(&client->lock, flags);
+	/* Find a free handle number */
+	if (list_empty(&client->iso_resource_list)
+	    || list_first_entry(&client->iso_resource_list,
+				struct client_iso_resource,
+				iso_resource_list)->handle > 0) {
+		c->handle = 0;
+		list_add(&c->iso_resource_list, &client->iso_resource_list);
+	} else {
+		struct client_iso_resource *c_tmp, *c_tmp2;
+
+		c_tmp2 = NULL;
+		list_for_each_entry(c_tmp, &client->iso_resource_list,
+				    iso_resource_list) {
+			if (c_tmp2 && c_tmp->handle != c_tmp2->handle+1)
+					break;
+			c_tmp2 = c_tmp;
+		}
+		BUG_ON(c_tmp2 == NULL);
+		c->handle = c_tmp2->handle+1;
+		list_add(&c->iso_resource_list, &c_tmp2->iso_resource_list);
+	}
+	spin_unlock_irqrestore(&client->lock, flags);
+	status = fw_allocate_resource(&c->res, resource_allocate_callback);
+	return status;
+}
+
+static int
+ioctl_free_resource(struct client *client, void *buffer)
+{
+	int status = -EINVAL;
+	struct fw_cdev_resource_handle *resource = buffer;
+	struct client_iso_resource *c;
+	unsigned long flags;
+
+	spin_lock_irqsave(&client->lock, flags);
+	list_for_each_entry(c, &client->iso_resource_list, iso_resource_list) {
+		if (c->handle == resource->handle) {
+			list_del(&c->iso_resource_list);
+			spin_unlock_irqrestore(&client->lock, flags);
+			status = fw_free_resource(&c->res,
+						  resource_free_callback);
+			return status;
+		}
+	}
+	spin_unlock_irqrestore(&client->lock, flags);
+	return status;
+}
+
+static int
+ioctl_resource_query(struct client *client, void *buffer)
+{
+	int status = -EINVAL;
+	struct fw_cdev_resource_handle *resource = buffer;
+	struct client_iso_resource *c;
+	struct resource_status *e;
+	unsigned long flags;
+
+	spin_lock_irqsave(&client->lock, flags);
+	list_for_each_entry(c, &client->iso_resource_list, iso_resource_list) {
+		if (resource->handle != ~0) {
+			if (c->handle < resource->handle)
+				continue;
+			if (c->handle > resource->handle)
+				break;
+		}
+		e = kmalloc(sizeof(*e), GFP_ATOMIC);
+		if (e) {
+			e->status.closure = c->closure;
+			e->status.type = FW_CDEV_EVENT_RESOURCE_AVAILABLE;
+			e->status.handle = c->handle;
+			e->status.channels = c->res.channels;
+			e->status.bandwidth = c->res.bandwidth;
+			queue_event_locked(client, &e->event, &e->status,
+					   sizeof(e->status), NULL, 0);
+			status = 0;
+		} else if (status)
+			status = -ENOMEM;
+	}
+	spin_unlock_irqrestore(&client->lock, flags);
+	if (status == 0)
+		wake_up_interruptible(&client->wait);
+	return status;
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
@@ -885,6 +1114,11 @@ static int (* const ioctl_handlers[])(st
 	ioctl_start_iso,
 	ioctl_stop_iso,
 	ioctl_get_cycle_timer,
+	ioctl_unused, /* Avoid stomping on the broadcast-request entry */
+	ioctl_allocate_resource,
+	ioctl_free_resource,
+	ioctl_resource_query,
+	ioctl_unused, /* Avoid stomping on the multiple-iso entry */
 };
 
 static int
@@ -990,16 +1224,23 @@ static int fw_device_op_release(struct i
 	struct client *client = file->private_data;
 	struct event *e, *next_e;
 	struct client_resource *r, *next_r;
+	struct client_iso_resource *rr, *next_rr;
+	struct fw_device *device = client->device;
 	unsigned long flags;
 
 	if (client->buffer.pages)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
+		fw_iso_buffer_destroy(&client->buffer, device->card);
 
 	if (client->iso_context)
 		fw_iso_context_destroy(client->iso_context);
 
 	list_for_each_entry_safe(r, next_r, &client->resource_list, link)
 		r->release(client, r);
+	list_for_each_entry_safe(rr, next_rr, &client->iso_resource_list,
+				 iso_resource_list) {
+		free_iso_resource(rr);
+		wait_for_completion(&client->deallocation_done);
+	}
 
 	/*
 	 * FIXME: We should wait for the async tasklets to stop
@@ -1009,11 +1250,11 @@ static int fw_device_op_release(struct i
 	list_for_each_entry_safe(e, next_e, &client->event_list, link)
 		kfree(e);
 
-	spin_lock_irqsave(&client->device->card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_del(&client->link);
-	spin_unlock_irqrestore(&client->device->card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 
-	fw_device_put(client->device);
+	fw_device_put(device);
 	kfree(client);
 
 	return 0;
--- linux-2.6.26.rawhide/drivers/firewire/fw-device.c	2008-09-09 12:02:13.000000000 -0400
+++ linux-resource-3/drivers/firewire/fw-device.c	2008-09-09 15:26:46.000000000 -0400
@@ -792,7 +792,12 @@ static void fw_device_update(struct work
 {
 	struct fw_device *device =
 		container_of(work, struct fw_device, work.work);
-
+	struct fw_node *irm_node;
+
+	irm_node = fw_node_get(device->card->irm_node);
+	if (irm_node->node_id == device->node_id)
+		fw_iso_irm_update(device);
+	fw_node_put(irm_node);
 	fw_device_cdev_update(device);
 	device_for_each_child(&device->device, NULL, update_unit);
 }
@@ -925,6 +930,7 @@ void fw_node_event(struct fw_card *card,
 		device->node = fw_node_get(node);
 		device->node_id = node->node_id;
 		device->generation = card->generation;
+		spin_lock_init(&device->client_list_lock);
 		INIT_LIST_HEAD(&device->client_list);
 
 		/*
--- linux-2.6.26.rawhide/drivers/firewire/fw-iso.c	2008-09-09 11:58:16.000000000 -0400
+++ linux-resource-3/drivers/firewire/fw-iso.c	2008-09-09 15:26:46.000000000 -0400
@@ -28,6 +28,26 @@
 #include "fw-topology.h"
 #include "fw-device.h"
 
+#define THIRTY_TWO_CHANNELS (~0)
+#define HI_CHANNELS 0xFFFFFFFF00000000ULL
+#define LO_CHANNELS 0x00000000FFFFFFFFULL
+#define DEFAULT_RETRIES 2
+
+struct resource_request {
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
@@ -156,3 +176,760 @@ fw_iso_context_stop(struct fw_iso_contex
 {
 	return ctx->card->driver->stop_iso(ctx);
 }
+
+/* ------------------------------------------------------------------ */
+/* Code to handle 1394a broadcast channel */
+static void
+device_set_broadcast_write_callback(struct fw_card *card, int rcode,
+				    void *payload, size_t length, void *data)
+{
+	struct resource_request *a = data;
+
+	if (rcode == RCODE_BUSY && a->retries--) {
+		fw_send_request(card, &a->transaction,
+				TCODE_WRITE_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL,
+				&a->lock_data[0], 4,
+				device_set_broadcast_write_callback, a);
+		return;
+	}
+	if (rcode != RCODE_COMPLETE || length != 0)
+		fw_error("device_set_broadcast write failed (%x %x %x)\n",
+			 a->node_id, rcode, length);
+	complete(&a->done);
+	return;
+}
+
+static void
+device_set_broadcast_read_callback(struct fw_card *card, int rcode,
+				   void *payload, size_t length, void *data)
+{
+	struct resource_request *a = data;
+	__be32 lout;
+
+	if (rcode == RCODE_BUSY && a->retries--) {
+		fw_send_request(card, &a->transaction,
+				TCODE_READ_QUADLET_REQUEST, a->node_id,
+				a->generation, a->max_speed,
+				CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL,
+				&a->lock_data[0], 4,
+				device_set_broadcast_read_callback, a);
+		return;
+	}
+
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		if (rcode != RCODE_TYPE_ERROR)
+			fw_notify("read broadcast call failed (%x %x %x)\n",
+				  a->node_id, rcode, length);
+		complete(&a->done);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout != cpu_to_be32(BROADCAST_CHANNEL_INITIAL)) {
+		complete(&a->done);
+		return;
+	}
+	a->lock_data[0] = cpu_to_be32(BROADCAST_CHANNEL_INITIAL |
+					   BROADCAST_CHANNEL_VALID);
+	a->retries = DEFAULT_RETRIES;
+	fw_send_request(card, &a->transaction,
+			TCODE_WRITE_QUADLET_REQUEST, a->node_id,
+			a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL,
+			&a->lock_data[0], 4,
+			device_set_broadcast_write_callback, a);
+}
+
+static int device_set_broadcast(struct device *dev, void *data)
+{
+	struct fw_device *d = fw_device(dev);
+	struct resource_request *a = data;
+
+	/* FIXME: do we need locking here? */
+	a->node_id = d->node_id;
+	a->max_speed = d->max_speed;
+	a->retries = DEFAULT_RETRIES;
+	fw_send_request(d->card, &a->transaction,
+			TCODE_READ_QUADLET_REQUEST, a->node_id,
+			a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL,
+			&a->lock_data[0], 4,
+			device_set_broadcast_read_callback, a);
+	wait_for_completion(&a->done);
+	return 0;
+}
+
+static void
+device_update_callback(struct fw_card *card, int rcode, void *payload,
+		       size_t length, void *data)
+{
+	struct resource_request *a = data;
+	__be32 lout;
+
+	if (rcode == RCODE_BUSY && a->retries--)
+		goto tryagain;
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		fw_error("device update call failed (%x %x)\n",
+			 rcode, length);
+		a->got_data = 0;
+		complete(&a->done);
+		return;
+	}
+	memcpy(&lout, payload, 4);
+	if (lout == a->lock_data[0] || (be32_to_cpu(lout) & 0x01) == 0) {
+		a->got_data = 1;
+		complete(&a->done);
+		return;
+	}
+	a->lock_data[0] = lout;
+	a->lock_data[1] = lout & cpu_to_be32(~1);
+	a->retries = DEFAULT_RETRIES;
+ tryagain:
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+			&a->lock_data[0], 8, device_update_callback, a);
+}
+
+void
+fw_iso_irm_update(struct fw_device *device)
+{
+	struct resource_request *a;
+	/*
+	 * The device we are updating is the IRM, so we must do
+	 * some extra work.
+	 */
+	a = kzalloc(sizeof(*a), GFP_ATOMIC);
+	if (a == NULL) {
+		fw_error("Out of memory updating IRM\n");
+		return;
+	}
+	a->retries = DEFAULT_RETRIES;
+	a->generation = device->generation;
+	/* FIXME: do we need locking here? */
+	a->node_id = device->node_id;
+	a->max_speed = device->max_speed;
+
+	a->lock_data[0] = cpu_to_be32(THIRTY_TWO_CHANNELS);
+	a->lock_data[1] = cpu_to_be32(THIRTY_TWO_CHANNELS & ~1);
+	init_completion(&a->done);
+	fw_send_request(device->card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			a->node_id, a->generation, a->max_speed,
+			CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+			&a->lock_data[0], 8, device_update_callback, a);
+	wait_for_completion(&a->done);
+	if (a->got_data == 1) {
+		device_for_each_child(device->card->device, a,
+				      device_set_broadcast);
+	}
+}
+
+/* ------------------------------------------------------------------ */
+/* code to handle ISO resource management on the IRM */
+
+static void
+unroll_bandwidth_callback(struct fw_card *card, int rcode, void *payload,
+			   size_t length, void *data)
+{
+	struct resource_request *a = data;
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
+unroll_bandwidth(struct fw_card *card, struct resource_request *a)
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
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+fw_allocate_resource(struct fw_iso_resource *r,
+		     void (*callback)(struct fw_iso_resource *, int))
+{
+	struct resource_request *a;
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
+EXPORT_SYMBOL(fw_allocate_resource);
+
+static void
+free_lo_channels_callback(struct fw_card *card, int rcode, void *payload,
+			  size_t length, void *data)
+{
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+	struct resource_request *a = data;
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
+fw_free_resource(struct fw_iso_resource *r,
+		 void (*callback)(struct fw_iso_resource *, int))
+{
+	struct resource_request *a;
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
+EXPORT_SYMBOL(fw_free_resource);



