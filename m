From: Olaf Hering <olh@suse.de>
Subject: list corruption in hpsb_packet_sent()
Message-ID: <20040314185456.GA17554@suse.de>
References: <20040308145240.6c61993d.akpm@osdl.org> <20040312233130.GA31228@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040312233130.GA31228@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 14 10:56:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> >  printing eip:
> > f983e944
> > *pde =3D 00000000
> > Oops: 0000 [#1]
> > PREEMPT SMP
> > CPU:    1
> > EIP:    0060:[<f983e944>]   Not tainted VLI
> > EFLAGS: 00010047
> > EIP is at hpsb_packet_sent+0x1d/0x91 [ieee1394]
> > eax: 00000009   ebx: f6f68000   ecx: 00200200   edx: ef9d3ac4
> > esi: 00000001   edi: ef9d3ac4   ebp: f2421f24   esp: f2421f20
> > ds: 007b   es: 007b   ss: 0068
> > Process rsync (pid: 20642, threadinfo=3Df2420000 task=3Df1729800)
> > Stack: f6f6a1bc f2421f54 f98595b3 00010800 f7fff080 00000000 f2421f6c f=
6f6a1e7
> >        00000292 f6f6a078 f6f6a1fc 00000000 f2420000 f2421f6c c01281f0 c=
04066ac
> >        00000001 c03d7aa8 0000000a f2421f80 c0127f39 00000046 f2420000 0=
0000012
> > Call Trace:
> >  [<f98595b3>] dma_trm_tasklet+0xac/0x1be [ohci1394]
> >  [<c01281f0>] tasklet_action+0x65/0xae
> >  [<c0127f39>] __do_softirq+0xa5/0xa7
> >  [<c0127f6c>] do_softirq+0x31/0x33
> >  [<c010aa87>] do_IRQ+0x155/0x1b9
> >  [<c02fb728>] common_interrupt+0x18/0x20
> >=20
> > Code: 8e c6 0f b6 8e 92 00 00 00 e9 ec fe ff ff 55 89 e5 43 88 4a 15 89=
 c3 0f b6
> >  42 17 a8 02 75 77 83 f9 02 74 45 f0 ff 4a 30 8b 4a 0f <39> 11 75 30 8b=
 02 39 50
> >  04 75 1f 89 48 04 89 01 c7 42 04 00 02
> > <0>Kernel panic: fatal exception in interrupt
> > In interrupt handler - not syncing
> >  _ interrupt handler - not syncingin interrupt8b 4a 04 <39> 11 75 30 8b=
 02 39 50

I just got that again on the ibook while updating the gcc cvs tree, 2.6.4, =
revision 1184.

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



