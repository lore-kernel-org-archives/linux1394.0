Date: Fri, 5 Feb 2021 12:26:38 +0100
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: firewire-ohci fails to initialize Texas Instruments
 XIO2213A/B/XIO2221 based controller on realtime kernels [5.4.91-rt50,
 5.10.8-rt24]
Message-ID: <20210205112638.xuduvuefy3auycht@linutronix.de>
References: <YBVG/PG7syFIUBno@hmbx>
 <20210201083441.ocucdvdrv37goz2s@linutronix.de>
MIME-Version: 1.0
In-Reply-To: <20210201083441.ocucdvdrv37goz2s@linutronix.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Runge <dave@sleepmap.de>
Cc: "Ahmed S. Darwish" <a.darwish@linutronix.de>, linux-rt-users@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On 2021-02-01 09:34:41 [+0100], To David Runge wrote:
> + firewire maintainer
>=20
> On 2021-01-30 12:46:04 [+0100], David Runge wrote:
> > On 2021-01-29 18:04:14 (+0100), Sebastian Andrzej Siewior wrote:
> > > I don't see anything wrong. There is small difference in timing and
> > > then the RT version does not do a thing while !RT keeps reseting=E2=
=80=A6
> > > Could you try non-RT with the
> > > 	threadirqs
> > >=20
> > > option?
> >=20
> > Yes, (sorry for not including that earlier D:) that fails the same way
> > as the realtime kernel:
> > https://pkgbuild.com/~dvzrv/bugs/2021/01/linux-5.4.91-kernel_threadirqs=
.log
>=20
> Could be specific to the chip or the ohci driver. Either way, the problem
> are the threaded interrupts.

David, could you please try a v5.10 kernel with threadirqs? I've been
just told that it works there on a ppc64 box.

> > Best,
> >=20
> > David

Sebastian



