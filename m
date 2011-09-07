Date: Wed, 7 Sep 2011 09:51:22 +0200 (MEST)
Message-Id: <201109070751.p877pM4T006634@post.webmailer.de>
From: "Stephan Gatzka" <stephan@gatzka.org>
Subject: Re: Re: [PATCH RFC] Add support for TSB41BA3D phy
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

First of all, thanks for the review.

> >  #define QUIRK_CYCLE_TIMER		1
> > @@ -271,6 +273,7 @@ static char ohci_driver_name[] =3D KBUILD_MODNAME;
> >  #define QUIRK_BE_HEADERS		4
> >  #define QUIRK_NO_1394A			8
> >  #define QUIRK_NO_MSI			16
> > +#define QUIRK_NO_SELFID			32
>=20
> I would call it QUIRK_TI_SLLZ059.  Or is there any better but short wordi=
ng
> for "link does not receive the local PHY's self ID"?

This name was clearly the one I thought about the longest time and I found =
no better. :)
O.k., I'll use QUIRK_TI_SLLZ059.
=20
> >=20=20
> >  /* In case of multiple matches in ohci_quirks[], only the first one is
> used. */
> >  static const struct {
> > @@ -294,6 +297,12 @@ static const struct {
> >  	{PCI_VENDOR_ID_RICOH, PCI_ANY_ID, PCI_ANY_ID,
> >  		QUIRK_CYCLE_TIMER},
> >=20=20
> > +	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB12LV26, PCI_ANY_ID,
> > +		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_SELFID},
> > +
> > +	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB82AA2, PCI_ANY_ID,
> > +		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_SELFID},
> > +
> >  	{PCI_VENDOR_ID_TI, PCI_DEVICE_ID_TI_TSB12LV22, PCI_ANY_ID,
> >  		QUIRK_CYCLE_TIMER | QUIRK_RESET_PACKET | QUIRK_NO_1394A},
> >=20=20
>=20
> QUIRK_CYCLE_TIMER must not be set for TSB82AA2, and probably also not for
> TSB12LV26.  Remove these bits, and then try test_cycle_time from
> http://user.in-berlin.de/~s5r6/linux1394/utils/ if you possibly can.
> (TSB82AA2 is already known to not require the non-atomic cycle timer
> workaround.)

I will check it.

> Keep the quirks table sorted alphabetically please. :-)
> Also, extend the quirks module parameter description by the new quirk.

No problem.


> There are several whitespace related deviations from kernel coding style
> in the patch.  scripts/checkpatch.pl can point out most of them, but I can
> as well change whitespace when I commit the patch.

Sorry for that. I just forgot to run the script. The next patch will be cle=
an on that.
>
> > +	reg =3D write_phy_reg(ohci, 7, port_index);
> > +	reg =3D read_phy_reg(ohci, 8);
>=20
> You must hold ohci->phy_reg_mutex while you call read_phy_reg,
> write_phy_reg, or read_paged_phy_reg.  (Except in ohci_enable, see
> comment below.)  In this particular case, you need to hold
> ohci->phy_reg_mutex around this pair of write/read_phy_reg.
>=20
> You need to check for error returns of any of those three functions and
> implement respective failure exit paths.

Shame on me. Using the mutex was the intention to put the bus reset handlin=
g into a work_queue ...

> > +	reg =3D (reg >> 2) & 0x3;
> > +	if ((reg & 0x1) !=3D 0) {
> > +		/* port is connected */
> > +		status =3D 0x2;
> > +		if ((reg & 0x2) !=3D 0) {
> > +		/* port is a child node */
> > +			status =3D status | 0x1;
> > +		}
> > +	} else {
> > +	  /* port is not connected */
> > +	  status =3D 0x1;
> > +	}
> > +	return status;
>=20
> Shorter:
>=20
> 	if (reg & 4)
> 		return reg & 8 ? 2 : 3;
>=20
> 	return 1;
>=20
> > +}

I'm not really a fan of the ? operator, but o.k.

> > +static int get_self_id_pos(struct fw_ohci *ohci, u32 self_id,
> > +	int self_id_count)
> > +{
> > +	int i;
> > +	for (i =3D 0; i < self_id_count; i++) {
> > +		u32 entry =3D ohci->self_id_buffer[i];
=20
> Variable declarations are put at the beginning of a function, usually.

Agreed.


> > +	if (reg < 0)
> > +		return self_id_count;
>=20
> Hmm.  Not sure if this is the best way of failure exit.

The intention was to have only a minimum impact on the existing code. But o=
f course I can implement more elaborate things.

> Move the TSB41BA3D check out into ohci_enable, after LPS is switched on
> but before the first bus reset.  If a different PHY is detected there,
> switch the quirks flag off.

O.k.


>=20
> > +	self_id =3D self_id | ((reg & 0x80) << 15); /* link active */
>=20
> L is always 1.
>=20
> > +	self_id =3D self_id | ((reg & 0x40) << 5); /* contender */
>=20
> c is always 1.
>=20
> > +	self_id =3D self_id | ((reg & 0x07) << 8); /* power class */
> > +	self_id =3D self_id | ((u32)0x3 << 14); /* speed */
>=20
> I guess the compiler will be smart enough to do it by itself, but you can
> put the speed setting up into the variable initialization.

O.k.


> sizeof(*ohci->self_id_buffer) would be most correct here but overly
> verbose.

I have nothing against it. :)




