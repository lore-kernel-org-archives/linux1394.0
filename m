Message-ID: <50F155CE.7090102@linux-ipv6.org>
Date: Sat, 12 Jan 2013 21:23:42 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: IPv6 over firewire
References: <50EF1AEB.1080704@gmail.com> <20130110210912.09c62d38@stein>
	<50F10E94.9090302@gmail.com>
In-Reply-To: <50F10E94.9090302@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

(2013=E5=B9=B401=E6=9C=8812=E6=97=A5 16:19), Stephan Gatzka wrote:
>>    - The move of struct fwnet_device from drivers/firewire/net.c into
>>      include/linux/firewire.h, the inclusion of <linux/firewire.h> into
>>      net/ipv6/ndisc.c, and the use of <linux/firewire.h> definitions in
>>      net/ipv6/ndisc.c need to be undone.
>>    - Instead, the dependencies should be solved such that
>>      include/net/ndisc.h (or whatever net header would be appropriate for
>>      these kinds of definitions) defines RFC 3146 specific structs or/and
>>      functions (or extensions of existing functions by additional
>>      arguments) or/and driver ops (alias methods alias callbacks, in the
>>      style of net_device.header_ops and the likes).  Then, both
>>      net/ipv6/ndisc.c and drivers/firewire/net.c would use these new RFC
>>      3146 related definitions but net/ipv6/ndisc.c would not become a us=
er
>>      of any <linux/firewire.h> definitions.
>=20
>=20
> Just to know if I understood you correctly. You want to have a function p=
ointer in struct net_device like fill_link_layer_option(). This function po=
inter has to be set when allocating a struct net_device object.

I'm wondering receiver side, how to invoke this part:

+					if (llao !=3D NULL) {
+						unsigned long flags;
+						struct fwnet_peer *peer;
+						u64 fifo_addr;
+						u64 peer_guid;
+						unsigned sspd;
+						u16 max_payload;
+
+						sspd =3D llao->sspd;
+						max_payload =3D fwnet_max_payload(llao->max_rec, sspd);
+						peer_guid =3D get_unaligned_be64(&llao->node_uniq_id);
+						printk(KERN_ERR "fwnet: got llao! peer: %llx, max_rec: %x sspd: %x\n=
", peer_guid, llao->max_rec, sspd);
+						fifo_addr =3D (u64)get_unaligned_be32(&llao->fifo_hi) << 16
+							| get_unaligned_be16(&llao->fifo_lo);
+
+						spin_lock_irqsave(&dev->lock, flags);
+						peer =3D fwnet_peer_find_by_guid(dev, peer_guid);
+						if (peer) {
+							printk(KERN_ERR "fwnet: peer found!\n");
+							peer->fifo =3D fifo_addr;
+							if (peer->speed > sspd)
+								peer->speed =3D sspd;
+							if (peer->max_payload > max_payload)
+								peer->max_payload =3D max_payload;
+						} else {
+							printk(KERN_ERR "fwnet: peer not found!\n");
+						}
+						spin_unlock_irqrestore(&dev->lock, flags);
+					}

I think we can export gwnet_update_peerinfo() in driver/firewire/net.c
and it can also be used from arp as well.

Of course, we can do for sending side as well.

> This is certainly possible, but if I do so, I'd assume that then _every_ =
network device (ethernet, infiniband, ...) in linux has to implement such a=
 function. Otherwise, I think the ndisc code only for a firewire net device=
 will call the callback function. So I would introduce a callback routine i=
n struct net_device just for firewire.
>=20
> The problem is, that right now, firewire is the _only_ device that requir=
es this special link layer option format. All other network device do not r=
equire this right now. So I ask myself if its worth to introduce this callb=
ack routine just for firewire.

In honestly speaking, for long term, yes, we probably want=20
to have some net_device_ops around ipv6 (such as filling
link-layer address option, eui64 generation etc).

--yoshfuji



