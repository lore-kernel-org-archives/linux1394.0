Message-ID: <4A8059E2.8020607@s5r6.in-berlin.de>
Date: Mon, 10 Aug 2009 19:33:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	
	<1249656488.3886.36.camel@localhost.localdomain>
	<59ad55d30908100832o235765et3442fdb152cffd85@mail.gmail.com>
In-Reply-To: <59ad55d30908100832o235765et3442fdb152cffd85@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, dcm@acm.org

Kristian H=F8gsberg wrote:
> On Fri, Aug 7, 2009 at 10:48 AM, David Moore<dcm@mit.edu> wrote:
>> On Fri, 2009-08-07 at 16:05 +0200, Stefan Richter wrote:
>>> Anyhow.  We should find out whether there are real performance benefits
>>> of dual buffer mode (when it works).  Depending on the outcome, we
>>> should remove dual buffer IR from firewire-ohci.
>> IIRC, the purpose of dual buffer was never performance improvements.  It
>> was helpful because it allowed you to strip header from payload without
>> needing to know the size of packets in advance.
>=20
> But that allows a big performance improvement - assembling the
> streaming payload directly from DMA.  In many streaming cases the
> payload size is inherently unpredictable, for eample, you may be
> streaming from a devices not clocked from the ieee1394 bus and then
> there's no knowing when that device have to send an empty or smaller
> packet to adjust to the ieee1394 clock domain.  That doesn't happen
> for libdc1394, but the streaming protocols described by iec61883 work
> that way.  This means that you can't set up preprogrammed
> packet-per-buffer descriptors to split headers and payload, only
> dual-buffere works here.
>=20
> Except apparently it doesn't work.  And even when it works as
> described in the spec, it has a number of nasty special cases that
> makes it hard to work with.  So I wouldn't object to phase it out, but
> when it works it does let you do zero copying iso receive, which none
> of the other receive modes do.

OK.  Let's summarize what the three IR modes can do for us.  Since the=20
whole affair puts me into a half-glass-empty mood at best, I only list=20
the constraints of each mode.

Dual-buffer
   - Many chips don't implement it because they are OHCI 1.0 (1997)
     chips.  Those are still manufactured today.
     Some of the OHCI 1.1 (2002) chips have dual-buffer related errata
     which have been unknown to anybody because Juju is apparently the
     first stack to use that mode.
   - Doesn't support multi-channel reception ( =3D listen to /n/ channels
     in /1/ DMA context rather than /n/ DMA contexts).

Packet-per-buffer
   - Allows for contiguously placed payload (if the 1394 iso header is
     discarded, or with respectively tailored DMA programs also with
     1394 iso header and/ or format-specific header e.g. CIP header
     placed into a separate buffer) --- but only if the stream format
     consists of fixed-length packets (in all cycles).
     This latter condition is not guaranteed for 61883 streams because
     of occasional empty packets.

Buffer-fill
   - Allows for contiguously placed payload, but only if the 1394 iso
     header is discarded and no format-specific header e.g. CIP header
     needs to be split off.

Multi-channel reception generally doesn't lend itself to contiguous=20
placing of payloads.  Zero-copy could only be achieved if the consumer=20
of the received streams supports some sort of scatter-gather and the=20
1394 IR bridge driver constructs scatter-gather lists for the consumer=20
on the fly.

Now I wonder, what does our current implementation do?

AFAIU, IR behaves consistently in case of stream formats with fixed=20
sized packets (if the application set struct fw_cdev_queue_iso.size=20
accordingly).  But in case of variably sized packets (and generally=20
always when the received packet size differs from struct=20
fw_cdev_queue_iso.size + struct fw_cdev_create_iso_context.header_size),
   - fw-ohci in dual-buffer mode will pack the payloads,
   - fw-ohci in packet-per-buffer fallback mode will place the payloads
     at *unpredictable* places,
won't it?

IOW, reception of any streams with variably sized packets is currently=20
broken because the application has no way to determine the location of=20
packets in the mmap'ed buffer.

Or am I missing something?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- -=3D-=3D-
http://arcgraph.de/sr/



