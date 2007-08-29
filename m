Message-ID: <46D5A0F0.6040902@s5r6.in-berlin.de>
Date: Wed, 29 Aug 2007 18:38:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-ohci: failure paths in bus_reset_tasklet
References: <46C6F109.50501@s5r6.in-berlin.de>
	<59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>
In-Reply-To: <59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 8/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
>>   - If the selfID generation has changed while reading the selfID
>>     buffer, ohci->node_id (and ohci->self_id_buffer) was already
>>     updated, but the tasklet returns.  Ditto, doesn't the stack operate
>>     with a stale bus generation now?
> 
> Yes, and that's by design.  Again, if the selfID generation changes
> while reading out the self IDs it's because a new reset is in
> progress.  So the tasklet just returns and expects to be rescheduled.
> The stack is intentionally left with a stale generation to prevent
> packets from being sent in this state.

Not only card->generation and the various device->generation are stale
like desired.  ohci->generation has the same old value too.

ohci->generation and card->generation are updated almost simultaneously
(after the selfID phase was handled successfully and before the topology
is reevaluated).

Maybe set ohci->generation already in the IRQ handler?  Or remove
ohci->generation and use card->generation in its place?

A pro pos:

  - sbp2_login and sbp2_reconnect send the management ORBs with
    card->generation.  Shouldn't they use device->generation?

  - device->generation, device->node_id, and device->state are accessed
    without lock protection.  We may want to check all their accesses
    for need of compiler barriers or even memory barriers.
-- 
Stefan Richter
-=====-=-=== =--- ===-=
http://arcgraph.de/sr/



