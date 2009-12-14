Message-ID: <4B26320E.6050009@ladisch.de>
Date: Mon, 14 Dec 2009 13:39:42 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR packet
	queueing
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ohci_queue_iso_receive_dualbuffer() uses only the size of the indirect
payload to determine the number of descriptors.  When there is no
indirect payload, no DMA descriptors are created, and packet reception
will silently fail.

To fix this, change the while loop to a do-while loop so that at least
one descriptor is created in any case.  This requires adding a special
case for a dual-buffer descriptor without an actual second buffer.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---

 drivers/firewire/ohci.c |   47 +++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 20 deletions(-)

--- linux-2.6/drivers/firewire/ohci.c
+++ linux-2.6/drivers/firewire/ohci.c
@@ -2218,16 +2218,9 @@
 	page     = payload >> PAGE_SHIFT;
 	offset   = payload & ~PAGE_MASK;
 	rest     = p->payload_length;
-	/*
-	 * The controllers I've tested have not worked correctly when
-	 * second_req_count is zero.  Rather than do something we know won't
-	 * work, return an error
-	 */
-	if (rest == 0)
-		return -EINVAL;
 
 	/* FIXME: make packet-per-buffer/dual-buffer a context option */
-	while (rest > 0) {
+	do {
 		d = context_get_descriptors(&ctx->context,
 					    z + header_z, &d_bus);
 		if (d == NULL)
@@ -2247,17 +2240,29 @@
 		db->first_res_count = db->first_req_count;
 		db->first_buffer = cpu_to_le32(d_bus + sizeof(*db));
 
-		if (p->skip && rest == p->payload_length)
-			length = 4;
-		else if (offset + rest < PAGE_SIZE)
-			length = rest;
-		else
-			length = PAGE_SIZE - offset;
-
-		db->second_req_count = cpu_to_le16(length);
-		db->second_res_count = db->second_req_count;
-		page_bus = page_private(buffer->pages[page]);
-		db->second_buffer = cpu_to_le32(page_bus + offset);
+		if (rest > 0) {
+			if (p->skip && rest == p->payload_length)
+				length = 4;
+			else if (offset + rest < PAGE_SIZE)
+				length = rest;
+			else
+				length = PAGE_SIZE - offset;
+
+			db->second_req_count = cpu_to_le16(length);
+			db->second_res_count = db->second_req_count;
+			page_bus = page_private(buffer->pages[page]);
+			db->second_buffer = cpu_to_le32(page_bus + offset);
+		} else {
+			length = 0;
+			/*
+			 * Using a buffer of size 0 would have undefined
+			 * results, so we define a dummy buffer inside the
+			 * header data area.
+			 */
+			db->second_req_count = cpu_to_le16(1);
+			db->second_res_count = db->second_req_count;
+			db->second_buffer = db->first_buffer;
+		}
 
 		if (p->interrupt && length == rest)
 			db->control |= cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
@@ -2267,7 +2272,7 @@
 		rest -= length;
 		if (offset == 0)
 			page++;
-	}
+	} while (rest > 0);
 
 	return 0;
 }



