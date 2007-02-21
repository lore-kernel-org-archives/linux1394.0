Date: Wed, 21 Feb 2007 13:17:47 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Juju isochronous receive
In-Reply-To: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
Message-ID: <tkrat.50be73fbcb0c7347@s5r6.in-berlin.de>
References: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On 16 Feb, Kristian H=F8gsberg wrote:
> Here's comes another patch bomb.  I'm about to send out a series of 17
> patches (2890 lines total) implementing isochronous receive in the new
> firewire stack.

Committed to linux1394-2.6.git.
I also pushed out the following trivial patch:


Date: Wed Feb 21 13:05:10 CET 2007
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: adjust whitespace

Remove space before tab and trailing whitespace.
Unify indentation of goto target labels.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-device.c |    6 ++--
 drivers/firewire/fw-ohci.c   |   46 ++++++++++++++++-------------------
 2 files changed, 25 insertions(+), 27 deletions(-)

Index: linux-2.6.20/drivers/firewire/fw-device.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux-2.6.20.orig/drivers/firewire/fw-device.c
+++ linux-2.6.20/drivers/firewire/fw-device.c
@@ -145,7 +145,7 @@ fw_unit_uevent(struct device *dev, char=20
 			   "MODALIAS=3D%s", modalias))
 		return -ENOMEM;
=20
-      out:
+ out:
 	envp[i] =3D NULL;
=20
 	return 0;
@@ -511,9 +511,9 @@ static void fw_device_init(struct work_s
=20
 	return;
=20
-      error_with_device:
+ error_with_device:
 	device_del(&device->device);
-      error:
+ error:
 	cdev_del(&device->cdev);
 	unregister_chrdev_region(device->device.devt, 1);
 	put_device(&device->device);
Index: linux-2.6.20/drivers/firewire/fw-ohci.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux-2.6.20.orig/drivers/firewire/fw-ohci.c
+++ linux-2.6.20/drivers/firewire/fw-ohci.c
@@ -96,9 +96,9 @@ typedef int (*descriptor_callback_t)(str
 				     struct descriptor *d,
 				     struct descriptor *last);
 struct context {
- 	struct fw_ohci *ohci;
+	struct fw_ohci *ohci;
 	u32 regs;
-=20
+
 	struct descriptor *buffer;
 	dma_addr_t buffer_bus;
 	size_t buffer_size;
@@ -109,10 +109,8 @@ struct context {
=20
 	descriptor_callback_t callback;
=20
- 	struct tasklet_struct tasklet;
+	struct tasklet_struct tasklet;
 };
-=20
-
=20
 struct at_context {
 	struct fw_ohci *ohci;
@@ -434,7 +432,7 @@ ar_context_init(struct ar_context *ctx,=20
=20
 	return 0;
 }
-=20
+
 static void context_tasklet(unsigned long data)
 {
 	struct context *ctx =3D (struct context *) data;
@@ -1269,7 +1267,7 @@ ohci_enable_phys_dma(struct fw_card *car
 	spin_unlock_irqrestore(&ohci->lock, flags);
 	return retval;
 }
-=20
+
 static int handle_ir_bufferfill_packet(struct context *context,
 				       struct descriptor *d,
 				       struct descriptor *last)
@@ -1324,7 +1322,7 @@ static int handle_it_packet(struct conte
 {
 	struct iso_context *ctx =3D
 		container_of(context, struct iso_context, context);
-=20
+
 	if (last->transfer_status =3D=3D 0)
 		/* This descriptor isn't done yet, stop iteration. */
 		return 0;
@@ -1352,8 +1350,8 @@ ohci_allocate_iso_context(struct fw_card
 		list =3D ohci->it_context_list;
 		callback =3D handle_it_packet;
 	} else {
- 		mask =3D &ohci->ir_context_mask;
- 		list =3D ohci->ir_context_list;
+		mask =3D &ohci->ir_context_mask;
+		list =3D ohci->ir_context_list;
 		if (header_size > 0)
 			callback =3D handle_ir_dualbuffer_packet;
 		else
@@ -1373,11 +1371,11 @@ ohci_allocate_iso_context(struct fw_card
 	if (index < 0)
 		return ERR_PTR(-EBUSY);
=20
- 	if (type =3D=3D FW_ISO_CONTEXT_TRANSMIT)
- 		regs =3D OHCI1394_IsoXmitContextBase(index);
- 	else
- 		regs =3D OHCI1394_IsoRcvContextBase(index);
-=20
+	if (type =3D=3D FW_ISO_CONTEXT_TRANSMIT)
+		regs =3D OHCI1394_IsoXmitContextBase(index);
+	else
+		regs =3D OHCI1394_IsoRcvContextBase(index);
+
 	ctx =3D &list[index];
 	memset(ctx, 0, sizeof *ctx);
 	ctx->header_length =3D 0;
@@ -1404,7 +1402,7 @@ ohci_allocate_iso_context(struct fw_card
=20
 static int ohci_start_iso(struct fw_iso_context *base, s32 cycle)
 {
- 	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
+	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
 	struct fw_ohci *ohci =3D ctx->context.ohci;
 	u32 cycle_match =3D 0, mode;
 	int index;
@@ -1439,7 +1437,7 @@ static int ohci_start_iso(struct fw_iso_
 static int ohci_stop_iso(struct fw_iso_context *base)
 {
 	struct fw_ohci *ohci =3D fw_ohci(base->card);
- 	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
+	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
 	int index;
=20
 	if (ctx->base.type =3D=3D FW_ISO_CONTEXT_TRANSMIT) {
@@ -1458,7 +1456,7 @@ static int ohci_stop_iso(struct fw_iso_c
 static void ohci_free_iso_context(struct fw_iso_context *base)
 {
 	struct fw_ohci *ohci =3D fw_ohci(base->card);
- 	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
+	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
 	unsigned long flags;
 	int index;
=20
@@ -1485,7 +1483,7 @@ ohci_queue_iso_transmit(struct fw_iso_co
 			struct fw_iso_buffer *buffer,
 			unsigned long payload)
 {
- 	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
+	struct iso_context *ctx =3D container_of(base, struct iso_context, base);
 	struct descriptor *d, *last, *pd;
 	struct fw_iso_packet *p;
 	__le32 *header;
@@ -1575,7 +1573,7 @@ ohci_queue_iso_transmit(struct fw_iso_co
=20
 	return 0;
 }
-=20
+
 static int
 setup_wait_descriptor(struct context *ctx)
 {
@@ -1609,7 +1607,7 @@ ohci_queue_iso_receive_dualbuffer(struct
 	dma_addr_t d_bus, page_bus;
 	u32 z, header_z, length, rest;
 	int page, offset;
-=20
+
 	/* FIXME: Cycle lost behavior should be configurable: lose
 	 * packet, retransmit or terminate.. */
=20
@@ -1641,7 +1639,7 @@ ohci_queue_iso_receive_dualbuffer(struct
 		db->first_req_count =3D cpu_to_le16(p->header_length);
 		db->first_res_count =3D db->first_req_count;
 		db->first_buffer =3D cpu_to_le32(d_bus + sizeof *db);
-=09=09
+
 		if (offset + rest < PAGE_SIZE)
 			length =3D rest;
 		else
@@ -1675,7 +1673,7 @@ ohci_queue_iso_receive_bufferfill(struct
 	dma_addr_t d_bus, page_bus;
 	u32 length, rest;
 	int page, offset;
-=20
+
 	page   =3D payload >> PAGE_SHIFT;
 	offset =3D payload & ~PAGE_MASK;
 	rest   =3D packet->payload_length;
@@ -1691,7 +1689,7 @@ ohci_queue_iso_receive_bufferfill(struct
 		d->control =3D cpu_to_le16(descriptor_input_more |
 					 descriptor_status |
 					 descriptor_branch_always);
-=09=09
+
 		if (offset + rest < PAGE_SIZE)
 			length =3D rest;
 		else



--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D- =3D-=3D-=3D
http://arcgraph.de/sr/




