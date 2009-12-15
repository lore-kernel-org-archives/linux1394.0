Message-ID: <4B27437A.3030800@ladisch.de>
Date: Tue, 15 Dec 2009 09:06:18 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 2/4] firewire: core: rename address handler lookup functions
References: <4B274305.905@ladisch.de>
In-Reply-To: <4B274305.905@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Rename the address handler lookup functions for what their purpose is,
not how they are implemented.  This prepares for the following patch
which adds more logic to these functions.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-transaction.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- linux-2.6/drivers/firewire/core-transaction.c
+++ linux-2.6/drivers/firewire/core-transaction.c
@@ -418,7 +418,7 @@ void fw_flush_transactions(struct fw_car
 static DEFINE_SPINLOCK(address_handler_lock);
 static LIST_HEAD(address_handler_list);
 
-static struct fw_address_handler *lookup_overlapping_address_handler(
+static struct fw_address_handler *lookup_conflicting_address_handler(
 	unsigned long long offset, size_t length)
 {
 	struct fw_address_handler *handler;
@@ -432,7 +432,7 @@ static struct fw_address_handler *lookup
 	return NULL;
 }
 
-static struct fw_address_handler *lookup_enclosing_address_handler(
+static struct fw_address_handler *lookup_matching_address_handler(
 	unsigned long long offset, size_t length)
 {
 	struct fw_address_handler *handler;
@@ -496,7 +496,7 @@ int fw_core_add_address_handler(struct f
 	handler->offset = region->start;
 	while (handler->offset + handler->length <= region->end) {
 		other =
-		    lookup_overlapping_address_handler(handler->offset,
+		    lookup_conflicting_address_handler(handler->offset,
 						       handler->length);
 		if (other != NULL) {
 			handler->offset += other->length;
@@ -708,7 +708,7 @@ void fw_core_handle_request(struct fw_ca
 	source      = HEADER_GET_SOURCE(p->header[1]);
 
 	spin_lock_irqsave(&address_handler_lock, flags);
-	handler = lookup_enclosing_address_handler(offset, request->length);
+	handler = lookup_matching_address_handler(offset, request->length);
 	spin_unlock_irqrestore(&address_handler_lock, flags);
 
 	/*



