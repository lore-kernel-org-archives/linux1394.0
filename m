From: Peter Hurley <peter@hurleysoftware.com>
Date: Sun, 19 Aug 2012 02:50:02 -0400
Subject: [PATCH] firewire: core: Fix deadlock when handling local requests
Message-ID: <1345359002.6089.3.camel@thor>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

spin_lock_bh() is insufficient to prevent simultaneous access & update
to the list of registered bus address handlers. It is possible for the
list to be accessed in interrupt context, since local requests are
immediately dispatched from the caller's context. In addition, *any*
spinlock flavor will deadlock here if a local request sends another
local request before returning (ie., is reentrant).

Instead, use RCU read locks for non-blocking list access, and
RCU-flavored list add/del. As the existing api guarantees a handler
will not run after removal, wait for outstanding RCU locks to complete
before returning.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/core-transaction.c |   19 ++++++++++---------
 1 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-tr=
ansaction.c
index 780708d..cf11b80 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -489,7 +489,7 @@ static struct fw_address_handler *lookup_overlapping_ad=
dress_handler(
 {
 	struct fw_address_handler *handler;
=20
-	list_for_each_entry(handler, list, link) {
+	list_for_each_entry_rcu(handler, list, link) {
 		if (handler->offset < offset + length &&
 		    offset < handler->offset + handler->length)
 			return handler;
@@ -510,7 +510,7 @@ static struct fw_address_handler *lookup_enclosing_addr=
ess_handler(
 {
 	struct fw_address_handler *handler;
=20
-	list_for_each_entry(handler, list, link) {
+	list_for_each_entry_rcu(handler, list, link) {
 		if (is_enclosing_handler(handler, offset, length))
 			return handler;
 	}
@@ -587,7 +587,7 @@ int fw_core_add_address_handler(struct fw_address_handl=
er *handler,
 		if (other !=3D NULL) {
 			handler->offset +=3D other->length;
 		} else {
-			list_add_tail(&handler->link, &address_handler_list);
+			list_add_tail_rcu(&handler->link, &address_handler_list);
 			ret =3D 0;
 			break;
 		}
@@ -608,8 +608,9 @@ EXPORT_SYMBOL(fw_core_add_address_handler);
 void fw_core_remove_address_handler(struct fw_address_handler *handler)
 {
 	spin_lock_bh(&address_handler_lock);
-	list_del(&handler->link);
+	list_del_rcu(&handler->link);
 	spin_unlock_bh(&address_handler_lock);
+	synchronize_rcu();
 }
 EXPORT_SYMBOL(fw_core_remove_address_handler);
=20
@@ -843,7 +844,7 @@ static void handle_exclusive_region_request(struct fw_c=
ard *card,
 	if (tcode =3D=3D TCODE_LOCK_REQUEST)
 		tcode =3D 0x10 + HEADER_GET_EXTENDED_TCODE(p->header[3]);
=20
-	spin_lock_bh(&address_handler_lock);
+	rcu_read_lock();
 	handler =3D lookup_enclosing_address_handler(&address_handler_list,
 						   offset, request->length);
 	if (handler)
@@ -852,7 +853,7 @@ static void handle_exclusive_region_request(struct fw_c=
ard *card,
 					  p->generation, offset,
 					  request->data, request->length,
 					  handler->callback_data);
-	spin_unlock_bh(&address_handler_lock);
+	rcu_read_unlock();
=20
 	if (!handler)
 		fw_send_response(card, request, RCODE_ADDRESS_ERROR);
@@ -885,8 +886,8 @@ static void handle_fcp_region_request(struct fw_card *c=
ard,
 		return;
 	}
=20
-	spin_lock_bh(&address_handler_lock);
-	list_for_each_entry(handler, &address_handler_list, link) {
+	rcu_read_lock();
+	list_for_each_entry_rcu(handler, &address_handler_list, link) {
 		if (is_enclosing_handler(handler, offset, request->length))
 			handler->address_callback(card, NULL, tcode,
 						  destination, source,
@@ -895,7 +896,7 @@ static void handle_fcp_region_request(struct fw_card *c=
ard,
 						  request->length,
 						  handler->callback_data);
 	}
-	spin_unlock_bh(&address_handler_lock);
+	rcu_read_unlock();
=20
 	fw_send_response(card, request, RCODE_COMPLETE);
 }
--=20
1.7.5.4




