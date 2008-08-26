Subject: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
Date: Mon, 25 Aug 2008 22:01:27 -0700
Message-Id: <1219726887.9741.32.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

From: David Moore <dcm@acm.org>

This is part 3 in a series of patches that moves much of the work of
isochronous packet reception into user-context and does payload
consolidation of packets received in packet-per-buffer mode so that
there are no gaps between packets -- much like dual-buffer mode.

This final patch adds code to memmove packet-per-buffer payloads so that
they are end-to-end, even if the packets themselves vary in length.
This makes packet-per-buffer mode behave more like dual-buffer mode and
allows us to claim a consistent API even though the underlying capture
mode of the OHCI card may be vary from controller to controller.  This
memmove takes place in user-context using the new plumbing provided by
the previous two patches.  The packet consolidation takes place
per-interrupt, and the first packet of an interrupt will never be moved
prior to its starting point.  Thus, there can be a memory gap between
the packet that triggers an interrupt and the packet that follows.

Note that even with this change, packet-per-packet mode and dual-buffer
still do not behave identically.  For example, dual-buffer will continue
to fill its payload until a given total length of data is received,
while packet-per-buffer will fill its payload until a given number of
packets are received.  This ambiguity will need to be addressed through
careful documentation of the API, but should not pose a problem for
user-space as long as application writers correctly interpret the
results of the iso interrupt event.

Signed-off-by: David Moore <dcm@acm.org>
---
 drivers/firewire/fw-ohci.c |  117 +++++++++++++++++++++++++++++++++++++++-----
 1 files changed, 104 insertions(+), 13 deletions(-)

Stefan, I will provide a patch soon that provides updated documentation
in firewire-cdev.h.  I will also be producing a patch that allows
user-space to explicitly request packet-per-buffer mode with no packet
consolidation, for those applications where such a mode is preferred.

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index 34ee3ff..eead697 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -2348,24 +2348,94 @@ dequeue_it(struct iso_context *ctx, struct descriptor *d,
 	return 1;
 }
 
+/*
+ * descriptor_marker keeps track of the "head" pointer into the descriptors
+ * when consolidating payloads from packet-per-buffer to emulate dual-buffer.
+ * We need to keep track of the descriptor itself as well as an offset into
+ * that descriptor.
+ */
+struct descriptor_marker {
+	size_t len;
+	struct descriptor *pd, *last;
+	struct descriptor_buffer *desc;
+	void *buf;
+	int payload;
+	struct page **pages;
+	int finished;
+};
+
 static int
-dequeue_ir_packet_per_buffer(struct iso_context *ctx,
-		struct descriptor *d, struct descriptor *last, u32 *cycle)
+next_descriptor_marker(struct descriptor_marker *head)
 {
-	struct descriptor *pd;
-	void *p;
-
-	for (pd = d; pd <= last; pd++) {
-		if (pd->transfer_status)
-			break;
+	int page, offset;
+	while (head->pd->transfer_status) {
+		if (le16_to_cpu(head->last->control) & DESCRIPTOR_IRQ_ALWAYS) {
+			head->finished = 1;
+			return 0;
+		}
+		head->pd = next_descriptor(&head->last, &head->desc);
+		if (!head->pd) {
+			fw_notify("Unexpected end of descriptor list "
+					"during ppb dequeue\n");
+			return -1;
+		}
+		head->payload = *(u32 *) (head->last + 1);
 	}
-	if (pd > last) {
-		/* Descriptor(s) not done yet, stop iteration */
-		fw_notify("pp unfilled descriptor on dequeue -- bad\n");
+	if (head->pd == head->last) {
+		fw_notify("Unexpected unfilled descriptor during ppb "
+				"dequeue\n");
 		return -1;
 	}
+	head->pd++;
+	head->len = le16_to_cpu(head->pd->req_count);
+	if (head->pd->transfer_status)
+		head->len -= le16_to_cpu(head->pd->res_count);
+
+	page   = head->payload >> PAGE_SHIFT;
+	offset = head->payload & ~PAGE_MASK;
+	head->buf  = page_address(head->pages[page]) + offset;
+	return 0;
+}
+
+static int
+incr_descriptor_marker(struct descriptor_marker *head, size_t size)
+{
+	head->len -= size;
+	head->payload += size;
+	if (head->len == 0)
+		return next_descriptor_marker(head);
+
+	head->buf += size;
+	return 0;
+}
+
+static int
+dequeue_ir_packet_per_buffer(struct iso_context *ctx,
+		struct descriptor *d, struct descriptor *last, u32 *cycle,
+		struct descriptor_marker *head)
+{
+	struct descriptor *pd;
+	void *p = last + 1;
+
+	/* Consolidate payloads to emulate dual-buffer */
+	int payload = *(u32 *) p;
+	for (pd = d + 1; pd <= last && !head->finished; pd++) {
+		int page   = payload >> PAGE_SHIFT;
+		int offset = payload & ~PAGE_MASK;
+		void *out  = page_address(head->pages[page]) + offset;
+		size_t length = le16_to_cpu(pd->req_count);
+		while (length && !head->finished) {
+			int size = min(length, head->len);
+			if (out != head->buf)
+				memmove(out, head->buf, size);
+			length -= size;
+			out += size;
+			payload += size;
+			if (incr_descriptor_marker(head, size) < 0)
+				return -1;
+		}
+	}
 
-	p = last + 1;
 	p += 4;
 	copy_iso_headers(ctx, p);
 
@@ -2416,6 +2486,7 @@ ohci_dequeue_iso(struct fw_iso_context *base, struct fw_iso_buffer *buffer,
 	struct descriptor *d, *last;
 	struct descriptor_buffer *desc;
 	int res;
+	struct descriptor_marker head;
 
 	ctx->header = header;
 	ctx->header_length = 0;
@@ -2424,13 +2495,33 @@ ohci_dequeue_iso(struct fw_iso_context *base, struct fw_iso_buffer *buffer,
 	desc = list_first_entry(&ctx->context.buffer_list,
 			struct descriptor_buffer, list);
 	last = ctx->context.last_dequeued;
+
+	if (base->type == FW_ISO_CONTEXT_RECEIVE &&
+			!ctx->context.ohci->use_dualbuffer) {
+		/*
+		 * Initialize the head marker when consolidating
+		 * packet-per-buffer buffers to emulate dual-buffer.  The
+		 * last descriptor is modified so that next_descriptor_marker
+		 * does the right thing.
+		 */
+		last->transfer_status = 1;
+		last->control = 0;
+		head.finished = 0;
+		head.pd = head.last = last;
+		head.desc = desc;
+		head.pages = buffer->pages;
+		if (next_descriptor_marker(&head) < 0)
+			return -1;
+	}
+
 	while ((d = next_descriptor(&last, &desc))) {
 		if (base->type == FW_ISO_CONTEXT_TRANSMIT)
 			res = dequeue_it(ctx, d, last, cycle);
 		else if (ctx->context.ohci->use_dualbuffer)
 			res = dequeue_ir_dualbuffer(ctx, d, last, cycle);
 		else
-			res = dequeue_ir_packet_per_buffer(ctx, d, last, cycle);
+			res = dequeue_ir_packet_per_buffer(ctx, d, last,
+					cycle, &head);
 
 		if (res < 0)
 			return -1;
-- 
1.5.5.1






