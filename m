From: "Whiting, Mark" <mark.whiting@guidancesoftware.com>
Subject: OHCI bug when PAGE_SIZE is >32K
Date: Fri, 22 May 2015 16:31:19 +0000
Message-ID: <FBBFE249EB65AE4DA87AB1530882E21869D4B0C4@pasmbx02c.guidancesoftware.com>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hello,

I've discovered a bug in the firewire OHCI driver that I've been working on=
 the
last couple days. I think I've figured out the root cause but I'm having so=
me
trouble with the fix. I'm hoping someone here who's more familiar with the
firewire stack can help out.

First, the platform I'm testing this on is a Big Endian 64-bit MIPS process=
or.
Specifically a Cavium OCTEON III 7120. The bug is an inability for the fire=
wire
OHCI driver to handle page sizes larger than 32K. We are currently using 64K
pages and due to forces out of my control (it impacts performance) I can't =
just
reduce the page size.

I've taken a look at the bug at
http://sourceforge.net/p/linux1394/mailman/message/26083755/ as well as the=
 link
to bugzilla contained in that report and it looks like they were never reso=
lved.

The root cause of the problem seems to be the AR/AT context descriptors hav=
e a
16-bit reqCount field. The driver (in AR contexts) sets the reqCount field =
to
cpu_to_le16(PAGE_SIZE). When the page size is 64K it gets trucated and the
reqCount field is set to 0.

In an attempt to fix this I made some changes to how the AR contexts are
created. I added some additional defines and ifdef's to detect when the page
size is larger than 32K. Then I calculate how many descriptors we would nee=
d to
split each page into 32K buffers. Since there's no longer a 1-to-1 mapping
between pages and AR context buffers I also had to make a few small changes=
 to
some of the ar_* functions.

The AT contexts didn't need as many changes since pages are only allocated =
to
hold the descriptors not the actual buffers. I did make a small change to
at_context_queue_packet to check if the payload was larger than 32K and spl=
it it
into multiple descriptors before submitting the context to the host control=
ler.

My application only requires talking to hard drives using the sbp2 driver s=
o I
haven't touched anything in the ISO contexts yet. All of the changes I've m=
ade
so far can be seen in the patch provided at the end.

Before making these changes communication with the firewire drives failed v=
ery
early, I never saw a single AR_req/resp interrupt. This can be seen in the =
log
excerpt below.

  ~ # modprobe sbp2
  ~ # tail -f /var/log/messages &
  ~ # modprobe firewire_ohci debug=3D7
  ~ # Jan  1 00:00:40 Yeti user.warn kernel: [   47.745025] PCI: Enabling d=
evice 0001:03:00.0 (0000 -> 0002)
  Jan  1 00:00:40 Yeti user.notice kernel: [   47.892134] firewire_ohci 000=
1:03:00.0: added OHCI v1.10 device as card 0, 8 IR + 8 IT contexts, quirks =
0x2
  Jan  1 00:00:40 Yeti user.notice kernel: [   47.892236] firewire_ohci 000=
1:03:00.0: IRQ 00010000 selfID
  Jan  1 00:00:40 Yeti user.notice kernel: [   47.892291] firewire_ohci 000=
1:03:00.0: 2 selfIDs, generation 1, local node ID ffc0
  Jan  1 00:00:40 Yeti user.notice kernel: [   47.892304] firewire_ohci 000=
1:03:00.0: selfID 0: 807fcc66, phy 0 [-p-] beta gc=3D63 -3W Lci
  Jan  1 00:00:40 Yeti user.notice kernel: [   47.892321] firewire_ohci 000=
1:03:00.0: selfID 0: 817fc474, phy 1 [-c-] beta gc=3D63 -3W L
  Jan  1 00:00:40 Yeti user.notice kernel: [   48.392342] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:40 Yeti user.notice kernel: [   48.392370] firewire_ohci 000=
1:03:00.0: AT spd 0 tl 18, ffc0 -> ffc1, ack_pending , QR req, fffff0000400
  Jan  1 00:00:40 Yeti user.notice kernel: [   48.392396] firewire_core 000=
1:03:00.0: created device fw0: GUID 7856341278563412, S800
  Jan  1 00:00:45 Yeti user.notice kernel: [   53.402093] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:45 Yeti user.notice kernel: [   53.402115] firewire_ohci 000=
1:03:00.0: AT spd 0 tl 1b, ffc0 -> ffc1, ack_pending , QR req, fffff0000400
  Jan  1 00:00:50 Yeti user.notice kernel: [   58.412092] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:50 Yeti user.notice kernel: [   58.412112] firewire_ohci 000=
1:03:00.0: AT spd 0 tl 1c, ffc0 -> ffc1, ack_pending , QR req, fffff0000400

After making the changes in the provided patch I get the following output.

  ~ # modprobe sbp2
  ~ # tail -f /var/log/messages &
  ~ # modprobe firewire_ohci debug=3D7
  Jan  1 00:00:32 Yeti user.warn kernel: [   39.594538] PCI: Enabling devic=
e 0001:03:00.0 (0000 -> 0002)
  ~ # Jan  1 00:00:32 Yeti user.notice kernel: [   39.738984] firewire_ohci=
 0001:03:00.0: added OHCI v1.10 device as card 0, 8 IR + 8 IT contexts, qui=
rks 0x2
  Jan  1 00:00:32 Yeti user.notice kernel: [   39.739082] firewire_ohci 000=
1:03:00.0: IRQ 00010010 selfID AR_req
  Jan  1 00:00:32 Yeti user.notice kernel: [   39.739114] firewire_ohci 000=
1:03:00.0: AR evt_bus_reset, generation 1
  Jan  1 00:00:32 Yeti user.notice kernel: [   39.739166] firewire_ohci 000=
1:03:00.0: 2 selfIDs, generation 1, local node ID ffc0
  Jan  1 00:00:32 Yeti user.notice kernel: [   39.739180] firewire_ohci 000=
1:03:00.0: selfID 0: 807fcc66, phy 0 [-p-] beta gc=3D63 -3W Lci
  Jan  1 00:00:32 Yeti user.notice kernel: [   39.739197] firewire_ohci 000=
1:03:00.0: selfID 0: 817fc474, phy 1 [-c-] beta gc=3D63 -3W L
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239161] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239188] firewire_ohci 000=
1:03:00.0: AT spd 0 tl 18, ffc0 -> ffc1, ack_pending , QR req, fffff0000400
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239214] firewire_core 000=
1:03:00.0: created device fw0: GUID 7856341278563412, S800
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239703] firewire_ohci 000=
1:03:00.0: IRQ 00000020 AR_resp
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239722] firewire_ohci 000=
1:03:00.0: AR spd 0 tl 18, ffc1 -> ffc0, ack_complete, QR resp =3D 0404ebec
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239753] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:32 Yeti user.notice kernel: [   40.239769] firewire_ohci 000=
1:03:00.0: AT spd 0 tl 1b, ffc0 -> ffc1, ack_pending , QR req, fffff0000404
  ...
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.274128] sd 1:0:0:0: [sda]=
 Cache data unavailable
  Jan  1 00:00:35 Yeti user.err kernel: [   43.274138] sd 1:0:0:0: [sda] As=
suming drive cache: write through
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.292930] firewire_ohci 000=
1:03:00.0: Setting payload descriptors: payload_z=3D1
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.292953] firewire_ohci 000=
1:03:00.0:   [2] req_count=3D2048
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.292976] firewire_ohci 000=
1:03:00.0:   [2] data_address=3Db0115608
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.293015] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.293035] firewire_ohci 000=
1:03:00.0: IRQ 00000020 AR_resp
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.293054] firewire_ohci 000=
1:03:00.0: AT spd 3 tl 27, ffc1 -> ffc0, ack_pending , BW req, fffff0100008=
 8,0
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.293069] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 27, ffc0 -> ffc1, ack_complete, W resp
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.294398] firewire_ohci 000=
1:03:00.0: IRQ 00000010 AR_req
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.294415] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 28, ffc0 -> ffc1, ack_complete, BW req, 000100000000=
 8,0
  Jan  1 00:00:35 Yeti user.notice kernel: [   43.294446] sd 1:0:0:0: [sda]=
 Attached SCSI disk

  ~ # dd if=3D/dev/sda of=3D/dev/null bs=3D512 count=3D1
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596052] firewire_ohci 000=
1:03:00.0: Setting payload descriptors: payload_z=3D1
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596068] firewire_ohci 000=
1:03:00.0:   [2] req_count=3D2048
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596077] firewire_ohci 000=
1:03:00.0:   [2] data_address=3Df0115608
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596112] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596136] firewire_ohci 000=
1:03:00.0: IRQ 00000020 AR_resp
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596158] firewire_ohci 000=
1:03:00.0: AT spd 3 tl 28, ffc1 -> ffc0, ack_pending , BW req, fffff0100008=
 8,0
  Jan  1 00:00:53 Yeti user.notice kernel: [   60.596176] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 28, ffc0 -> ffc1, ack_complete, W resp

The drive is detected and /dev/sda shows up but as soon as I try to read/wr=
ite
it I never get the AR_req interrupt I would expect. When I change the page =
size
to 32K the driver works perfectly and I can read/write the drive just fine.=
 The
log below show the same dd command when the page size is set to 32K.

  ~ # dd if=3D/dev/sda of=3D/dev/null bs=3D512 count=3D1
  1+0 records in
  1+0 records out
  512 bytes (512B) copied, 0.029820 seconds, 16.8KB/s
  ~ # Jan  1 00:00:49 Yeti user.notice kernel: [   56.571940] firewire_ohci=
 0001:03:00.0: Setting payload descriptors: payload_z=3D1
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.571955] firewire_ohci 000=
1:03:00.0:   [2] req_count=3D2048
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.571964] firewire_ohci 000=
1:03:00.0:   [2] data_address=3D30110e07
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.571998] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.572022] firewire_ohci 000=
1:03:00.0: IRQ 00000020 AR_resp
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.572043] firewire_ohci 000=
1:03:00.0: AT spd 3 tl 25, ffc1 -> ffc0, ack_pending , BW req, fffff0100008=
 8,0
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.572061] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 25, ffc0 -> ffc1, ack_complete, W resp
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601331] firewire_ohci 000=
1:03:00.0: IRQ 00000010 AR_req
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601354] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 06, ffc0 -> ffc1, ack_complete, BW req, 000100000000=
 8,0
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601487] firewire_ohci 000=
1:03:00.0: Setting payload descriptors: payload_z=3D1
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601498] firewire_ohci 000=
1:03:00.0:   [2] req_count=3D2048
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601507] firewire_ohci 000=
1:03:00.0:   [2] data_address=3D70110e07
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601534] firewire_ohci 000=
1:03:00.0: IRQ 00000001 AT_req
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601553] firewire_ohci 000=
1:03:00.0: IRQ 00000020 AR_resp
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601572] firewire_ohci 000=
1:03:00.0: AT spd 3 tl 26, ffc1 -> ffc0, ack_pending , BW req, fffff0100008=
 8,0
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.601586] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 26, ffc0 -> ffc1, ack_complete, W resp
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.603077] firewire_ohci 000=
1:03:00.0: IRQ 00000010 AR_req
  Jan  1 00:00:49 Yeti user.notice kernel: [   56.603104] firewire_ohci 000=
1:03:00.0: AR spd 3 tl 28, ffc0 -> ffc1, ack_complete, BW req, 000100000000=
 8,0

So obviously I'm still missing something, I'm hoping one of you can help me=
 out
and point me in the right direction.

Thanks,
Mark Whiting


>>>From a9910b38623f9a5b37b6b097b48d9768718046fd Mon Sep 17 00:00:00 2001
From: Mark Whiting <mark.whiting@guidancesoftware.com>
Date: Mon, 18 May 2015 08:12:59 -0700
Subject: [PATCH] firewire: bugfix attempt for PAGE_SIZE > 32K

---
 drivers/firewire/ohci.c | 88 ++++++++++++++++++++++++++++++++-------------=
----
 1 file changed, 58 insertions(+), 30 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 368fc4c..b99d09c 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -88,10 +88,23 @@ struct descriptor {
 #define COMMAND_PTR(regs)	((regs) + 12)
 #define CONTEXT_MATCH(regs)	((regs) + 16)
=20
-#define AR_BUFFER_SIZE	(32*1024)
-#define AR_BUFFERS_MIN	DIV_ROUND_UP(AR_BUFFER_SIZE, PAGE_SIZE)
-/* we need at least two pages for proper list management */
+#if PAGE_SIZE > (32*1024)
+  #define AT_CTX_BUF_SIZE	(32*1024)
+  #define AR_CTX_BUF_SIZE	(32*1024)
+  #define AR_CTX_PER_PAGE	DIV_ROUND_UP(PAGE_SIZE, AR_CTX_BUF_SIZE)
+#else
+  #define AT_CTX_BUF_SIZE	PAGE_SIZE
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
@@ -99,7 +112,7 @@ struct descriptor {
=20
 struct ar_context {
 	struct fw_ohci *ohci;
-	struct page *pages[AR_BUFFERS];
+	struct page *pages[AR_NUM_PAGES];
 	void *buffer;
 	struct descriptor *descriptors;
 	dma_addr_t descriptors_bus;
@@ -664,7 +677,9 @@ static int ohci_update_phy_reg(struct fw_card *card, in=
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
@@ -673,7 +688,7 @@ static void ar_context_link_page(struct ar_context *ctx=
, unsigned int index)
=20
 	d =3D &ctx->descriptors[index];
 	d->branch_address  &=3D cpu_to_le32(~0xf);
-	d->res_count       =3D  cpu_to_le16(PAGE_SIZE);
+	d->res_count       =3D  cpu_to_le16(AR_CTX_BUF_SIZE);
 	d->transfer_status =3D  0;
=20
 	wmb(); /* finish init of new descriptors before branch_address update */
@@ -691,10 +706,10 @@ static void ar_context_release(struct ar_context *ctx)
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
@@ -748,7 +763,7 @@ static unsigned int ar_search_last_active_buffer(struct=
 ar_context *ctx,
 		 * If the next descriptor is still empty, we must stop at this
 		 * descriptor.
 		 */
-		if (next_res_count =3D=3D cpu_to_le16(PAGE_SIZE)) {
+		if (next_res_count =3D=3D cpu_to_le16(AR_CTX_BUF_SIZE)) {
 			/*
 			 * The exception is when the DMA data for one packet is
 			 * split over three buffers; in this case, the middle
@@ -756,12 +771,12 @@ static unsigned int ar_search_last_active_buffer(stru=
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
@@ -775,8 +790,8 @@ next_buffer_is_active:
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
@@ -794,7 +809,7 @@ static void ar_sync_buffers_for_cpu(struct ar_context *=
ctx,
 	while (i !=3D end_buffer_index) {
 		dma_sync_single_for_cpu(ctx->ohci->card.device,
 					ar_buffer_bus(ctx, i),
-					PAGE_SIZE, DMA_FROM_DEVICE);
+					AR_CTX_BUF_SIZE, DMA_FROM_DEVICE);
 		i =3D ar_next_buffer_index(i);
 	}
 	if (end_buffer_offset > 0)
@@ -930,7 +945,7 @@ static void ar_recycle_buffers(struct ar_context *ctx, =
unsigned int end_buffer)
 	while (i !=3D end_buffer) {
 		dma_sync_single_for_device(ctx->ohci->card.device,
 					   ar_buffer_bus(ctx, i),
-					   PAGE_SIZE, DMA_FROM_DEVICE);
+					   AR_CTX_BUF_SIZE, DMA_FROM_DEVICE);
 		ar_context_link_page(ctx, i);
 		i =3D ar_next_buffer_index(i);
 	}
@@ -949,7 +964,7 @@ static void ar_context_tasklet(unsigned long data)
 	end_buffer_index =3D ar_search_last_active_buffer(ctx,
 							&end_buffer_offset);
 	ar_sync_buffers_for_cpu(ctx, end_buffer_index, end_buffer_offset);
-	end =3D ctx->buffer + end_buffer_index * PAGE_SIZE + end_buffer_offset;
+	end =3D ctx->buffer + end_buffer_index * AR_CTX_BUF_SIZE + end_buffer_off=
set;
=20
 	if (end_buffer_index < ar_first_buffer_index(ctx)) {
 		/*
@@ -958,12 +973,12 @@ static void ar_context_tasklet(unsigned long data)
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
@@ -987,14 +1002,14 @@ static int ar_context_init(struct ar_context *ctx, s=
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
@@ -1008,10 +1023,10 @@ static int ar_context_init(struct ar_context *ctx, =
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
@@ -1021,7 +1036,7 @@ static int ar_context_init(struct ar_context *ctx, st=
ruct fw_ohci *ohci,
=20
 	for (i =3D 0; i < AR_BUFFERS; i++) {
 		d =3D &ctx->descriptors[i];
-		d->req_count      =3D cpu_to_le16(PAGE_SIZE);
+		d->req_count      =3D cpu_to_le16(AR_CTX_BUF_SIZE);
 		d->control        =3D cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						DESCRIPTOR_STATUS |
 						DESCRIPTOR_BRANCH_ALWAYS);
@@ -1302,9 +1317,15 @@ static int at_context_queue_packet(struct context *c=
tx,
 	struct driver_data *driver_data;
 	struct descriptor *d, *last;
 	__le32 *header;
-	int z, tcode;
+	int i, z, payload_z, tcode;
+
+	if (packet->payload_length > 0) {
+		payload_z =3D DIV_ROUND_UP(packet->payload_length, 32*1024);
+	} else {
+		payload_z =3D 1;
+	}
=20
-	d =3D context_get_descriptors(ctx, 4, &d_bus);
+	d =3D context_get_descriptors(ctx, 3 + payload_z, &d_bus);
 	if (d =3D=3D NULL) {
 		packet->ack =3D RCODE_SEND_ERROR;
 		return -1;
@@ -1392,10 +1413,17 @@ static int at_context_queue_packet(struct context *=
ctx,
 			payload_bus =3D d_bus + 3 * sizeof(*d);
 		}
=20
-		d[2].req_count    =3D cpu_to_le16(packet->payload_length);
-		d[2].data_address =3D cpu_to_le32(payload_bus);
-		last =3D &d[2];
-		z =3D 3;
+		ohci_notice(ohci, "Setting payload descriptors: payload_z=3D%d\n", paylo=
ad_z);
+		for (i=3D0; i<payload_z; i++) {
+			d[2+i].req_count =3D
+				cpu_to_le16(min((size_t)(32*1024),
+					    packet->payload_length - (i*32*1024)));
+			d[2+i].data_address =3D cpu_to_le32(payload_bus + (i * 32*1024));
+			ohci_notice(ohci, "  [%d] req_count=3D%u", 2+i, d[2+i].req_count);
+			ohci_notice(ohci, "  [%d] data_address=3D%x", 2+i, d[2+i].data_address);
+		}
+		last =3D &d[2+(payload_z-1)];
+		z =3D 2 + payload_z;
 	} else {
 		last =3D &d[0];
 		z =3D 2;
@@ -1414,7 +1442,7 @@ static int at_context_queue_packet(struct context *ct=
x,
 		return -1;
 	}
=20
-	context_append(ctx, d, z, 4 - z);
+	context_append(ctx, d, z, (3 + payload_z) - z);
=20
 	if (ctx->running)
 		reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
--=20
1.9.0




