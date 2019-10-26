From: Forest Crossman <cyrozap@gmail.com>
Subject: [PATCH] firewire: ohci: Fix driver for systems with a page size >=64k
Date: Sat, 26 Oct 2019 03:20:29 -0500
Message-Id: <20191026082029.10358-2-cyrozap@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

While testing a FireWire card on a POWER9 system, I discovered that
while the card was detected by the driver properly, devices plugged into
the card would get enumerated but fail to function. More specifically,
the devices would fail to respond to requests, and userspace programs
would report timeouts when trying to interact with those devices.

Upon investigation, I found that the firewire_ohci module was setting
some request and response sizes to the PAGE_SIZE of the kernel. This
would not be a problem normally, but because the field that holds the
request/response size is mandated by the OHCI spec to be only 16 bits
wide, the field was really getting set to (PAGE_SIZE & 0xffff), so on
kernels with a page size of 64k like my POWER9 system that meant that
the size of these requests/responses was getting set to zero--hence the
apparent lack of response from the devices.

To fix this, per the spec I capped the maximum size of requests and
responses to the maximum the OHCI spec supports, which is 0xfffc
(65532) bytes. The way I did this ends up wasting (PAGE_SIZE - 0xfffc)
bytes for each data buffer, so it won't be very memory-efficient on
systems with very large pages (e.g., 1 MB+), but since I don't have any
systems like that to test on, and since this driver wouldn't have worked
for those kinds of systems at all without these changes anyways, I
think this is fix is "good enough" for now. After all, working
inefficiently is better than not working at all, and we can always
improve the efficiency later if we need to.

Tested using a TI XIO2213B-based FireWire card with both an Apple iSight
and a Canopus ADVC-100.

Signed-off-by: Forest Crossman <cyrozap@gmail.com>
---
 drivers/firewire/ohci.c | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 50d49dc09d69..1de17b33b10e 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -75,14 +75,23 @@ struct descriptor {
 #define COMMAND_PTR(regs)	((regs) + 12)
 #define CONTEXT_MATCH(regs)	((regs) + 16)
 
+/*
+ * OHCI Specification, Release 1.1: 3.3.1 FIFO Implementation (informative)
+ *
+ * reqCount can be at most 65,532 (0xfffc) bytes, since it's quadlet-aligned
+ * (4-byte aligned) and limited to 16 bits.
+ */
+#define REQ_COUNT_MAX 0xfffc
+#define REQ_COUNT_SIZE (PAGE_SIZE >= REQ_COUNT_MAX ? REQ_COUNT_MAX : PAGE_SIZE)
+
 #define AR_BUFFER_SIZE	(32*1024)
-#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, PAGE_SIZE)
+#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, REQ_COUNT_SIZE)
 /* we need at least two pages for proper list management */
 #define AR_BUFFERS	(AR_BUFFERS_MIN >= 2 ? AR_BUFFERS_MIN : 2)
 
-#define MAX_ASYNC_PAYLOAD	4096
+#define MAX_ASYNC_PAYLOAD	REQ_COUNT_SIZE
 #define MAX_AR_PACKET_SIZE	(16 + MAX_ASYNC_PAYLOAD + 4)
-#define AR_WRAPAROUND_PAGES	DIV_ROUND_UP(MAX_AR_PACKET_SIZE, PAGE_SIZE)
+#define AR_WRAPAROUND_PAGES	DIV_ROUND_UP(MAX_AR_PACKET_SIZE, REQ_COUNT_SIZE)
 
 struct ar_context {
 	struct fw_ohci *ohci;
@@ -660,7 +669,7 @@ static void ar_context_link_page(struct ar_context *ctx, unsigned int index)
 
 	d = &ctx->descriptors[index];
 	d->branch_address  &= cpu_to_le32(~0xf);
-	d->res_count       =  cpu_to_le16(PAGE_SIZE);
+	d->res_count       =  cpu_to_le16(REQ_COUNT_SIZE);
 	d->transfer_status =  0;
 
 	wmb(); /* finish init of new descriptors before branch_address update */
@@ -734,7 +743,7 @@ static unsigned int ar_search_last_active_buffer(struct ar_context *ctx,
 		 * If the next descriptor is still empty, we must stop at this
 		 * descriptor.
 		 */
-		if (next_res_count == cpu_to_le16(PAGE_SIZE)) {
+		if (next_res_count == cpu_to_le16(REQ_COUNT_SIZE)) {
 			/*
 			 * The exception is when the DMA data for one packet is
 			 * split over three buffers; in this case, the middle
@@ -742,11 +751,11 @@ static unsigned int ar_search_last_active_buffer(struct ar_context *ctx,
 			 * controller and look still empty, and we have to peek
 			 * at the third one.
 			 */
-			if (MAX_AR_PACKET_SIZE > PAGE_SIZE && i != last) {
+			if (MAX_AR_PACKET_SIZE > REQ_COUNT_SIZE && i != last) {
 				next_i = ar_next_buffer_index(next_i);
 				rmb();
 				next_res_count = READ_ONCE(ctx->descriptors[next_i].res_count);
-				if (next_res_count != cpu_to_le16(PAGE_SIZE))
+				if (next_res_count != cpu_to_le16(REQ_COUNT_SIZE))
 					goto next_buffer_is_active;
 			}
 
@@ -760,8 +769,8 @@ static unsigned int ar_search_last_active_buffer(struct ar_context *ctx,
 
 	rmb(); /* read res_count before the DMA data */
 
-	*buffer_offset = PAGE_SIZE - le16_to_cpu(res_count);
-	if (*buffer_offset > PAGE_SIZE) {
+	*buffer_offset = REQ_COUNT_SIZE - le16_to_cpu(res_count);
+	if (*buffer_offset > REQ_COUNT_SIZE) {
 		*buffer_offset = 0;
 		ar_context_abort(ctx, "corrupted descriptor");
 	}
@@ -1006,7 +1015,7 @@ static int ar_context_init(struct ar_context *ctx, struct fw_ohci *ohci,
 
 	for (i = 0; i < AR_BUFFERS; i++) {
 		d = &ctx->descriptors[i];
-		d->req_count      = cpu_to_le16(PAGE_SIZE);
+		d->req_count      = cpu_to_le16(REQ_COUNT_SIZE);
 		d->control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						DESCRIPTOR_STATUS |
 						DESCRIPTOR_BRANCH_ALWAYS);
-- 
2.20.1




