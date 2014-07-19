Date: Sat, 19 Jul 2014 13:44:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140719134403.710f6df5@kant>
In-Reply-To: <20140716135959.GA11877@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
	<20140716135959.GA11877@trinnov.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 16 R=E9my Bruno wrote:
> First, I noticed that the last quirk settings for this VIA VT6315 makes
> the whole firewire stack hang completely very quickly, the same way it
> did before my re-writing of the AVS/ISO user stack (ie when using data
> payloads of more than 1k), so most probably disparition of interrupts.
> So I'm not sure if the last quirks changes were such a good idea...

To recall,
  - I took a VT6315 rev 01 card into operation not long ago,
  - I had a single incident of this card suddenly no longer sending any
    interrupt at all after I began using MSI with this card, with a
    workload of FFADO + Focusrite Saffire PRO 24 (16 capture channels, 8
    playback channels, set to 44.1 kHz), after the session had about 320
    million interrupts.
Attempting to see whether removal of QUIRK_NO_MSI had an influence, I have
been running two further sessions with the very same workload (which is
apparently a lot less demanding than yours):
  - With QUIRK_NO_MSI reintroduced, I had a circa 16 days long session
    with 480 million interrupts and no apparent problem.  I ended the
    session while VT6315 was still functioning fine.
  - QUIRK_NO_MSI removed again, i.e. VT6315 again sending MSI instead of
    classic IRQs, I am now having a 19 days long session with almost 600
    million interrupts, VT6315 still going strong.
Obviously, this workload, which I repeated in the 2nd and 3rd session for
consistency with the 1st session, is insufficient for the purpose of
reproducing the issue in any reasonable timeframe.

An observation:
FFADO occasionally logs messages like
    1476910691032: Warning (IsoHandlerManager.cpp)[1574] putPacket: reconst=
ructed CTR counter discrepancy=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20
    1476910691040: Warning (IsoHandlerManager.cpp)[1580] putPacket:  ingred=
ients: 1967, 2F967000, 31967A2A, 31966BE4, 31966A2A, 23, 24, 24, 609803818=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20
    1476910691043: Warning (IsoHandlerManager.cpp)[1581] putPacket:  diffcy=
 =3D 1=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20
I had the impression that there were fewer of those in the session with
classic IRQ, compared to the two sessions with MSI.  But I didn't count,
hence can't be sure.

> For now, I reverted to "QUIRK_CYCLE_TIMER | QUIRK_NO_MSI" settings, as it
> works less badly this way...

You mean, QUIRK_NO_MSI makes the issue (of VT6315 stopping to send
interrupts) less frequent, but it does not fix the issue entirely.
Did I understand correctly?

> Some more information about the issue I reported:
> - this double streaming 16 channels 96kHz works fine with an old kernel
>   (ie old firewire stack)

One difference is that the old stack lets you choose between buffer-fill
IR and packet-per-buffer IR and defaulted to buffer-fill, while the
current stack always uses packet-per-buffer.  Did you use the default
buffer-fill when you ran the old stack?

> - I noticed more or less the same behaviour with a TI XIO2200A OHCI.
>   "more or less" because the 100% CPU load trick does not fix the
>   problem so magically (event though it reduces the number of drops)

What "same behaviour"?  Packet drops?  Or/ and the OHCI eventually
stopping to raise any interrupts?

Which reminds me:
IIRC there had been occasional reports by FFADO users who observed that
jackd/FFADO would eventually stop to stream, and that they could not quit
jackd, not even by kill -9, and the only measure for recovery was to
reboot.  Unfortunately I have no recollection whether particular OHCIs
where involved.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D=3D =3D--=3D=3D
http://arcgraph.de/sr/



