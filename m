Message-ID: <b6fcc0a0601111240j64309ba0t7ee73b069e3289a1@mail.gmail.com>
From: Alexey Dobriyan <adobriyan@gmail.com>
Subject: Re: [PATCH] eth1394: endian annotations
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 11 12:42:01 2006
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Al Viro <viro@zeniv.linux.org.uk>, linux1394-devel@lists.sourceforge.net

[sorry for formatting problems, I'm forced to post this via web interface]

On Wed, Jan 11, 2006 at 07:17:05PM +0100, Stefan Richter wrote:
> Alexey Dobriyan wrote:
> >Also:
> >* fix __constant_ntohl(skb->nh.iph->daddr)
> >* fix __constant_ntohs(ether_type), where ether_type is a function argum=
ent
> >* printk shutuplet

> What is it what your patch is doing? (I honestly don't know.)

It adds endian annotations which sparse(1) understands.

> >--- a/drivers/ieee1394/eth1394.c
> >+++ b/drivers/ieee1394/eth1394.c
> [...]
> > 	if (destid =3D=3D (LOCAL_BUS | ALL_NODES))
> >-		dest_hw =3D ~0ULL;  /* broadcast */
> >+		dest_hw =3D cpu_to_be64(~0ULL);  /* broadcast */
> > 	else
> > 		dest_hw =3D cpu_to_be64((((u64)priv->host->csr.guid_hi) << 32)
> > 		|
>
> Does this have an effect?

Yes. This change shuts up a warning. I'm not sure if sparse should
understand that all-ones is OK regardless of endianness. Right now it
doesn't. Al?

> >@@ -1306,7 +1306,7 @@ static int ether1394_write(struct hpsb_h
> >
> > static void ether1394_iso(struct hpsb_iso *iso)
> > {
> >-	quadlet_t *data;
> >+	__be32 *data;
>
> I don't think the interface between eth1394 and the Linux IEEE 1394
> stack should be touched.

It isn't. gcc sees __be32 as u32. quadlet_t is also u32. sparse sees
__be32 as __be32 and does more checks.

> >--- a/drivers/ieee1394/eth1394.h
> >+++ b/drivers/ieee1394/eth1394.h

> >@@ -133,7 +133,7 @@ struct eth1394_ff_hdr {
> > 	u16 dg_size:12;
> > 	u16 res1:2;
> > 	u16 lf:2;
> >-	u16 ether_type;
> >+	__be16 ether_type;
> > 	u16 dgl;
> > 	u16 res2;
> > } __attribute__((packed));
>
> Why do you mix annotated and plain data types in packed structs?

I haven't done the rest of drivers/ieee1394/ so they will or will not
change. It's a start of removing noise there.

> >--- a/drivers/ieee1394/ieee1394_core.h
> >+++ b/drivers/ieee1394/ieee1394_core.h
> >@@ -55,7 +55,7 @@ struct hpsb_packet {
> > 	 * also guaranteed to be DMA mappable.
> > 	 */
> > 	quadlet_t *header;
> >-	quadlet_t *data;
> >+	__be32 *data;
> > 	size_t header_size;
> > 	size_t data_size;
>
> Did you check where and how hpsb_packet is used?

Yes. The only reference to ->data I can find is

	p->data =3D ((quadlet_t*)skb->data) - 2;
	p->data[0] =3D cpu_to_be32((priv->host->node_id << 16) |
ETHER1394_GASP_SPECIFIER_ID_HI);
	p->data[1] =3D __constant_cpu_to_be32((ETHER1394_GASP_SPECIFIER_ID_LO
<< 24) | ETHER1394_GASP_VERSION);

> Again, I don't think
> the interface between eth1394 and the Linux IEEE 1394 stack should be
> touched.

That's not what I'm doing.



