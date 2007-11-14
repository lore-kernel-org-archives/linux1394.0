Message-ID: <473B8193.4020503@redhat.com>
Date: Wed, 14 Nov 2007 18:15:31 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigFCC042D1B6A02FCC68066424"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFCC042D1B6A02FCC68066424
Content-Type: multipart/mixed; boundary="------------090606080107060706010703"

This is a multi-part message in MIME format.
--------------090606080107060706010703
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hey all,

This is an initial cut of Isochronous Receive support via OHCI 1.0
controllers for the juju FireWire stack.

While buffer-fill IR mode would seem to be a bit better than
packet-per-buffer IR mode for OHCI 1.0 controllers, the approach taken
here was to use packet-per-buffer. It turned out to be a bit difficult
(if not impossible) with buffer-fill to maintain the same API for both
OHCI 1.0 and 1.1, so with this approach, no changes are needed to the
juju-enabled userspace to get dv capture working, just this patch.

Of course, I wouldn't yet call it perfect, as my captures (via dvgrab
and kino) tend to have a touch more artifacts in them than with a 1.1
controller in the same system and I see the occasional packet dropped,
but its still a lot better than nothing, eh?

So yeah, this is pretty well functional, but could probably use some
more eyes to help improve it further, so here it is...

--=20
Jarod Wilson
jwilson@redhat.com


--------------090606080107060706010703
Content-Type: text/x-patch;
 name="linux1394-2.6-ohci-1.0-iso-receive.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
	filename="linux1394-2.6-ohci-1.0-iso-receive.patch"

Add initial support Isochronous Receive with OHCI 1.0 FireWire controller=
s
controllers to juju FireWire stack.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-ohci.c |  179 ++++++++++++++++++++++++++++++++++++++=
+++---
 1 files changed, 169 insertions(+), 10 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index c9b9081..093f22c 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -73,6 +73,13 @@ struct db_descriptor {
 	__le32 reserved1;
 } __attribute__((aligned(16)));
=20
+struct ppb_context {
+	/* the userspace buffer */
+	u64 buffer;
+	/* ofset into userspace buffer to put data, 0 to append */
+	u32 data_start;
+};
+
 #define CONTROL_SET(regs)	(regs)
 #define CONTROL_CLEAR(regs)	((regs) + 4)
 #define COMMAND_PTR(regs)	((regs) + 12)
@@ -127,6 +134,8 @@ struct iso_context {
 	struct context context;
 	void *header;
 	size_t header_length;
+	struct fw_iso_buffer *iso_buffer;
+	u32 data_start;
 };
=20
 #define CONFIG_ROM_SIZE 1024
@@ -1431,6 +1440,69 @@ static int handle_ir_dualbuffer_packet(struct cont=
ext *context,
 	return 1;
 }
=20
+static int handle_ir_packet_per_buffer(struct context *context,
+				       struct descriptor *d,
+				       struct descriptor *last)
+{
+	struct iso_context *ctx =3D
+		container_of(context, struct iso_context, context);
+	struct page **pages =3D ctx->iso_buffer->pages;
+	struct device *dev =3D context->ohci->card.device;
+	struct ppb_context *ppbc;
+	void *p;
+	u32 length, rest, offset;
+	int i, page, timestamp;
+
+	if (d->res_count =3D=3D d->req_count)
+		/* This descriptor isn't done yet, stop iteration. */
+		return 0;
+
+	dma_unmap_single(dev, le32_to_cpu(d->data_address),
+			 le16_to_cpu(d->req_count), DMA_FROM_DEVICE);
+
+	ppbc =3D (struct ppb_context *) (d + 1);
+	p    =3D (void *) ppbc->buffer;
+	timestamp =3D le32_to_cpu(* (__le32 *) p) & 0xffff;
+	i    =3D ctx->header_length;
+
+	/* Put properly formatted headers where they belong */
+	*(u32 *) (ctx->header + i) =3D __swab32(*(u32 *) (p + 4));
+	memcpy(ctx->header + i + 4, p + 8, ctx->base.header_size - 4);
+	ctx->header_length +=3D ctx->base.header_size;
+
+	if (ppbc->data_start !=3D 0)
+		ctx->data_start =3D ppbc->data_start;
+	page   =3D ctx->data_start >> PAGE_SHIFT;
+	offset =3D ctx->data_start & ~PAGE_MASK;
+	rest   =3D le16_to_cpu(d->req_count) - le16_to_cpu(d->res_count) -
+		 ctx->base.header_size - 4;
+	p +=3D ctx->base.header_size + 4;
+
+	while (rest > 0) {
+		if (offset + rest < PAGE_SIZE)
+			length =3D rest;
+		else
+			length =3D PAGE_SIZE - offset;
+
+		/* Put data payload where it belongs */
+		memcpy(page_address(pages[page]) + offset, p, length);
+		offset =3D (offset + length) & ~PAGE_MASK;
+		page++;
+		rest -=3D length;
+	}
+
+	if (le16_to_cpu(d->control) & DESCRIPTOR_IRQ_ALWAYS) {
+		ctx->base.callback(&ctx->base, timestamp,
+				   ctx->header_length, ctx->header,
+				   ctx->base.callback_data);
+		ctx->header_length =3D 0;
+	}
+
+	kfree((void *) (unsigned long) ppbc->buffer);
+
+	return 1;
+}
+
 static int handle_it_packet(struct context *context,
 			    struct descriptor *d,
 			    struct descriptor *last)
@@ -1466,14 +1538,12 @@ ohci_allocate_iso_context(struct fw_card *card, i=
nt type, size_t header_size)
 	} else {
 		mask =3D &ohci->ir_context_mask;
 		list =3D ohci->ir_context_list;
-		callback =3D handle_ir_dualbuffer_packet;
+		if (ohci->version >=3D OHCI_VERSION_1_1)
+			callback =3D handle_ir_dualbuffer_packet;
+		else
+			callback =3D handle_ir_packet_per_buffer;
 	}
=20
-	/* FIXME: We need a fallback for pre 1.1 OHCI. */
-	if (callback =3D=3D handle_ir_dualbuffer_packet &&
-	    ohci->version < OHCI_VERSION_1_1)
-		return ERR_PTR(-ENOSYS);
-
 	spin_lock_irqsave(&ohci->lock, flags);
 	index =3D ffs(*mask) - 1;
 	if (index >=3D 0)
@@ -1532,7 +1602,9 @@ static int ohci_start_iso(struct fw_iso_context *ba=
se,
 		context_run(&ctx->context, match);
 	} else {
 		index =3D ctx - ohci->ir_context_list;
-		control =3D IR_CONTEXT_DUAL_BUFFER_MODE | IR_CONTEXT_ISOCH_HEADER;
+		control =3D IR_CONTEXT_ISOCH_HEADER;
+		if (ohci->version >=3D OHCI_VERSION_1_1)
+			control |=3D IR_CONTEXT_DUAL_BUFFER_MODE;
 		match =3D (tags << 28) | (sync << 8) | ctx->base.channel;
 		if (cycle >=3D 0) {
 			match |=3D (cycle & 0x07fff) << 12;
@@ -1738,7 +1810,6 @@ ohci_queue_iso_receive_dualbuffer(struct fw_iso_con=
text *base,
 	offset   =3D payload & ~PAGE_MASK;
 	rest     =3D p->payload_length;
=20
-	/* FIXME: OHCI 1.0 doesn't support dual buffer receive */
 	/* FIXME: make packet-per-buffer/dual-buffer a context option */
 	while (rest > 0) {
 		d =3D context_get_descriptors(&ctx->context,
@@ -1777,6 +1848,93 @@ ohci_queue_iso_receive_dualbuffer(struct fw_iso_co=
ntext *base,
 }
=20
 static int
+ohci_queue_iso_receive_packet_per_buffer(struct fw_iso_context *base,
+					 struct fw_iso_packet *packet,
+					 struct fw_iso_buffer *buffer,
+					 unsigned long payload)
+{
+	struct iso_context *ctx =3D container_of(base, struct iso_context, base=
);
+	struct descriptor *d =3D NULL;
+	struct fw_iso_packet *p;
+	void *tmpbuf;
+	dma_addr_t d_bus, tmpbuf_bus;
+	u32 z, length;
+	int i, packet_count, header_size;
+
+	struct context *context =3D &ctx->context;
+	struct device *dev =3D context->ohci->card.device;
+	struct ppb_context *ppbc;
+
+	/* save iso_buffer pointer for packet handling later */
+	ctx->iso_buffer =3D buffer;
+
+	z =3D 1;
+
+	if (packet->skip) {
+		d =3D context_get_descriptors(&ctx->context, z, &d_bus);
+		if (d =3D=3D NULL)
+			return -ENOMEM;
+
+		d->control =3D cpu_to_le16(DESCRIPTOR_STATUS |
+					 DESCRIPTOR_INPUT_LAST |
+					 DESCRIPTOR_BRANCH_ALWAYS |
+					 DESCRIPTOR_WAIT);
+		context_append(&ctx->context, d, z, 0);
+	}
+
+	p =3D packet;
+
+	/*
+	 * The OHCI controller puts the status word in the
+	 * buffer too, so we need 4 extra bytes per packet.
+	 */
+	packet_count =3D p->header_length / ctx->base.header_size;
+	header_size  =3D packet_count * (ctx->base.header_size + 4);
+
+	for (i =3D 0; i < packet_count; i++) {
+		d =3D context_get_descriptors(&ctx->context, z + 1, &d_bus);
+		if (d =3D=3D NULL)
+			return -ENOMEM;
+
+		d->control =3D cpu_to_le16(DESCRIPTOR_STATUS |
+					 DESCRIPTOR_INPUT_LAST |
+					 DESCRIPTOR_BRANCH_ALWAYS);
+
+		length =3D p->payload_length + header_size;
+
+		tmpbuf =3D kmalloc(length, GFP_KERNEL);
+		if (tmpbuf =3D=3D NULL)
+			return -ENOMEM;
+
+		d->req_count =3D cpu_to_le16(length);
+		d->res_count =3D d->req_count;
+
+		tmpbuf_bus =3D dma_map_single(dev, tmpbuf,
+					    length, DMA_FROM_DEVICE);
+		if (dma_mapping_error(tmpbuf_bus)) {
+			kfree(tmpbuf);
+			return -ENOMEM;
+		}
+
+		d->data_address =3D cpu_to_le32(tmpbuf_bus);
+
+		ppbc =3D (struct ppb_context *) (d + 1);
+		if (i =3D=3D 0)
+			ppbc->data_start =3D payload;
+		else
+			ppbc->data_start =3D 0;
+		ppbc->buffer =3D (unsigned long) tmpbuf;
+
+		context_append(&ctx->context, d, z, 1);
+	}
+
+	if (p->interrupt)
+		d->control |=3D cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
+
+	return 0;
+}
+
+static int
 ohci_queue_iso(struct fw_iso_context *base,
 	       struct fw_iso_packet *packet,
 	       struct fw_iso_buffer *buffer,
@@ -1790,8 +1948,9 @@ ohci_queue_iso(struct fw_iso_context *base,
 		return ohci_queue_iso_receive_dualbuffer(base, packet,
 							 buffer, payload);
 	else
-		/* FIXME: Implement fallback for OHCI 1.0 controllers. */
-		return -ENOSYS;
+		return ohci_queue_iso_receive_packet_per_buffer(base, packet,
+								buffer,
+								payload);
 }
=20
 static const struct fw_card_driver ohci_driver =3D {

--------------090606080107060706010703--

--------------enigFCC042D1B6A02FCC68066424
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHO4GXtO+bni+75QMRAi+6AJ9SIdBsiBznlpnglO51w+hMuyCYLACghg/f
0E+ShbfqHdzp2j0AZNcPz1s=
=2uPw
-----END PGP SIGNATURE-----

--------------enigFCC042D1B6A02FCC68066424--



