Date: Sun, 15 Jun 2014 01:17:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140615011758.2817384f@kant>
In-Reply-To: <20140127100932.GB1557@trinnov.com>
References: <20140123154321.GA1557@trinnov.com> <20140123233205.628240b5@stein>
	<20140127100932.GB1557@trinnov.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

Just rediscovered this thread by accident.

On Jan 27 Remy Bruno wrote:
> Hi,
>=20
> Le jeudi 23 janvier =E0 23:32, Stefan Richter a =E9crit:
> > This thread apparently ended with the finding that an Intel based PC
> > eventually started to work for the reporter, while an AMD based PC
> > continued to have the issue that at some point no interrupts were coming
> > from the VT6315 anymore.  You have got an Intel based PC, but still it =
may
> > be the same problem.
>=20
> Indeed, I have an intel-based platform.
>=20
> > One of the bigger differences is that isochronous reception can be done=
 in
> > OHC-1394 buffer-fill DMA mode or in OHCI-1394 packet-per-buffer DMA mode
> > at the choice of the application, with the former being the default if =
the
> > application doesn't choose otherwise.  In the "newer" stack,
> > packet-per-buffer mode is always used, and packets are split over two
> > buffers.  (That way, header data is written into a separate buffer.)
>=20
> Thank you for this information. I could get more in depth in the ohci
> docs and in the sources, with some clue in mind.
> So I could see that, with the userspace I use, both versions use
> packet-per-buffer DMA mode, the difference being indeed that the old
> stack was using only one buffer per packet (header and payload in the
> same buffer), while the new stack splits each packet into header and
> payload. I will dig in this direction, which seems to be the most
> significant difference I've seen right now between both stacks.
>=20
> >=20
> > Is your software isochronously transmitting, or receiving, or both?
>=20
> Both.

I began to use a VT6315 rev 01 card about two months ago, first rather
infrequently.  Is it happens, this card exhibited a "doesn't send any
interrupts anymore" fit a few days ago too:
http://marc.info/?l=3Dlinux1394-devel&m=3D140247941417294

This was after one or several long sessions with jackd streaming over this
card.  Differences to your case:
  - I had jackd running at 44.1 kHz to a Focusrite Saffire PRO 24 (16
    capture channels, 8 playback channels); you mentioned 96 kHz, 16
    channels.
  - For me it died after having already served 300 million interrupts
    without any change in its workload; you said yours dies almost
    immediately after streaming started.
  - The reporter with DC1394 cameras on VT6315 in the older thread that
    you mentioned, http://marc.info/?l=3Dlinux1394-user&m=3D133647605312381,
    got his controller dying very shortly after start of streaming too.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- -=3D=3D- -=3D=3D=3D=3D
http://arcgraph.de/sr/



