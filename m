From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030227192118.C25793@morpheus>
References: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Feb 28, 2003 at 01:02:44AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 16:22:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Dan Dennedy <dan@dennedy.org>, Steve Kinneberg <kberg@pobox.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, Mark Knecht <mknecht@controlnet.com>

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Anyway, I went back using dv1394 instead, and that had it=B4s benefits. N=
ow
> I got the mmaped API I missed in raw1394, so I got one memcpy less, which
> made the cpu usage go down to halv, compared to using raw1394, that=B4s n=
ice.

Really? I wonder why the dv1394 mmap API is performing better than
rawiso, they should be almost the same! (hmm, you might want to try
different irq_intervals in iso_xmit_init(), that could be the
difference).

rawiso does mmap the DMA buffer just like dv1394, the only difference
is that you have to place packets in there one by one rather than
contiguously. (this may change in a future rawiso version...)

Also, why is dv1394 working but rawiso not working? Is it because
dv1394 buffers an entire frame at once? dv1394's timestamp algorithm
is the same one in dvout.c.

> 1, The small: How can I get notified of bus resets in dv1394.

This is one of the problems with dv1394 and the reason we eventually
want to do everything with rawiso. There is no easy way to get bus
reset notifications.=20

The best I can suggest is to use raw1394 - init a raw1394 handle for
the device and set a raw1394 bus reset handler. (You can operate both
dv1394 and raw1394 on the same card).

If it really becomes a problem I could add a separate field from
dropped_frames, like bus_resets, but that would be a hack... Better to
just get everything switched over to rawiso!!

> 2, The big: All to often when a bus reset occurs I seem to get stuck in
> "In Bus Reset" state. Sometimes it=B4s enough to issue a new bus reset, by
> pulling out or in a cable, but sometimes I have to remove the ieee1394
> modules and add them again to get it working.

This is probably an ohci1394 issue, I'm ont sure..

Regards,
Dan



