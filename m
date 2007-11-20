Message-ID: <4743400D.2060508@s5r6.in-berlin.de>
Date: Tue, 20 Nov 2007 21:14:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
In-Reply-To: <473B8193.4020503@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> This is an initial cut of Isochronous Receive support via OHCI 1.0
> controllers for the juju FireWire stack.

Thanks, this work is highly appreciated and welcome.  Regarding review
and upstream submission:  Last week I was away, this week I'm ill.  I
will nevertheless try to review it ASAP in order to submit it to -mm.  I
will also look for some DV and IIDC hardware to start testing
isochronous protocols.

> While buffer-fill IR mode would seem to be a bit better than
> packet-per-buffer IR mode for OHCI 1.0 controllers, the approach taken
> here was to use packet-per-buffer. It turned out to be a bit difficult
> (if not impossible) with buffer-fill to maintain the same API for both
> OHCI 1.0 and 1.1, so with this approach, no changes are needed to the
> juju-enabled userspace to get dv capture working, just this patch.

But buffer-fill is used via libraw1394/ raw1394/ ieee1394/ ohci1394
(a.k.a. rawiso), isn't it?  (I should look into the source instead of
asking this.)

> Of course, I wouldn't yet call it perfect, as my captures (via dvgrab
> and kino) tend to have a touch more artifacts in them than with a 1.1
> controller in the same system and I see the occasional packet dropped,

I'm totally unfamiliar with DV formats and protocol, hence I have no
idea what the consequences of dropped packets on the resulting video
are.  *If* buffer-fill is necessary to solve this and the userspace ABI
prevents the use of buffer-fill, then an ABI change (or extension) would
be the right thing to do.  But can't there be shortcuts taken for the
special(?) case of supporting clients of the old stack's (and
libra1394's) rawiso interface?

> but its still a lot better than nothing, eh?

Needless to say, as long as the new stack drops packets on systems where
the old stack doesn't, or even if there will merely remain a
considerably higher CPU load than with the old stack, it is not a
feasible replacement for the old stack.  Also, if it takes us too long
to resolve this, we will eventually be asked what's up with having two
IEEE 1394 stacks in the kernel for so long, one stagnating and the other
partially unusable, and both clearly undermaintained.
-- 
Stefan Richter
-=====-=-=== =-== =-=--
http://arcgraph.de/sr/



