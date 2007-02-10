From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: compat_ioctl (was [PATCH update] ieee1394: cycle timer read
	extension for raw1394/libraw1394)
Date: Sat, 10 Feb 2007 16:47:56 +0100
References: <45BA5CFD.6070900@joow.be>
	<tkrat.e06f68103e99e517@s5r6.in-berlin.de>
	<45CDD490.2020004@s5r6.in-berlin.de>
In-Reply-To: <45CDD490.2020004@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200702101647.59339.arnd@arndb.de>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Pieter Palmers <pieterp@joow.be>, Dan Dennedy <dan@dennedy.org>

On Saturday 10 February 2007 15:20, Stefan Richter wrote:
>=20
> I wrote on 2007-02-03:
> > +#define RAW1394_IOC_GET_CYCLE_TIMER=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0\
> > +=A0=A0=A0=A0=A0_IOR ('#', 0x30, struct raw1394_cycle_timer)
> ...
> > +/* argument to RAW1394_IOC_GET_CYCLE_TIMER ioctl */
> > +struct raw1394_cycle_timer {
> > +=A0=A0=A0=A0=A0/* contents of Isochronous Cycle Timer register,
> > +=A0=A0=A0=A0=A0 =A0 as in OHCI 1.1 clause 5.13 (also with non-OHCI hos=
ts) */
> > +=A0=A0=A0=A0=A0__u32 cycle_timer;
> > +
> > +=A0=A0=A0=A0=A0/* local time in microseconds since Epoch,
> > +=A0=A0=A0=A0=A0 =A0 simultaneously read with cycle timer */
> > +=A0=A0=A0=A0=A0__u64 local_time;
> > +};
> > =A0#endif /* IEEE1394_RAW1394_H */
>=20
> Hmm, is this struct padded on 64bit platforms?
> If so, would
> =A0=A0=A0=A0=A0=A0=A0=A0struct raw1394_cycle_timer {
> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0__u64 local_time;
> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0__u32 cycle_timer;
> =A0=A0=A0=A0=A0=A0=A0=A0};
> be padded too?

If one of these two is padded on a given CPU, the other one is as well,
because the structure alignment is defined as the maximum alignment
of one of its members (this is needed so that arrays work).

Both are padded on all 64 bit architectures that Linux runs on, but
on x86, you get the extra twist that the 32 bit version does not
have padding. To express the right structure for compat mode, you=20
need something like

#ifdef __x86_64__
typedef u64 compat_u64 __attribute__((packed, aligned(4)));
#else
typedef u64 compat_u64;
#endif
struct raw1394_cycle_timer {
        compat_u64 local_time;
        u32 cycle_timer;
};

	Arnd <><



