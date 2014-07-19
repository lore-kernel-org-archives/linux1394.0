Date: Sat, 19 Jul 2014 22:06:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140719220619.60ac3a41@kant>
In-Reply-To: <20140719134403.710f6df5@kant>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
	<20140716135959.GA11877@trinnov.com> <20140719134403.710f6df5@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 19 Stefan Richter wrote:
> On Jul 16 R=E9my Bruno wrote:
> > First, I noticed that the last quirk settings for this VIA VT6315 makes
> > the whole firewire stack hang completely very quickly, the same way it
> > did before my re-writing of the AVS/ISO user stack (ie when using data
> > payloads of more than 1k), so most probably disparition of interrupts.
> > So I'm not sure if the last quirks changes were such a good idea...
>=20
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

I am continue to test with FFADO + Focusrite Saffire PRO 24 now at 96 kHz
samplerate, giving 12 capture channels and 8 playback channels on that
device.  MSI is enabled for now.  First attempt to start jackd triggered
the IRQ loss immediately.  Second attempt is now running OK since 10
minutes.  Next update on MSI vs. no MSI to follow when I gathered
something that can be called statistics with both modes.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D=3D =3D--=3D=3D
http://arcgraph.de/sr/



