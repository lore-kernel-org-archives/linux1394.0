Message-ID: <59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>
Date: Wed, 29 Aug 2007 11:44:15 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: fw-ohci: failure paths in bus_reset_tasklet
In-Reply-To: <46C6F109.50501@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <46C6F109.50501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 8/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Kristian,

Sorry for the late reply here.  In general, if something goes wrong
during the bus reset tasklet, the assumption is that a new bus reset
is in progress.

> if a problem is encountered while handling a bus reset (or rather, a
> selfID complete event), the tasklet returns after part of its work done:
>
>   - If the node ID is invalid, the tasklet returns and everything is
>     left in the old state.  Doesn't the stack operate with a stale bus
>     generation now?

The node ID is set to invalid when a new bus reset is detected.  Thus,
the tasklet just returns and expects to be rescheduled once the
selfIdComplete interrupt fires for the bus reset in progress.

>   - If a selfID packet is invalid (2nd quadlet is not the inverse of the
>     first quadlet), /no/ error handling is done --- bus_reset_tasklet
>     proceeds happily.  Shouldn't we reject wrong selfIDs?

Hm, yes, maybe we should.  I guess if we receive wrong selfIDs a new
bus reset isn't necessarily in progress, and we may have to schedule
one ourselves.  If we do, we need to make sure we don't loop, so we
should use the same technique  as the bus manager: max 5 resets for a
given topology.  If a device is plugged in or out, we reset the
counter.

>   - If the selfID generation has changed while reading the selfID
>     buffer, ohci->node_id (and ohci->self_id_buffer) was already
>     updated, but the tasklet returns.  Ditto, doesn't the stack operate
>     with a stale bus generation now?

Yes, and that's by design.  Again, if the selfID generation changes
while reading out the self IDs it's because a new reset is in
progress.  So the tasklet just returns and expects to be rescheduled.
The stack is intentionally left with a stale generation to prevent
packets from being sent in this state.

Kristian



