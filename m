Message-ID: <1354378232.2531.65.camel@thor>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
From: Peter Hurley <peter@hurleysoftware.com>
Date: Sat, 01 Dec 2012 11:10:32 -0500
In-Reply-To: <20121201152742.5a75dc71@stein>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Sat, 2012-12-01 at 15:27 +0100, Stefan Richter wrote:
> On Nov 28 Peter Hurley wrote:
....
> > --- a/drivers/staging/fwserial/fwserial.c
> > +++ b/drivers/staging/fwserial/fwserial.c
> > @@ -179,7 +179,7 @@ static void dump_profile(struct seq_file *m, struct=
 stats *stats)
> >  /* Returns the max receive packet size for the given card */
> >  static inline int device_max_receive(struct fw_device *fw_device)
> >  {
> > -	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 13U) + 1);
> > +	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 11U) + 1);
> >  }
>=20
> The change is OK, but the overall function is debatable.
>   - The term 'card' in the comment is IMO confusing.  In the firewire
>     subsystem, 'card' is the parent device of a local node's fw_device.

Fair enough (although there is a 1:1 correspondence, if not
equivalence).

>   - Why the lower clamp value? Are you expecting buggy firmwares which
>     set bus_info_block.max_rec lower than actually supported?  I have
>     never seen such a bug; but if it existed, it is of course easy to mis=
s.
>     I have only ever seen one occurrence of a too low
>     bus_info_block.link_spd value in an SBP-2 bridge, where the firmware
>     programmer apparently copied firmware from an older S400 device series
>     to a newer S800 series and forgot to adapt that value.  But I am not
>     aware of such mistakes notably in OHCI-1394 devices which will for the
>     time being be the only devices that your driver deals with as peer
>     devices.
>     All in all, it seems to me that it is safer to take fw_device->max_rec
>     at face value.

Ok, I'll take out the lower clamp.

>   - Why the upper clamp value?  The only call site of this function also
>     looks at the payload limit imposed by the connection speed between
>     local node and peer, so you get the speed-dependent upper limit there
>     correctly and appropriately.

I'd rather leave this generic than specific to a particular caller.

> By the way, at least devices which are OHCI v1.0/ v1.1/ v1.2-draft
> compliant or RFC 2734 compliant are required by specification to support
> max_rec of 8 (512 bytes) or more.

I didn't know that. I'll add that comment to the function.

> > diff --git a/drivers/staging/fwserial/fwserial.h b/drivers/staging/fwse=
rial/fwserial.h
> > index 8b572ed..caa1c1e 100644
> > --- a/drivers/staging/fwserial/fwserial.h
> > +++ b/drivers/staging/fwserial/fwserial.h
> > @@ -374,10 +374,10 @@ static inline void fwtty_bind_console(struct fwtt=
y_port *port,
> >   */
> >  static inline int link_speed_to_max_payload(unsigned speed)
> >  {
> > -	static const int max_async[] =3D { 307, 614, 1229, 2458, 4916, 9832, =
};
> > -	BUILD_BUG_ON(ARRAY_SIZE(max_async) - 1 !=3D SCODE_3200);
> > +	static const int max_async[] =3D { 307, 614, 1229, 2458, };
> > +	BUILD_BUG_ON(ARRAY_SIZE(max_async) - 1 !=3D SCODE_800);
> >=20=20
> > -	speed =3D clamp(speed, (unsigned) SCODE_100, (unsigned) SCODE_3200);
> > +	speed =3D clamp(speed, (unsigned) SCODE_100, (unsigned) SCODE_800);
> >  	if (limit_bw)
> >  		return max_async[speed];
> >  	else
>=20
> The reasoning behind the table and behind the limit_bw module parameter is
> mistaken.  As long as there are packets pending, asynchronous traffic will
> always utilize all available bandwidth minus what is currently used by
> isochronous traffic, no matter how small or large the packets are.
>=20
> If you are worried about leaving enough bandwidth for isochronous traffic,
> don't be.  Isochronous arbitration always wins over asynchronous
> arbitration.

Yep, that was the reasoning. I'll note that as well.

> This also includes that you need not worry about an asynchronous packet or
> a sequence of asynchronous packets not fitting exactly into 0.2 =B7 125 =
=B5s.
> The isochronous cycle is allowed to last a bit longer or a bit shorter
> than 125 =B5s.  The cycle master ensures that the moving average of the
> isochronous cycle period is 125 =B5s.  What is going on there is called c=
ycle
> jitter, and it is perfectly normal and you neither need to nor are able to
> prevent it in your driver even if you wanted to.

Ok. I'll rip out the bandwidth limit logic.

To my mind, all the more reason for canonical implementations of these
functions in firewire.h (with the reasoning and commentary ;).

Thanks again,
Peter





