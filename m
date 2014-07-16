Date: Wed, 16 Jul 2014 15:59:59 +0200
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140716135959.GA11877@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
	<20140715185351.GA28484@trinnov.com> <53C66BFC.4010500@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <53C66BFC.4010500@ladisch.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

First, I noticed that the last quirk settings for this VIA VT6315 makes
the whole firewire stack hang completely very quickly, the same way it
did before my re-writing of the AVS/ISO user stack (ie when using data
payloads of more than 1k), so most probably disparition of interrupts.
So I'm not sure if the last quirks changes were such a good idea... For
now, I reverted to "QUIRK_CYCLE_TIMER | QUIRK_NO_MSI" settings, as it
works less badly this way...

Some more information about the issue I reported:
- this double streaming 16 channels 96kHz works fine with an old kernel
  (ie old firewire stack)
- I noticed more or less the same behaviour with a TI XIO2200A OHCI.
  "more or less" because the 100% CPU load trick does not fix the
  problem so magically (event though it reduces the number of drops)
- for debuging purpose, I changed the skip-to-self behaviour to a
  skip-to-next behaviour (ie I changed the skip address of each context
  descriptor block from the block itself to the next block) so that I
  expected to get a xferstatus for the non-transmitted packet. I could
  get the memory dump corresponding to this skip:

34775280  02000008 00000000 347752D3 00000000   .........Rw4....
34775290  000244A0 04080000 00000000 00000000   .D..............
347752A0  00000008 347752C0 00000000 00000000   .....Rw4........
347752B0  180C0400 3478B400 347752D3 841103B7   ......x4.Rw4....
347752C0  20001002 D1A20490 00000000 00000000   ... ............

347752D0  02000008 00000000 34775314 00000000   .........Sw4....
347752E0  000244A0 00080000 00000000 00000000   .D..............
347752F0  180C0008 34775300 34775314 841103B8   .....Sw4.Sw4....   <- cycle=
 0x03B8
34775300  30001002 FFFF0490 00000000 00000000   ...0............

34775310  02000008 00000000 34775364 00000000   ........dSw4....
34775320  000244A0 04080000 00000000 00000000   .D..............
34775330  00000008 34775350 00000000 00000000   ....PSw4........
34775340  180C0400 3478B800 34775364 00000000   ......x4dSw4....   <- Nothi=
ng written by OHCI!!
34775350  30001002 D1B60490 00000000 00000000   ...0............

34775360  02000008 00000000 347753B4 00000000   .........Sw4....
34775370  000244A0 04080000 00000000 00000000   .D..............
34775380  00000008 347753A0 00000000 00000000   .....Sw4........
34775390  180C0400 3478BC00 347753B4 841103BA   ......x4.Sw4....   <- cycle=
 0x03BA
347753A0  40001002 D1CA0490 00000000 00000000   ...@............

The skipped packet begins here at address 34775310 and we can see that
the status was written by the OHCI for packets before and after
(corresponding to cycles 0x03B8 and 0x03BA), but the OHCI didn't write
anything for cycle 0x03B9.


Le mercredi 16 juillet =C3=A0 14:11, Clemens Ladisch a =C3=A9crit:
> > - the drops occur more or less in the middle of an IRQ period (typically
> >   on the 10th or 13th cycle of a period when I use IRQ periods of 20),
> >   so this does not seem to be a kind of kernel-going-past-the
> >   -last-packet problem.
>=20
> How many periods are you using?

I'm using 4 periods of 20 cycles

> What happens with a period length of, say, 200 frames?

The same thing, drops occur quickly

> > - cherry on the cake: the drops stop completely if one of the CPU cores
> >   (I'm using an Intel i3-3220T with 2 hyperthreaded cores) is 100%
> >   loaded!
>=20
> Strange.  I have seen large differences in asynchronous throughput (due
> to smaller interrupt wakeup latencies), but isochronous transfers should
> not be affected by CPU latencies as long as the queue does not underrun.

Yes, I checked this is not an underrun. See above: the OHCI continued to
stream, it just skipped a cycle

> The only difference I see is that a CPU going to sleep will flush its
> caches, but this should reduce the latencies when the controller is
> reading that data from RAM, so the effect should be the exact opposite.

Interresting.
But I'm not an expert (at all) about CPU caches and all the like... I
was even not able to find the code that the CPU executes in the kernel
when sleeping (even though I grepped the kernel with "idle" and "hlt"),
aka the "swapper" process if I'm right.

I will continue investigations...

Regards,
R=C3=A9my

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
5 rue Edmond Michelet, 93360 Neuilly-Plaisance,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



