Message-ID: <4B27437F.4090700@ladisch.de>
Date: Tue, 15 Dec 2009 09:06:23 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 3/4] firewire: core: allow source filter for address handlers
References: <4B274305.905@ladisch.de>
In-Reply-To: <4B274305.905@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch adds a field to the fw_address_handler structure to allow
drivers to register a handler for requests from a specific source node
only.  This is useful for protocols like FCP where multiple devices with
possibly multiple drivers must send requests to the same fixed address.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-cdev.c        |    1
 drivers/firewire/core-transaction.c |   45 +++++++++++++++++++++-------
 drivers/firewire/net.c              |    1
 drivers/firewire/sbp2.c             |    1
 include/linux/firewire.h            |   13 ++++++++
 5 files changed, 50 insertions(+), 11 deletions(-)

--- linux-2.6/include/linux/firewire.h
+++ linux-2.6/include/linux/firewire.h
@@ -315,11 +315,24 @@ struct fw_transaction {
 	void *callback_data;
 };
 
+/**
+ * struct fw_address_handler - represents an allocated Firewire address range
+ * @offset: Start of the address range.
+ * @length: Length of the address range.
+ * @address_callback: This function gets called whenever a request for an
+ *	address inside the range is received.
+ * @callback_data: For use in the callback function.
+ * @source: When set to NULL, all requests sent from any device are handled by
+ *	this handler.  Otherwise, this handler is only for requests from that
+ *	source.
+ */
 struct fw_address_handler {
 	u64 offset;
 	size_t length;
 	fw_address_callback_t address_callback;
 	void *callback_data;
+	struct fw_device *source;
+	/* private: */
 	struct list_head link;
 };
 
--- linux-2.6/drivers/firewire/core-transaction.c
+++ linux-2.6/drivers/firewire/core-transaction.c
@@ -419,12 +419,14 @@ static DEFINE_SPINLOCK(address_handler_l
 static LIST_HEAD(address_handler_list);
 
 static struct fw_address_handler *lookup_conflicting_address_handler(
-	unsigned long long offset, size_t length)
+	unsigned long long offset, size_t length, struct fw_device *source)
 {
 	struct fw_address_handler *handler;
 
 	list_for_each_entry(handler, &address_handler_list, link) {
-		if (handler->offset < offset + length &&
+		if ((source == handler->source ||
+		     !source || !handler->source) &&
+		    handler->offset < offset + length &&
 		    offset < handler->offset + handler->length)
 			return handler;
 	}
@@ -432,13 +434,31 @@ static struct fw_address_handler *lookup
 	return NULL;
 }
 
+static inline bool matches_source(struct fw_address_handler *handler,
+				  struct fw_card *source_card,
+				  int source_generation, int source_node)
+{
+	int handler_generation;
+
+	if (!handler->source)
+		return true;
+	if (handler->source->card != source_card)
+		return false;
+	handler_generation = handler->source->generation;
+	smp_rmb();
+	return handler_generation == source_generation &&
+		handler->source->node_id == source_node;
+}
+
 static struct fw_address_handler *lookup_matching_address_handler(
-	unsigned long long offset, size_t length)
+	unsigned long long offset, size_t length,
+	struct fw_card *card, int generation, int source_node)
 {
 	struct fw_address_handler *handler;
 
 	list_for_each_entry(handler, &address_handler_list, link) {
-		if (handler->offset <= offset &&
+		if (matches_source(handler, card, generation, source_node) &&
+		    handler->offset <= offset &&
 		    offset + length <= handler->offset + handler->length)
 			return handler;
 	}
@@ -495,13 +515,15 @@ int fw_core_add_address_handler(struct f
 
 	handler->offset = region->start;
 	while (handler->offset + handler->length <= region->end) {
-		other =
-		    lookup_conflicting_address_handler(handler->offset,
-						       handler->length);
+		other = lookup_conflicting_address_handler(handler->offset,
+							   handler->length,
+							   handler->source);
 		if (other != NULL) {
 			handler->offset += other->length;
 		} else {
 			list_add_tail(&handler->link, &address_handler_list);
+			if (handler->source)
+				fw_device_get(handler->source);
 			ret = 0;
 			break;
 		}
@@ -523,6 +545,8 @@ void fw_core_remove_address_handler(stru
 	spin_lock_irqsave(&address_handler_lock, flags);
 	list_del(&handler->link);
 	spin_unlock_irqrestore(&address_handler_lock, flags);
+	if (handler->source)
+		fw_device_put(handler->source);
 }
 EXPORT_SYMBOL(fw_core_remove_address_handler);
 
@@ -708,15 +732,14 @@ void fw_core_handle_request(struct fw_ca
 	source      = HEADER_GET_SOURCE(p->header[1]);
 
 	spin_lock_irqsave(&address_handler_lock, flags);
-	handler = lookup_matching_address_handler(offset, request->length);
+	handler = lookup_matching_address_handler(offset, request->length,
+						  card, p->generation, source);
 	spin_unlock_irqrestore(&address_handler_lock, flags);
 
 	/*
 	 * FIXME: lookup the fw_node corresponding to the sender of
 	 * this request and pass that to the address handler instead
-	 * of the node ID.  We may also want to move the address
-	 * allocations to fw_node so we only do this callback if the
-	 * upper layers registered it for this node.
+	 * of the node ID.
 	 */
 
 	if (handler == NULL)
--- linux-2.6/drivers/firewire/core-cdev.c
+++ linux-2.6/drivers/firewire/core-cdev.c
@@ -666,6 +666,7 @@ static int ioctl_allocate(struct client 
 	r->handler.length = request->length;
 	r->handler.address_callback = handle_request;
 	r->handler.callback_data = r;
+	r->handler.source = NULL;
 	r->closure = request->closure;
 	r->client = client;
 
--- linux-2.6/drivers/firewire/net.c
+++ linux-2.6/drivers/firewire/net.c
@@ -1065,6 +1065,7 @@ static int fwnet_broadcast_start(struct 
 		dev->handler.length = 4096;
 		dev->handler.address_callback = fwnet_receive_packet;
 		dev->handler.callback_data = dev;
+		dev->handler.source = NULL;
 
 		retval = fw_core_add_address_handler(&dev->handler, &region);
 		if (retval < 0)
--- linux-2.6/drivers/firewire/sbp2.c
+++ linux-2.6/drivers/firewire/sbp2.c
@@ -988,6 +988,7 @@ static int sbp2_add_logical_unit(struct 
 	lu->address_handler.length           = 0x100;
 	lu->address_handler.address_callback = sbp2_status_write;
 	lu->address_handler.callback_data    = lu;
+	lu->address_handler.source           = NULL;
 
 	if (fw_core_add_address_handler(&lu->address_handler,
 					&fw_high_memory_region) < 0) {



