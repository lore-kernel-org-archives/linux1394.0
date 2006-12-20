Message-ID: <45898359.9020303@redhat.com>
Date: Wed, 20 Dec 2006 13:39:21 -0500
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] New firewire stack - updated patches
References: <20061220005822.GB11746@devserv.devel.redhat.com>
	<458956CB.7060004@joow.be>
In-Reply-To: <458956CB.7060004@joow.be>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Pieter Palmers wrote:
> Kristian H=F8gsberg wrote:
>> Hi,
>>
>> Here's a new set of patches for the new firewire stack.  The changes
>> since the last set of patches address the issues that were raised on
>> the list and can be reviewed in detail here:
> .. for some reason I didn't get patch 3/4 and 4/4 on the linux1394-devel=
=20
> list, so I'll reply to this one.
>=20
> I would suggest a reordering of the interrupt flag checks. Currently the=
=20
> interrupts that are least likely to occur are checked first. I don't see=
=20
> why. I would reorder the check such that ISO interrupts are checked=20
> first, as they have the most stringent timing constraints and are most=20
> likely to occur (when using ISO traffic).

All the interrupt handler does is schedule tasklets and they are all handle=
d=20
before returning to userspace.  So not matter how you order them it's going=
 to=20
take the same time.  If you want to defer handling of async traffic to afte=
r=20
your userspace handler has run, you need to schedule a work_struct for=20
handling the async events.

Having said that, I doubt that the latency between iso interrupt and user=20
space handler imposed by the irq handler and the tasklets will be a problem=
.=20
All the async tasklets do is copy the data out of the DMA buffers, possibly=
=20
lookup a corresponding request and eventually call complete() on some struc=
t=20
completion.  The worst case is the bus reset tasklet which does the topolog=
y=20
walk, but even that is pretty fast.

> After processing the ISO interrupts (and maybe the Async ones), a bypass=
=20
> could be inserted to exit the interrupt handler when there are no other=20
> interrupts to be handled. All other interrupts are to report relatively=20
> rare events or errors (error handling still to be added I assume). The=20
> effective run-length of the interrupt handler would be shorter using=20
> such a bypass, especially in the case where there is a lot of ISO traffic.
>=20
> I'm looking forward to your ISO implementation, and I hope to=20
> incorporate it into FreeBob really fast.

Sounds great, I'll get to the isochronous receive feature as soon as possib=
le.=20
  I'm open to changing the interrupt handling if we can acheive lower laten=
cy,=20
but we need to be able to measure it before we start making changes.

cheers,
Kristian




