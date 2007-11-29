Message-ID: <474EE469.2060804@redhat.com>
Date: Thu, 29 Nov 2007 11:10:17 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4749825E.6070402@s5r6.in-berlin.de>
In-Reply-To: <4749825E.6070402@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig74F800B84F68363AEAFBF436"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig74F800B84F68363AEAFBF436
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hey Stefan et al,

Just a quick heads up... I wasn't ignoring your feedback, I was
nose-down in attempts at a zero-copy ohci 1.0 iso receive
implementation. As of about 5 minutes ago, I think I've got it. A bit
more testing and clean-up, and a patch will be on its way. The bulk of
the concerns listed below are gone w/this version, as the ppbc stuff
isn't used anymore, and the code in general looks a whole lot more like
the dualbuffer code (still using packet-per-buffer). As I'd hoped, the
video artifacts, buffer underruns and occasional audio pops I was seeing
in the first edition of the patch are no more. The few ohci 1.0 test
captures I've done thus far are flawless and indistinguishable from ohci
1.1 captures.

--jarod


Stefan Richter wrote:
> Jarod Wilson wrote:
> ...
>> +struct ppb_context {
>> +	/* the userspace buffer */
>> +	u64 buffer;
>> +	/* ofset into userspace buffer to put data, 0 to append */
>> +	u32 data_start;
>> +};
> ...
>> +static int handle_ir_packet_per_buffer(struct context *context,
>> +				       struct descriptor *d,
>> +				       struct descriptor *last)
>> +{
>> +	struct iso_context *ctx =3D
>> +		container_of(context, struct iso_context, context);
>> +	struct page **pages =3D ctx->iso_buffer->pages;
>> +	struct device *dev =3D context->ohci->card.device;
>> +	struct ppb_context *ppbc;
>> +	void *p;
>> +	u32 length, rest, offset;
>> +	int i, page, timestamp;
>> +
>> +	if (d->res_count =3D=3D d->req_count)
>> +		/* This descriptor isn't done yet, stop iteration. */
>> +		return 0;
>> +
>> +	dma_unmap_single(dev, le32_to_cpu(d->data_address),
>> +			 le16_to_cpu(d->req_count), DMA_FROM_DEVICE);
>> +
>> +	ppbc =3D (struct ppb_context *) (d + 1);
>> +	p    =3D (void *) ppbc->buffer;
>=20
> This gives the following warning:
> drivers/firewire/fw-ohci.c: In function 'handle_ir_packet_per_buffer':
> drivers/firewire/fw-ohci.c:1464: warning: cast to pointer from integer
> of different size
>=20
>> +	timestamp =3D le32_to_cpu(* (__le32 *) p) & 0xffff;
>=20
> This...
>=20
>> +	i    =3D ctx->header_length;
>> +
>> +	/* Put properly formatted headers where they belong */
>> +	*(u32 *) (ctx->header + i) =3D __swab32(*(u32 *) (p + 4));
>=20
> ...and this is creepy.  Who is supposed to understand what's going on
> here?  You are casting back and forth between various kinds of integers
> and pointers, and you are byteswapping without having endianess
> annotation at the source data types.
>=20
> What governs the datatypes in struct ppb_context anyway?  Is it
> something which is fed directly to the OHCI controller?  Or/and is it
> visible in the userspace ABI?
>=20
> ...
>>  static int
>> +ohci_queue_iso_receive_packet_per_buffer(struct fw_iso_context *base,
>> +					 struct fw_iso_packet *packet,
>> +					 struct fw_iso_buffer *buffer,
>> +					 unsigned long payload)
>> +{
>> +	struct iso_context *ctx =3D container_of(base, struct iso_context, bas=
e);
>> +	struct descriptor *d =3D NULL;
>> +	struct fw_iso_packet *p;
>> +	void *tmpbuf;
>> +	dma_addr_t d_bus, tmpbuf_bus;
>> +	u32 z, length;
>> +	int i, packet_count, header_size;
>> +
>> +	struct context *context =3D &ctx->context;
>> +	struct device *dev =3D context->ohci->card.device;
>> +	struct ppb_context *ppbc;
>=20
> <nitpicking>No empty line here please.</nitpicking>
>=20
> ...
>> +			ppbc->data_start =3D payload;
>=20
> Hmm, does this work on 64bit systems?  Also,
> ohci_queue_iso_receive_dualbuffer uses this quite differently.


--=20
Jarod Wilson
jwilson@redhat.com




--------------enig74F800B84F68363AEAFBF436
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHTuRvtO+bni+75QMRAjMsAJ9dtm7BB3JjgIDHXQZhtpdjGFC+fwCgjjAu
hcE1p6bMphc+jCYcKqliqi8=
=IqHY
-----END PGP SIGNATURE-----

--------------enig74F800B84F68363AEAFBF436--



