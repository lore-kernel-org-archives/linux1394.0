Date: Wed, 23 Jul 2014 17:13:10 +0200
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140723151310.GA29360@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
	<20140716135959.GA11877@trinnov.com> <20140719134403.710f6df5@kant>
MIME-Version: 1.0
In-Reply-To: <20140719134403.710f6df5@kant>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

First of all, I realized I've not clearly explained the subjects of my
last two emails dated from 17 july. The first one "Re: Isochronous
streaming with VT6315 OHCI" was only refering to the ohci xmit drop
issue that disappears when the CPU nevers goes to C3 idle state (let's
call it "issue 2" to simplify communication), and was intended to be a
summary for this problem, mainly for the intel_idle maintainers. The
second email "Re: Isochronous streaming with VT6315 OHCI - Summary" was
a summary of all issues I've been across with this card (thus that issue
2 but also the first issue I had with this card: the IRQ disparition).
Sorry for that.

Le samedi 19 juillet =C3=A0 13:44, Stefan Richter a =C3=A9crit:
> To recall,
>   - I took a VT6315 rev 01 card into operation not long ago,
>   - I had a single incident of this card suddenly no longer sending any
>     interrupt at all after I began using MSI with this card, with a
>     workload of FFADO + Focusrite Saffire PRO 24 (16 capture channels, 8
>     playback channels, set to 44.1 kHz), after the session had about 320
>     million interrupts.
> Attempting to see whether removal of QUIRK_NO_MSI had an influence, I have
> been running two further sessions with the very same workload (which is
> apparently a lot less demanding than yours):
>   - With QUIRK_NO_MSI reintroduced, I had a circa 16 days long session
>     with 480 million interrupts and no apparent problem.  I ended the
>     session while VT6315 was still functioning fine.
>   - QUIRK_NO_MSI removed again, i.e. VT6315 again sending MSI instead of
>     classic IRQs, I am now having a 19 days long session with almost 600
>     million interrupts, VT6315 still going strong.
> Obviously, this workload, which I repeated in the 2nd and 3rd session for
> consistency with the 1st session, is insufficient for the purpose of
> reproducing the issue in any reasonable timeframe.

Yes, you are not in a streaming situation where I had the problem. As I
wrote, the IRQ-disparition problem (issue 1) only occurs (from what I
saw) when dealing with packets of size more than 1k. This is when
streaming either
  - 16 channels at 96kHz=20
  - or 8 channels at 192kHz
As far as I recall, streaming 8ch at 96kHz always worked fine for me,
whatever the quirk or kernel version. I always stream the same way in
both directions (so playback and capture 16 channels at 96kHz). Without
the QUIRK_NO_MSI, the interrupts stops immediately for me.

> > For now, I reverted to "QUIRK_CYCLE_TIMER | QUIRK_NO_MSI" settings, as =
it
> > works less badly this way...
>=20
> You mean, QUIRK_NO_MSI makes the issue (of VT6315 stopping to send
> interrupts) less frequent, but it does not fix the issue entirely.
> Did I understand correctly?

The QUIRK_NO_MSI makes this issue 1 disappear completely. Sorry for not
having been clear enough. The "less badly" was refering to the other
(apparently unrelated) problem I have with this card: the xmit drops
(issue 2, that was still occurring when I wrote the email you are
refering).


> One difference is that the old stack lets you choose between buffer-fill
> IR and packet-per-buffer IR and defaulted to buffer-fill, while the
> current stack always uses packet-per-buffer.  Did you use the default
> buffer-fill when you ran the old stack?

As I said in my mail from 27 january, I was using both in
packet-per-buffer DMA mode. The difference seems to mainly lie in the
way the context programs are done. But now, I'm not having issue 1
(IRQ disparition) any longer, as long as I use the NO_MSI quirk
and my streaming implementation that splits the amdtp header from the
payload.


> > - I noticed more or less the same behaviour with a TI XIO2200A OHCI.
> >   "more or less" because the 100% CPU load trick does not fix the
> >   problem so magically (event though it reduces the number of drops)
>=20
> What "same behaviour"?  Packet drops?  Or/ and the OHCI eventually
> stopping to raise any interrupts?

The packet drop (issue 2) (BTW, that whole mail from 16 july was
refering to issue 2, except the introduction about the QUIRK, that
affected issue 1)

>=20
> Which reminds me:
> IIRC there had been occasional reports by FFADO users who observed that
> jackd/FFADO would eventually stop to stream, and that they could not quit
> jackd, not even by kill -9, and the only measure for recovery was to
> reboot.  Unfortunately I have no recollection whether particular OHCIs
> where involved.

Could be interresting indeed. Could be related to issue 1 (issue 2 does
not make the program hang but creates holes in the streaming).

Best regards,

Remy

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
5 rue Edmond Michelet, 93360 Neuilly-Plaisance,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



