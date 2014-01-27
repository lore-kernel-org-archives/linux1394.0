Date: Mon, 27 Jan 2014 11:10:38 +0100
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140127101038.GA2954@trinnov.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Le jeudi 23 janvier =C3=A0 23:32, Stefan Richter a =C3=A9crit:
> This thread apparently ended with the finding that an Intel based PC
> eventually started to work for the reporter, while an AMD based PC
> continued to have the issue that at some point no interrupts were coming
> from the VT6315 anymore.  You have got an Intel based PC, but still it may
> be the same problem.

Indeed, I have an intel-based platform.

> One of the bigger differences is that isochronous reception can be done in
> OHC-1394 buffer-fill DMA mode or in OHCI-1394 packet-per-buffer DMA mode
> at the choice of the application, with the former being the default if the
> application doesn't choose otherwise.  In the "newer" stack,
> packet-per-buffer mode is always used, and packets are split over two
> buffers.  (That way, header data is written into a separate buffer.)

Thank you for this information. I could get more in depth in the ohci
docs and in the sources, with some clue in mind.
So I could see that, with the userspace I use, both versions use
packet-per-buffer DMA mode, the difference being indeed that the old
stack was using only one buffer per packet (header and payload in the
same buffer), while the new stack splits each packet into header and
payload. I will dig in this direction, which seems to be the most
significant difference I've seen right now between both stacks.

>=20
> Is your software isochronously transmitting, or receiving, or both?

Both.

> > I saw in the above mentioned link that "The old driver stack would time
> > out even after missing AT-req IRQ, as would earlier versions of the
> > newer driver stack --- at the risk of races with transaction completion
> > though."... I would be quite interested to test the "earlier" behavior
> > of the new stack, because getting the "risk of races with transaction
> > completion" is for me far more preferable than having nothing working
> > and getting all the stack locked-up.
>=20
> This earlier behavior would avoid that processes get stuck in D state (if
> caused by outbound async transactions).  But it would of course be
> immaterial to the underlying problem that VT6315 stops working.

Indeed this would not solve the actual problem. I was just looking for
any idea, just in case.

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
2 avenue de l'Europe,  94360 Bry sur Marne,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



