Date: Thu, 26 Jul 2007 01:37:57 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH 1/6] firewire: fw-sbp2: sanitize list handling
In-Reply-To: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
Message-ID: <tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

This relied on implementation details of list_for_each_entry and was
unreadable.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-sbp2.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

Index: linux/drivers/firewire/fw-sbp2.c
===================================================================
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -291,6 +291,7 @@ sbp2_status_write(struct fw_card *card, 
 	struct sbp2_status status;
 	size_t header_size;
 	unsigned long flags;
+	bool found = false;
 
 	if (tcode != TCODE_WRITE_BLOCK_REQUEST ||
 	    length == 0 || length > sizeof(status)) {
@@ -315,12 +316,13 @@ sbp2_status_write(struct fw_card *card, 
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
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/




