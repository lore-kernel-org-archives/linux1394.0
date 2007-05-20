From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
Date: Sun, 20 May 2007 17:37:39 +0200
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705201703.37561.arnd@arndb.de>
	<46506912.9020904@s5r6.in-berlin.de>
In-Reply-To: <46506912.9020904@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200705201737.40631.arnd@arndb.de>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org, linux-kernel@vger.kernel.org

On Sunday 20 May 2007, Stefan Richter wrote:
> maybe we should change
>=20
> /* argument to RAW1394_IOC_GET_CYCLE_TIMER ioctl */
> struct raw1394_cycle_timer {
> =A0=A0=A0=A0=A0=A0=A0=A0/* contents of Isochronous Cycle Timer register,
> =A0=A0=A0=A0=A0=A0=A0=A0 =A0 as in OHCI 1.1 clause 5.13 (also with non-OH=
CI hosts) */
> =A0=A0=A0=A0=A0=A0=A0=A0__u32 cycle_timer;
>=20
> =A0=A0=A0=A0=A0=A0=A0=A0/* local time in microseconds since Epoch,
> =A0=A0=A0=A0=A0=A0=A0=A0 =A0 simultaneously read with cycle timer */
> =A0=A0=A0=A0=A0=A0=A0=A0__u64 local_time;
> };
>=20
> to
>=20
> /* argument to RAW1394_IOC_GET_CYCLE_TIMER ioctl */
> struct raw1394_cycle_timer {
> =A0=A0=A0=A0=A0=A0=A0=A0/*
> =A0=A0=A0=A0=A0=A0=A0=A0 * least significant 32 bits are contents of Isoc=
hronous Cycle
> =A0=A0=A0=A0=A0=A0=A0=A0 * Timer register, as in OHCI 1.1 clause 5.13 (al=
so with
> =A0=A0=A0=A0=A0=A0=A0=A0 * non-OHCI hosts)
> =A0=A0=A0=A0=A0=A0=A0=A0 */
> =A0=A0=A0=A0=A0=A0=A0=A0__u64 cycle_timer;
>=20
> =A0=A0=A0=A0=A0=A0=A0=A0/*
> =A0=A0=A0=A0=A0=A0=A0=A0 * local time in microseconds since Epoch,
> =A0=A0=A0=A0=A0=A0=A0=A0 * simultaneously read with cycle timer
> =A0=A0=A0=A0=A0=A0=A0=A0 */
> =A0=A0=A0=A0=A0=A0=A0=A0__u64 local_time;
> };
>=20
> before a libraw1394 with get-cycle-timer support is released.

Yes, if you still have the chance to change this without breaking
users, that would be ideal.

I assume that struct raw1394_iso_packets is already set in stone,
right? Otherwise it would be good to make that a compatible structure
as well.

	Arnd <><



