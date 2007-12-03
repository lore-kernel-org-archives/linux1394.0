Message-ID: <47544E40.6060004@redhat.com>
Date: Mon, 03 Dec 2007 13:43:12 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigBB0E022E3EB8A07F2F6405EA"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBB0E022E3EB8A07F2F6405EA
Content-Type: multipart/mixed; boundary="------------040606080505090609000204"

This is a multi-part message in MIME format.
--------------040606080505090609000204
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Okay, hopefully, this time, I've got everything correct now... This is a
minor update over v2 of ohci 1.0 iso receive support, which fixes a
regression on ohci 1.1 cards that was introduced in v2. The problem was
that for 1.0, we had to tweak the routine used to figure out which
descriptor to insert the branch address for the next descriptor block,
and missed a case where it needs to go in the first descriptor instead
of the second. So now, if z =3D=3D 2 and either b =3D=3D 3 or key =3D=3D 2,=
 we put
the branch address in d (the first descriptor in the ohci 1.1 case and
any *_Immediate descriptor), otherwise we put it in d + z - 1 (which
works out to the second descriptor in the ohci 1.0 case).

See patch itself for further details...

--=20
Jarod Wilson
jwilson@redhat.com


--------------040606080505090609000204
Content-Type: text/x-patch;
	name="linux1394-2.6-firewire-ohci10-iso-receive-v3.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
	filename="linux1394-2.6-firewire-ohci10-iso-receive-v3.patch"

Third rendition of FireWire OHCI 1.0 Isochronous Receive support, using a=

zer-copy method similar to OHCI 1.1 which puts the IR data payload direct=
ly
into the userspace buffer. The zero-copy implementation eliminates the
video artifacts, audio popping, and buffer underrun problems seen with
version 1 of this patch, as well as fixing a regression in OHCI 1.1 suppo=
rt
introduced by version 2 of this patch.

Successfully tested in OHCI 1.1 mode on the following chipsets:

- NEC uPD72847 (rev 01), OHCI 1.1 (PCI)
- Ti XIO2200(A) (rev 01), OHCI 1.1 (PCIe)
- Ti TSB41AB2 (rev 01), OHCI 1.1 (PCI on SB Audigy)
- Apple UniNorth 2 (rev 81), OHCI 1.1 (PowerBook G4 onboard)

Successfully tested in OHCI 1.0 mode on the following chipsets:

- Agere FW323 (rev 06), OHCI 1.0 (Mac Mini onboard)
- Agere FW323 (rev 06), OHCI 1.0 (PCI)
- Via VT6306 (rev 46), OHCI 1.0 (PCI)
- NEC OrangeLink (rev 01), OHCI 1.0 (PCI)
- NEC uPD72847 (rev 01), OHCI 1.1 (PCI)
- Ti XIO2200(A) (rev 01), OHCI 1.1 (PCIe)

The bulk of testing was done in an x86_64 system, but was also successful=
ly
sanity-tested on other systems, including a PPC(32) PowerBook G4 and an i=
686
EPIA M10k. Crude benchmarking (watching top during capture) puts the cpu
utilization during capture on the EPIA's 1GHz Via C3 processor around 13%=
,
which is down from 30% with the v1 code.


Some implementation details:

To maintain the same userspace API as dual-buffer mode, we set up two
descriptors for every incoming packet. The first is an INPUT_MORE descrip=
tor,
pointing to a buffer large enough to hold just the packet's iso headers,
immediately followed by an INPUT_LAST descriptor, pointing to a chunk of =
the
userspace buffer big enough for the packet's data payload. With this setu=
p,
each incoming packet fills in these two descriptors in a manner that very=

closely emulates dual-buffer receive, to the point where the bulk of the
handle_ir_* code is now identical between the two (and probably primed fo=
r
some restructuring to share code between them).

The only caveat I have at the moment is that neither of my OHCI 1.0 Via
VT6307-based FireWire controllers work particularly well with this code
for reasons I have yet to figure out.


Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-ohci.c |  175 ++++++++++++++++++++++++++++++++++++++=
+-----
 1 files changed, 155 insertions(+), 20 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index c9b9081..436a855 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -437,6 +437,21 @@ static void ar_context_run(struct ar_context *ctx)
 	flush_writes(ctx->ohci);
 }
=20
+static struct descriptor *
+find_branch_descriptor(struct descriptor *d, int z)
+{
+	int b, key;
+
+	b   =3D (le16_to_cpu(d->control) & DESCRIPTOR_BRANCH_ALWAYS) >> 2;
+	key =3D (le16_to_cpu(d->control) & DESCRIPTOR_KEY_IMMEDIATE) >> 8;
+
+	/* figure out which descriptor the branch address goes in */
+	if (z =3D=3D 2 && (b =3D=3D 3 || key =3D=3D 2))
+		return d;
+	else
+		return d + z - 1;
+}
+
 static void context_tasklet(unsigned long data)
 {
 	struct context *ctx =3D (struct context *) data;
@@ -455,7 +470,7 @@ static void context_tasklet(unsigned long data)
 		address =3D le32_to_cpu(last->branch_address);
 		z =3D address & 0xf;
 		d =3D ctx->buffer + (address - ctx->buffer_bus) / sizeof(*d);
-		last =3D (z =3D=3D 2) ? d : d + z - 1;
+		last =3D find_branch_descriptor(d, z);
=20
 		if (!ctx->callback(ctx, d, last))
 			break;
@@ -566,7 +581,7 @@ static void context_append(struct context *ctx,
=20
 	ctx->head_descriptor =3D d + z + extra;
 	ctx->prev_descriptor->branch_address =3D cpu_to_le32(d_bus | z);
-	ctx->prev_descriptor =3D z =3D=3D 2 ? d : d + z - 1;
+	ctx->prev_descriptor =3D find_branch_descriptor(d, z);
=20
 	dma_sync_single_for_device(ctx->ohci->card.device, ctx->buffer_bus,
 				   ctx->buffer_size, DMA_TO_DEVICE);
@@ -655,7 +670,7 @@ at_context_queue_packet(struct context *ctx, struct f=
w_packet *packet)
 	driver_data =3D (struct driver_data *) &d[3];
 	driver_data->packet =3D packet;
 	packet->driver_data =3D driver_data;
-=09
+
 	if (packet->payload_length > 0) {
 		payload_bus =3D
 			dma_map_single(ohci->card.device, packet->payload,
@@ -903,7 +918,7 @@ at_context_transmit(struct context *ctx, struct fw_pa=
cket *packet)
=20
 	if (retval < 0)
 		packet->callback(packet, &ctx->ohci->card, packet->ack);
-=09
+
 }
=20
 static void bus_reset_tasklet(unsigned long data)
@@ -1431,6 +1446,57 @@ static int handle_ir_dualbuffer_packet(struct cont=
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
+	struct descriptor *pd =3D d + 1;
+	__le32 *ir_header;
+	size_t header_length;
+	void *p, *end;
+	int i, z;
+
+	if (pd->res_count =3D=3D pd->req_count)
+		/* Descriptor(s) not done yet, stop iteration */
+		return 0;
+
+	header_length =3D le16_to_cpu(d->req_count);
+
+	i   =3D ctx->header_length;
+	z   =3D le32_to_cpu(pd->branch_address) & 0xf;
+	p   =3D d + z;
+	end =3D p + header_length;
+
+	while (p < end && i + ctx->base.header_size <=3D PAGE_SIZE) {
+		/*
+		 * The iso header is byteswapped to little endian by
+		 * the controller, but the remaining header quadlets
+		 * are big endian.  We want to present all the headers
+		 * as big endian, so we have to swap the first quadlet.
+		 */
+		*(u32 *) (ctx->header + i) =3D __swab32(*(u32 *) (p + 4));
+		memcpy(ctx->header + i + 4, p + 8, ctx->base.header_size - 4);
+		i +=3D ctx->base.header_size;
+		p +=3D ctx->base.header_size + 4;
+	}
+
+	ctx->header_length =3D i;
+
+	if (le16_to_cpu(pd->control) & DESCRIPTOR_IRQ_ALWAYS) {
+		ir_header =3D (__le32 *) (d + z);
+		ctx->base.callback(&ctx->base,
+				   le32_to_cpu(ir_header[0]) & 0xffff,
+				   ctx->header_length, ctx->header,
+				   ctx->base.callback_data);
+		ctx->header_length =3D 0;
+	}
+
+
+	return 1;
+}
+
 static int handle_it_packet(struct context *context,
 			    struct descriptor *d,
 			    struct descriptor *last)
@@ -1466,14 +1532,12 @@ ohci_allocate_iso_context(struct fw_card *card, i=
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
@@ -1532,7 +1596,9 @@ static int ohci_start_iso(struct fw_iso_context *ba=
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
@@ -1738,7 +1804,6 @@ ohci_queue_iso_receive_dualbuffer(struct fw_iso_con=
text *base,
 	offset   =3D payload & ~PAGE_MASK;
 	rest     =3D p->payload_length;
=20
-	/* FIXME: OHCI 1.0 doesn't support dual buffer receive */
 	/* FIXME: make packet-per-buffer/dual-buffer a context option */
 	while (rest > 0) {
 		d =3D context_get_descriptors(&ctx->context,
@@ -1777,6 +1842,81 @@ ohci_queue_iso_receive_dualbuffer(struct fw_iso_co=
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
+	struct descriptor *d =3D NULL, *pd =3D NULL;
+	struct fw_iso_packet *p;
+	dma_addr_t d_bus, page_bus;
+	u32 z, header_z, rest;
+	int i, page, offset, packet_count, header_size;
+
+	if (packet->skip) {
+		d =3D context_get_descriptors(&ctx->context, 1, &d_bus);
+		if (d =3D=3D NULL)
+			return -ENOMEM;
+
+		d->control =3D cpu_to_le16(DESCRIPTOR_STATUS |
+					 DESCRIPTOR_INPUT_LAST |
+					 DESCRIPTOR_BRANCH_ALWAYS |
+					 DESCRIPTOR_WAIT);
+		context_append(&ctx->context, d, 1, 0);
+	}
+
+	/* one descriptor for header, one for payload */
+	/* FIXME: handle cases where we need multiple desc. for payload */
+	z =3D 2;
+	p =3D packet;
+
+	/*
+	 * The OHCI controller puts the status word in the
+	 * buffer too, so we need 4 extra bytes per packet.
+	 */
+	packet_count =3D p->header_length / ctx->base.header_size;
+	header_size  =3D packet_count * (ctx->base.header_size + 4);
+
+	/* Get header size in number of descriptors. */
+	header_z =3D DIV_ROUND_UP(header_size, sizeof(*d));
+	page     =3D payload >> PAGE_SHIFT;
+	offset   =3D payload & ~PAGE_MASK;
+	rest     =3D p->payload_length;
+
+	for (i =3D 0; i < packet_count; i++) {
+		/* d points to the header descriptor */
+		d =3D context_get_descriptors(&ctx->context,
+					    z + header_z, &d_bus);
+		if (d =3D=3D NULL)
+			return -ENOMEM;
+
+		d->control      =3D cpu_to_le16(DESCRIPTOR_INPUT_MORE);
+		d->req_count    =3D cpu_to_le16(header_size);
+		d->res_count    =3D d->req_count;
+		d->data_address =3D cpu_to_le32(d_bus + (z * sizeof(*d)));
+
+		/* pd points to the payload descriptor */
+		pd =3D d + 1;
+		pd->control =3D cpu_to_le16(DESCRIPTOR_STATUS |
+					  DESCRIPTOR_INPUT_LAST |
+					  DESCRIPTOR_BRANCH_ALWAYS);
+		if (p->interrupt)
+			pd->control |=3D cpu_to_le16(DESCRIPTOR_IRQ_ALWAYS);
+
+		pd->req_count =3D cpu_to_le16(rest);
+		pd->res_count =3D pd->req_count;
+
+		page_bus =3D page_private(buffer->pages[page]);
+		pd->data_address =3D cpu_to_le32(page_bus + offset);
+
+		context_append(&ctx->context, d, z, header_z);
+	}
+
+	return 0;
+}
+
+static int
 ohci_queue_iso(struct fw_iso_context *base,
 	       struct fw_iso_packet *packet,
 	       struct fw_iso_buffer *buffer,
@@ -1790,8 +1930,9 @@ ohci_queue_iso(struct fw_iso_context *base,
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
@@ -1911,12 +2052,6 @@ pci_probe(struct pci_dev *dev, const struct pci_de=
vice_id *ent)
 	ohci->version =3D reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	fw_notify("Added fw-ohci device %s, OHCI version %x.%x\n",
 		  dev->dev.bus_id, ohci->version >> 16, ohci->version & 0xff);
-	if (ohci->version < OHCI_VERSION_1_1) {
-		fw_notify("    Isochronous I/O is not yet implemented for "
-			  "OHCI 1.0 chips.\n");
-		fw_notify("    Cameras, audio devices etc. won't work on "
-			  "this controller with this driver version.\n");
-	}
 	return 0;
=20
  fail_self_id:

--------------040606080505090609000204--

--------------enigBB0E022E3EB8A07F2F6405EA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHVE5AtO+bni+75QMRAi27AKDR0oR7ZcdLnx87Lmi+vJA2jdtnhQCfVBfi
r1Vzo4CvY46d8Mo67MxRHTo=
=veEY
-----END PGP SIGNATURE-----

--------------enigBB0E022E3EB8A07F2F6405EA--



