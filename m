Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DB6A3B.7070402@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
	 <1138399669.20521.19.camel@localhost> <43DAA94C.5090604@s5r6.in-berlin.de>
	 <1138404765.20521.30.camel@localhost> <43DB6A3B.7070402@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-IeV2NN+d6Uj7+bX7IxKE"
Message-Id: <1138453953.20521.50.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 05:13:03 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-IeV2NN+d6Uj7+bX7IxKE
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Again, many thanks for your comments. I'm starting to understand your
angle and the nodemgr a bit better :)

> Well, it could be used to (attempt to) read/write at _any_ kind of=20
> device. Sure, debugging or forensics of computers and embedded devices=20
> will be the most relevant use cases. Both kinds of devices _usually_=20
> feature a ROM... And you are lucky too: PCs with OHCI chip make the=20
> first region of the ROM available via physical DMA, i.e. even if the=20
> remote node's OS is halted, nodemgr will still get access to the bus=20
> info block etc.

I know :) Oh even the RAM will be available if I don't program the
physical memory filter.

>   + Mem1394 is able to use nodemgr's process context to add and remove
>     devices. (This is not a big advantage. Mem1394 could start an own
>     thread for this or, perhaps even simpler, use workqueue jobs to add
>     and remove devices.)

Right. I agree it is small.

>   + Nodemgr/ mem1394 bind mem1394 devices to devices based on their GUID,
>     therefore userspace programs can continue to access the same FireWire
>     node through the same device file even after bus topology changed.

Yep. This is what I'm after.

>   - You artificially limit mem1394 to access only FireWire nodes which
>     respond to config ROM reads.

Ok. I didn't know this. Are there any relevant other nodes?

>   - You are extending nodemgr in a way that seems inelegant to me at
>     the moment. You are duplicating functionality of unit directory
>     handling to node entry handling, distorting the meaning of
>     hpsb_protocol_driver along the way. I commented on this in the other
>     post. I hope there is a more elegant way to accomplish what you want.

Yes. I hope that too. Currently I'm looking into making a struct
node_driver or such that wouldn't get a device table thingie (it can
match itself) and be a bit simpler, and bind to nodes.

> Terminology nit picking: Nodemgr represents nodes based on their GUID=20
> a.k.a. EUI-64, which is an (unsurprisingly) globally unique and=20
> persistent property of FireWire nodes. The node ID (as well as the bus=20
> adapter via which the node can be reached) is a bus topology dependent=20
> (therefore volatile) property of nodes and treated by nodemgr as an=20
> ancilliary attribute of a node_entry.

Thanks for clarifying. But yes, ok, then I want a /dev/fwmem-<GUID> :)

> I'm starting to understand the value of this, at least for the inner=20
> workings of mem1394. So far I was assuming you are mostly wishing a=20
> userspace interface through sysfs besides the interface provided by the=20
> character devices.

I don't think there's any relevant other interface besides being able to
hook up to the correct node.

> ...
> > /* This function essentially clones hpsb_read. Might be better
> >  * to create a new hpsb_read_user function instead... */
> > static int mem1394_read(struct file *file, char __user * buffer,
> > 			size_t count, loff_t *offset)
>=20
> A hpsb_read_user() --- or actually any extension of the ieee1394 core's=20
> API --- is only warranted if there are at least two users of the API=20
> extension or if the desired funtionality can only be safely provided by=20
> the core. (For example, the latter is the case with dynamic minor device=
=20
> number dispatching.)

Sure. But even then the function could be implemented directly as
hpsb_read_user, make it static in mem1394 and if someone else needs it
copy it to the core instead :) Maybe even add a comment now that it
exists already or something. Just brainstorming, not important really.

> BTW, a mem1394_write() could of course be implemented too later, in case=
=20
> you aren't already interested in implementing it yourself.

Yes, I left it out for simplicity for now, I know it's trivially doable.

> > 	struct mem1394_file_info *fi =3D (struct mem1394_file_info*)file->priv=
ate_data;
> > 	/* lower levels only support count as a multiple of 4 */
> > 	size_t submitcount =3D (count + (4-1)) & ~(4-1);
>=20
> Quadlet alignment as well as differentiation between quadlet reads and=20
> block reads could perhaps be abstracted.

That'd be neat.

> > static struct mem1394_dev * alloc_dev(struct device *dev)
> > {
> ...
> > 	spin_lock_irqsave(&mem1394_dev_list_lock, flags);
> > 	list_add(&result->list, &mem1394_dev_list);
> > 	spin_unlock_irqrestore(&mem1394_dev_list_lock, flags);
>=20
> No need to disable interrupts here.

Eh, right.

> BTW, Linux' new mutex API (linux-2.6.16*/include/linux/mutex.h) could be=
=20
> used for mutual exlusion in non-atomic context too. But I don't know=20
> under which conditions a mutex, which is a light-weight sibling of=20
> semaphores, is preferrable over spin locks.

I'll have to look into this.

> container_of() could perhaps accomplish what you want. You might be able=
=20
> to omit mem1394_dev_list then.

Probably, yes. I'll take a look. Good catch.

> There could be read attempts started just before a bus reset occurs.=20
> These would fail because bus topology might change during bus resets. It=
=20
> would be nice to implement something to recover from this. Until such a=20
> functionality is added...

> ...you don't need and should not provide an empty host_reset hook.

Ok. When does a bus reset happen? (i.e. would this bite users
frequently?)

> ...
> > #define to_mem1394_dev(cdev) container_of((cdev), struct mem1394_dev, c=
dev)
>=20
> This is currently not used im mem1394.c. Also check=20
> linux/Documentation/CodingStyle chapter 11.

Right, I'll probably not even need this. Not sure what you wanted to
point out about coding style with this macro though?

> I haven't tested your driver yet but it looks like a very nice feature=20
> to add to Linux' 1394 stack. Thanks a lot.

Please don't test it ;) It'll probably break at least something.

johannes

--=-IeV2NN+d6Uj7+bX7IxKE
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9ttwKVg1VMiehFYAQIqzw/8Dvz5AGLes4ABcuyJ9WQxTs4AmVNebZpS
Nm3dceF/cQXYIY1+1B4elBPiMN9LibJGaoyT9NSIJ38gaA+LH1OeP7tZcrA+i+eM
dIGzE5EY7ZXBrZsgbLddgQ+S7OfbMaEF0sbNEZRwllmXVXC8x+3ntypplfthKahk
F5xDtsbdiBBpQKQpV6gcUz+/w+preMZZ5CMJrwLEu0ECRfLwNKjFT3bNzT4UicuR
q7bWW+4YgmQQjXGxjLaaEPSaXSgmxEcqRAUDChE4lqiKMfI4nItk5/kcqBJN31gu
Du0YnZ9Z8KfXqiTlvVJYnm9pCDgMeYg2hJwq3HMT3vM4jKp3+O7Vm+yCYWFXSqDA
evKaw7WPSpQJfX3DSW/15Pl93PqRPrI5jHYzmLfPQGBaNQEWXVjWFisSDkUjwzOF
bDwCwqotXKP4kMOo+ZmacdrzJH8+T9VqZpiM4l5z+S70u3cPSKoYXnCKn9s7guja
MFm/jP+PorvNcLL8G0ayNirhT6YQijTcz/qru8azB8SEn0V/kkJglAOHK1+UgzSb
UAMnWDP4QQspxYxAVDwr7+YixE9KFQ89f8J2XwkoZmMm+mS0i0MhPUXpOzGZ8AJj
Vamk1tkRQggR8UXlDxS7toIG/YrbiS/y5KApOuS2mlE2oCyk2hEi6KyyslIexhTI
g8+/j5dMQK8=
=6kDe
-----END PGP SIGNATURE-----

--=-IeV2NN+d6Uj7+bX7IxKE--




