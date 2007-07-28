Date: Sun, 29 Jul 2007 01:50:37 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] firewire: fw-sbp2: sanitize list handling
In-Reply-To: <tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
Message-ID: <tkrat.24409029c8b9f9e7@s5r6.in-berlin.de>
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

Date: 
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: fw-sbp2: sanitize list handling

  - The ORB list iteration unsafely removed list items under itself.

  - The "ORB found" logic relied on implementation details of
    list_for_each_entry and was unreadable.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Update: added list_for_each_safe fix

 drivers/firewire/fw-sbp2.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -287,10 +287,11 @@ sbp2_status_write(struct fw_card *card, 
 		  void *payload, size_t length, void *callback_data)
 {
 	struct sbp2_device *sd = callback_data;
-	struct sbp2_orb *orb;
+	struct sbp2_orb *orb, *next;
 	struct sbp2_status status;
 	size_t header_size;
 	unsigned long flags;
+	bool found = false;
 
 	if (tcode != TCODE_WRITE_BLOCK_REQUEST ||
 	    length == 0 || length > sizeof(status)) {
@@ -310,17 +311,18 @@ sbp2_status_write(struct fw_card *card, 
 
 	/* Lookup the orb corresponding to this status write. */
 	spin_lock_irqsave(&card->lock, flags);
-	list_for_each_entry(orb, &sd->orb_list, link) {
+	list_for_each_entry_safe(orb, next, &sd->orb_list, link) {
 		if (STATUS_GET_ORB_HIGH(status) == 0 &&
 		    STATUS_GET_ORB_LOW(status) == orb->request_bus &&
 		    orb->rcode == RCODE_COMPLETE) {
 			list_del(&orb->link);
+			found = true;
 			break;
 		}
 	}
 	spin_unlock_irqrestore(&card->lock, flags);
 
-	if (&orb->link != &sd->orb_list)
+	if (found)
 		orb->callback(orb, &status);
 	else
 		fw_error("status write for unknown orb\n");

-- 
Stefan Richter
-=====-=-=== -=== ===-=
http://arcgraph.de/sr/




