Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43D94139.7010302@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-l6WL3L6jAcFhDCs1VCF8"
Message-Id: <1138361413.5983.22.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 03:32:04 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-l6WL3L6jAcFhDCs1VCF8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2006-01-26 at 22:38 +0100, Stefan Richter wrote:

> linux1394-devel would be the appropriate list to post patches.
> (Please do not respond at linux1394-user to my cross-post.)

Yeah, sorry, I subscribed only later, didn't think of it.

> First thought: We don't add IEEE 1394 drivers on a daily basis, so I
> don't see much benefit of dynamic allocation. OTOH, existing 1394
> drivers which use character devices could be converted to create only
> as many devices as necessary instead of a fixed number of devices.
>=20
> Will mem1394 require a variable number of character devices?

Yes. I'll want to have it create a device for each plugged in node on
the bus. Or does that sound wrong?

> Why not wrap even cdev_add() and cdev_del() into your new allocation
> function? Then return an int like cdev_add() does, 0 meaning success.

Yeah, makes more sense.

> Better: static DECLARE_BITMAP(...);

right.

> > +dev_t ieee1394_alloc_dyn_minor(void)
>=20
> "hpsb_" would fit in better than "ieee1394_".

ok.

> > +	spin_lock_irqsave(&dynamic_minor_lock, flags);
>=20
> Do you need to disable interrupts? I am not sure if it is possible and
> wise to create device files while being in interrupt context.

No, don't think so. Just habit from writing lots of driver stuff, will
fix.

> > +	unused =3D find_first_zero_bit(ieee1394_used_minors, 8*sizeof(ieee139=
4_used_minors));
>=20
> The 2nd argument does not look very pretty. What about
>=20
> #define IEEE1394_MINOR_DYNAMIC_COUNT \
> 	(IEEE1394_MINOR_DYNAMIC_LAST - IEEE1394_MINOR_DYNAMIC_FIRST + 1)
> static DECLARE_BITMAP(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
> ...

Doh! Yeah looks much better.

> int hpsb_cdev_add(struct cdev *chardev)
> {
> 	int minor;
>=20
> 	spin_lock(&used_minors_lock);
> 	minor =3D find_first_zero_bit(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
> 	if (minor >=3D IEEE1394_MINOR_DYNAMIC_COUNT) {
> 		spin_unlock(&used_minors_lock);
> 		return -ENOMEM;
> 	}
> 	set_bit(minor, used_minors);
> 	spin_unlock(&used_minors_lock, flags);
>=20
> 	minor +=3D IEEE1394_MINOR_DYNAMIC_FIRST;
> 	return cdev_add(chardev, MKDEV(IEEE1394_MAJOR, minor), 1);
> }

Looks good to me.

> As mentioned, the chardev's initialization could perhaps be moved
> into this function too.

I'll consider this.

> This could become something like
> void hpsb_cdev_del(struct cdev *chardev)

Yeah.

> IEEE1394_MINOR_DYNAMIC_FIRST could probably be lower.

Yes. This way, however, you have exactly 32 devices which makes up one
unsigned long in the bitmap. So it doesn't make much sense to have this
as non-multiples of 32.

Thanks for your comments,
johannes

--=-l6WL3L6jAcFhDCs1VCF8
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9oERKVg1VMiehFYAQJiiw//QZiJyi0XqktDcJjMNW91Z73h0Lsl/tR3
DYapQ/FRkZiOHlfYzMRxkAi2rlc1YMICkXFxZ4Efy/1pQXmhU/EtyzRXl0hPlWb3
9a2ZrkZ77NlTqQHdGQSo6jHD1ZM8Q2Jo1HXxB/AAFKM40WrLfw/3tsRjT2vPdehX
+l2Ixgco0YyAv5wj6h6Ez4Y7rJsGsr04gIf30SW89Ck3grndTzALof2CCamaUqLq
7ZJBF/iWwwHsKVHgcoSq56B4CjVLdsj/ygJLPL2RDudy6QJ+7ewA+d7u9JpTKh59
D2JymEMKiWMp7PYNnr/HGwOepZf3b/s/Sh7GxmjzoesxwAE+wjnD6DU0K2nwB+U5
vK3ahTEP8jmZzkIA/kQWtQnF7qHGEHY0qWS8chEKwARBaWFJQIhlpe6V4LI9zgKo
1gOUsFKX3yZxZMjBzLJURUML2RHDPWeKO8QMg0r5dfjVU4a+k30CVheCL0WEX+j1
LP7d42SRarUGadQu0V06X/C25DLrAiywMIEC7N8hvdmHx0MlGRux5bwqnm2mLyQc
8SbIwYKjglqzxa4w97Jr88RFKAaGuSJsP7kF9lR+YotyppxYAOBNUGtXog67AvY2
ggif6eF6ISs6legTGbMZdke7KC66V2fW63sFP0X9WpvokB8jK71/q9giIiAyR7OD
JqiNbrcZaK4=
=Jcd+
-----END PGP SIGNATURE-----

--=-l6WL3L6jAcFhDCs1VCF8--




