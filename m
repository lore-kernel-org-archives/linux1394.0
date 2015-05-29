From: "Whiting, Mark" <mark.whiting@guidancesoftware.com>
Subject: [PATCH 1/3] firewire: Fixed async contexts in the OHCI driver when
	PAGE_SIZE>32K
Date: Fri, 29 May 2015 15:18:53 +0000
Message-ID: <FBBFE249EB65AE4DA87AB1530882E21869D4B5CD@pasmbx02c.guidancesoftware.com>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

The OCHI asynchronous receive DMA context descriptors use a 16-bit field to
store the length of the buffer it points to. The OHCI driver was using one =
page
per descriptor. This was causing issues with pages larger than 32K because =
when
PAGE_SIZE was truncated to 16 bits the resulting length was zero. This comm=
it
adds logic to detect when PAGE_SIZE is larger than 32K and it splits each p=
age
allocated into multiple descriptors.
---
 drivers/firewire/ohci.c | 59 ++++++++++++++++++++++++++++++---------------=
----
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 368fc4c..1ff5302 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -88,10 +88,21 @@ struct descriptor {
 #define COMMAND_PTR(regs)	((regs) + 12)
 #define CONTEXT_MATCH(regs)	((regs) + 16)
=20
-#define AR_BUFFER_SIZE	(32*1024)
-#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, PAGE_SIZE)
-/* we need at least two pages for proper list management */
+#if PAGE_SIZE > (32*1024)
+  #define AR_CTX_BUF_SIZE	(32*1024)
+  #define AR_CTX_PER_PAGE	DIV_ROUND_UP(PAGE_SIZE, AR_CTX_BUF_SIZE)
+#else
+  #define AR_CTX_BUF_SIZE	PAGE_SIZE
+  #define AR_CTX_PER_PAGE	(1)
+#endif
+
+#define AR_BUFFER_SIZE		(32*1024)
+
+#define AR_NUM_PAGES_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, PAGE_SIZE)
+#define AR_BUFFERS_MIN		(AR_NUM_PAGES_MIN * AR_CTX_PER_PAGE)
+
 #define AR_BUFFERS	(AR_BUFFERS_MIN >=3D 2 ? AR_BUFFERS_MIN : 2)
+#define AR_NUM_PAGES	(AR_BUFFERS / AR_CTX_PER_PAGE)
=20
 #define MAX_ASYNC_PAYLOAD	4096
 #define MAX_AR_PACKET_SIZE	(16 + MAX_ASYNC_PAYLOAD + 4)
@@ -99,7 +110,7 @@ struct descriptor {
=20
 struct ar_context {
 	struct fw_ohci *ohci;
-	struct page *pages[AR_BUFFERS];
+	struct page *pages[AR_NUM_PAGES];
 	void *buffer;
 	struct descriptor *descriptors;
 	dma_addr_t descriptors_bus;
@@ -664,7 +675,9 @@ static int ohci_update_phy_reg(struct fw_card *card, in=
t addr,
=20
 static inline dma_addr_t ar_buffer_bus(struct ar_context *ctx, unsigned in=
t i)
 {
-	return page_private(ctx->pages[i]);
+	const unsigned int idx =3D i / AR_CTX_PER_PAGE;
+	const dma_addr_t offset =3D (i % AR_CTX_PER_PAGE) * AR_CTX_BUF_SIZE;
+	return page_private(ctx->pages[idx]) + offset;
 }
=20
 static void ar_context_link_page(struct ar_context *ctx, unsigned int inde=
x)
@@ -673,7 +686,7 @@ static void ar_context_link_page(struct ar_context *ctx=
, unsigned int index)
=20
 	d =3D &ctx->descriptors[index];
 	d->branch_address  &=3D cpu_to_le32(~0xf);
-	d->res_count       =3D  cpu_to_le16(PAGE_SIZE);
+	d->res_count       =3D  cpu_to_le16(AR_CTX_BUF_SIZE);
 	d->transfer_status =3D  0;
=20
 	wmb(); /* finish init of new descriptors before branch_address update */
@@ -691,10 +704,10 @@ static void ar_context_release(struct ar_context *ctx)
=20
 	vunmap(ctx->buffer);
=20
-	for (i =3D 0; i < AR_BUFFERS; i++)
+	for (i =3D 0; i < AR_NUM_PAGES; i++)
 		if (ctx->pages[i]) {
 			dma_unmap_page(ctx->ohci->card.device,
-				       ar_buffer_bus(ctx, i),
+				       ar_buffer_bus(ctx, i * AR_CTX_PER_PAGE),
 				       PAGE_SIZE, DMA_FROM_DEVICE);
 			__free_page(ctx->pages[i]);
 		}
@@ -748,7 +761,7 @@ static unsigned int ar_search_last_active_buffer(struct=
 ar_context *ctx,
 		 * If the next descriptor is still empty, we must stop at this
 		 * descriptor.
 		 */
-		if (next_res_count =3D=3D cpu_to_le16(PAGE_SIZE)) {
+		if (next_res_count =3D=3D cpu_to_le16(AR_CTX_BUF_SIZE)) {
 			/*
 			 * The exception is when the DMA data for one packet is
 			 * split over three buffers; in this case, the middle
@@ -756,12 +769,12 @@ static unsigned int ar_search_last_active_buffer(stru=
ct ar_context *ctx,
 			 * controller and look still empty, and we have to peek
 			 * at the third one.
 			 */
-			if (MAX_AR_PACKET_SIZE > PAGE_SIZE && i !=3D last) {
+			if (MAX_AR_PACKET_SIZE > AR_CTX_BUF_SIZE && i !=3D last) {
 				next_i =3D ar_next_buffer_index(next_i);
 				rmb();
 				next_res_count =3D ACCESS_ONCE(
 					ctx->descriptors[next_i].res_count);
-				if (next_res_count !=3D cpu_to_le16(PAGE_SIZE))
+				if (next_res_count !=3D cpu_to_le16(AR_CTX_BUF_SIZE))
 					goto next_buffer_is_active;
 			}
=20
@@ -775,8 +788,8 @@ next_buffer_is_active:
=20
 	rmb(); /* read res_count before the DMA data */
=20
-	*buffer_offset =3D PAGE_SIZE - le16_to_cpu(res_count);
-	if (*buffer_offset > PAGE_SIZE) {
+	*buffer_offset =3D AR_CTX_BUF_SIZE - le16_to_cpu(res_count);
+	if (*buffer_offset > AR_CTX_BUF_SIZE) {
 		*buffer_offset =3D 0;
 		ar_context_abort(ctx, "corrupted descriptor");
 	}
@@ -794,7 +807,7 @@ static void ar_sync_buffers_for_cpu(struct ar_context *=
ctx,
 	while (i !=3D end_buffer_index) {
 		dma_sync_single_for_cpu(ctx->ohci->card.device,
 					ar_buffer_bus(ctx, i),
-					PAGE_SIZE, DMA_FROM_DEVICE);
+					AR_CTX_BUF_SIZE, DMA_FROM_DEVICE);
 		i =3D ar_next_buffer_index(i);
 	}
 	if (end_buffer_offset > 0)
@@ -930,7 +943,7 @@ static void ar_recycle_buffers(struct ar_context *ctx, =
unsigned int end_buffer)
 	while (i !=3D end_buffer) {
 		dma_sync_single_for_device(ctx->ohci->card.device,
 					   ar_buffer_bus(ctx, i),
-					   PAGE_SIZE, DMA_FROM_DEVICE);
+					   AR_CTX_BUF_SIZE, DMA_FROM_DEVICE);
 		ar_context_link_page(ctx, i);
 		i =3D ar_next_buffer_index(i);
 	}
@@ -949,7 +962,7 @@ static void ar_context_tasklet(unsigned long data)
 	end_buffer_index =3D ar_search_last_active_buffer(ctx,
 							&end_buffer_offset);
 	ar_sync_buffers_for_cpu(ctx, end_buffer_index, end_buffer_offset);
-	end =3D ctx->buffer + end_buffer_index * PAGE_SIZE + end_buffer_offset;
+	end =3D ctx->buffer + end_buffer_index * AR_CTX_BUF_SIZE + end_buffer_off=
set;
=20
 	if (end_buffer_index < ar_first_buffer_index(ctx)) {
 		/*
@@ -958,12 +971,12 @@ static void ar_context_tasklet(unsigned long data)
 		 * wraps around, its tail will be visible after the buffer end
 		 * because the buffer start pages are mapped there again.
 		 */
-		void *buffer_end =3D ctx->buffer + AR_BUFFERS * PAGE_SIZE;
+		void *buffer_end =3D ctx->buffer + AR_BUFFERS * AR_CTX_BUF_SIZE;
 		p =3D handle_ar_packets(ctx, p, buffer_end);
 		if (p < buffer_end)
 			goto error;
 		/* adjust p to point back into the actual buffer */
-		p -=3D AR_BUFFERS * PAGE_SIZE;
+		p -=3D AR_BUFFERS * AR_CTX_BUF_SIZE;
 	}
=20
 	p =3D handle_ar_packets(ctx, p, end);
@@ -987,14 +1000,14 @@ static int ar_context_init(struct ar_context *ctx, s=
truct fw_ohci *ohci,
 {
 	unsigned int i;
 	dma_addr_t dma_addr;
-	struct page *pages[AR_BUFFERS + AR_WRAPAROUND_PAGES];
+	struct page *pages[AR_NUM_PAGES + AR_WRAPAROUND_PAGES];
 	struct descriptor *d;
=20
 	ctx->regs        =3D regs;
 	ctx->ohci        =3D ohci;
 	tasklet_init(&ctx->tasklet, ar_context_tasklet, (unsigned long)ctx);
=20
-	for (i =3D 0; i < AR_BUFFERS; i++) {
+	for (i =3D 0; i < AR_NUM_PAGES; i++) {
 		ctx->pages[i] =3D alloc_page(GFP_KERNEL | GFP_DMA32);
 		if (!ctx->pages[i])
 			goto out_of_memory;
@@ -1008,10 +1021,10 @@ static int ar_context_init(struct ar_context *ctx, =
struct fw_ohci *ohci,
 		set_page_private(ctx->pages[i], dma_addr);
 	}
=20
-	for (i =3D 0; i < AR_BUFFERS; i++)
+	for (i =3D 0; i < AR_NUM_PAGES; i++)
 		pages[i]              =3D ctx->pages[i];
 	for (i =3D 0; i < AR_WRAPAROUND_PAGES; i++)
-		pages[AR_BUFFERS + i] =3D ctx->pages[i];
+		pages[AR_NUM_PAGES + i] =3D ctx->pages[i];
 	ctx->buffer =3D vmap(pages, ARRAY_SIZE(pages), VM_MAP, PAGE_KERNEL);
 	if (!ctx->buffer)
 		goto out_of_memory;
@@ -1021,7 +1034,7 @@ static int ar_context_init(struct ar_context *ctx, st=
ruct fw_ohci *ohci,
=20
 	for (i =3D 0; i < AR_BUFFERS; i++) {
 		d =3D &ctx->descriptors[i];
-		d->req_count      =3D cpu_to_le16(PAGE_SIZE);
+		d->req_count      =3D cpu_to_le16(AR_CTX_BUF_SIZE);
 		d->control        =3D cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						DESCRIPTOR_STATUS |
 						DESCRIPTOR_BRANCH_ALWAYS);
--=20
1.9.0



