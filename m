Date: Tue, 15 Jul 2014 20:53:51 +0200
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140715185351.GA28484@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com> <20140615011758.2817384f@kant>
MIME-Version: 1.0
In-Reply-To: <20140615011758.2817384f@kant>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

Sorry, I'm not reading this mailbox very often...

Indeed, the interrupts disparition occurred at the very begining of the
streaming.

I've been able to dig a little big deeper into this problem. I didn't
send a follow-up because I'm still having some streaming problems, so
I'm not sure if my solution is 100% good.

What I've done so far to avoid the irq disparition problem is to send
the amdtp header separately from the samples (data payload). This is
done using the "headers" that can be sent using the kernel ioctl API.
This way, from the kernel/ohci point of view, each context descriptor bloc
contains the following descriptors:
* for empty packets (at 48kHz, we are sending 8 frames only during 3
  cycles out of 4 so that 8*3/4*8000 =3D 48k, the 4th one is empty):
  - OUTPUT_MORE-Immediate with the firewire headers
  - OUTPUT_LAST with the amdtp headers (2 quadlets following this
    descriptor)
* for packets with payload:
  - OUTPUT_MORE-Immediate with the firewire headers
  - OUTPUT_MORE with the amdtp headers (2 quadlets following the
    descriptor below)
  - OUTPUT_LAST with data referencing the sound frames (actual payload)

This way, the payload block has a power-of-two size (which is not the
case if you send the amdtp header along with the payload data), and the
card seems more happy.

As a reminder, I had problems from 96kHz 16 channels when putting the
amdtp header along with the frames, so this was a data block of size
0x408 =3D 1k+8
At 48kHz, I didn't have problems, even with the amdtp header along with
the data, so blocks of size 0x208=3D512+8 were OK.

So, maybe for your problem, you could check if you are not sometimes
sending data blocks of size more than 1024 bytes. This is the hint I can
provide as it seems to have been the cause of my problem.

BTW, I had to rewrite big parts of my program, without using libraw1394,
in order to send data the way I describe above.


However, I'm now having an even more mysterious problem: I have to
stream 16 channels to two DICEs (thus doing 32 channels). At 48k, this
is working fine. At 96kHz, the first stream starts fine (thanks to the
changes described above), but the second one has many cycle drops (the
VT6315 apparently often takes 2 cycles to send a data packet). And now
comes the even stranger stuff:
- the drops only occur to the second stream I start, not a single drop
  occurs on the first stream. This holds if I start the first stream on
  the second DICE (ie the drops still occur on the second stream, thus
  on the first DICE in this case).
- the drops occur more or less in the middle of an IRQ period (typically
  on the 10th or 13th cycle of a period when I use IRQ periods of 20),
  so this does not seem to be a kind of kernel-going-past-the
  -last-packet problem.
- cherry on the cake: the drops stop completely if one of the CPU cores
  (I'm using an Intel i3-3220T with 2 hyperthreaded cores) is 100%
  loaded! I just need to start a process doing a "while (1);" and the
  drops disappear! I tried changing the CPU affinity of the two
  streaming processes and of the loading process, without any effect: a
  cpu load on whatever core fixes the streaming done on (another)
  whatever core

I'm quite confused. I've tried many things, watched the context=20
descriptors list (whose length never gets too low), and still don't have
any clue why this is happening. I'm still using the firewire driver
from kernel 3.11.10, but I saw that there are almost no changes since. I
tried the patch you sent about MSI and cycle quirks, but it doesn't
change anything. However, I'll try the linux1394.git kernel just in
case...

Any idea welcome...

Regards,

R=C3=A9my




Le dimanche 15 juin =C3=A0 01:17, Stefan Richter a =C3=A9crit:
> Just rediscovered this thread by accident.
>=20
> On Jan 27 Remy Bruno wrote:
> > Hi,
> >=20
> > Le jeudi 23 janvier =C3=A0 23:32, Stefan Richter a =C3=A9crit:
> > > This thread apparently ended with the finding that an Intel based PC
> > > eventually started to work for the reporter, while an AMD based PC
> > > continued to have the issue that at some point no interrupts were com=
ing
> > > from the VT6315 anymore.  You have got an Intel based PC, but still i=
t may
> > > be the same problem.
> >=20
> > Indeed, I have an intel-based platform.
> >=20
> > > One of the bigger differences is that isochronous reception can be do=
ne in
> > > OHC-1394 buffer-fill DMA mode or in OHCI-1394 packet-per-buffer DMA m=
ode
> > > at the choice of the application, with the former being the default i=
f the
> > > application doesn't choose otherwise.  In the "newer" stack,
> > > packet-per-buffer mode is always used, and packets are split over two
> > > buffers.  (That way, header data is written into a separate buffer.)
> >=20
> > Thank you for this information. I could get more in depth in the ohci
> > docs and in the sources, with some clue in mind.
> > So I could see that, with the userspace I use, both versions use
> > packet-per-buffer DMA mode, the difference being indeed that the old
> > stack was using only one buffer per packet (header and payload in the
> > same buffer), while the new stack splits each packet into header and
> > payload. I will dig in this direction, which seems to be the most
> > significant difference I've seen right now between both stacks.
> >=20
> > >=20
> > > Is your software isochronously transmitting, or receiving, or both?
> >=20
> > Both.
>=20
> I began to use a VT6315 rev 01 card about two months ago, first rather
> infrequently.  Is it happens, this card exhibited a "doesn't send any
> interrupts anymore" fit a few days ago too:
> http://marc.info/?l=3Dlinux1394-devel&m=3D140247941417294
>=20
> This was after one or several long sessions with jackd streaming over this
> card.  Differences to your case:
>   - I had jackd running at 44.1 kHz to a Focusrite Saffire PRO 24 (16
>     capture channels, 8 playback channels); you mentioned 96 kHz, 16
>     channels.
>   - For me it died after having already served 300 million interrupts
>     without any change in its workload; you said yours dies almost
>     immediately after streaming started.
>   - The reporter with DC1394 cameras on VT6315 in the older thread that
>     you mentioned, http://marc.info/?l=3Dlinux1394-user&m=3D1336476053123=
81,
>     got his controller dying very shortly after start of streaming too.
> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D=3D=3D
> http://arcgraph.de/sr/

--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
5 rue Edmond Michelet, 93360 Neuilly-Plaisance,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



