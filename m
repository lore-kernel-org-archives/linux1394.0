Date: Mon, 17 Mar 2014 15:00:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Generating bus-reset by kernel module in the other subsystem
Message-ID: <20140317150049.746e82e1@stein>
In-Reply-To: <5326B651.4070309@sakamocchi.jp>
References: <5326B651.4070309@sakamocchi.jp>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 17 Takashi Sakamoto wrote:
> 1.Currently, I want to use 'fw_schedule_bus_reset()' in my drivers. This
> symbol is exported but there is no headers to other subsystem. Are there
> any reasons?

As Clemens already wrote, the symbol is currently used by the core itself
and by the low-level driver ( = link-layer controller driver, i.e.
firewire-ohci), but not by any high-level driver ( = protocol driver or
unit architecture driver, i.e. SBP-2 initiator or target, firewire-net,
DVB or sound drivers).  firewire-core's API to the low-level driver is
mainly provided by drivers/firewire/core.h, which is why
fw_schedule_bus_reset is declared in core.h rather than <linux/firewire.h>.

So, if you indeed need it in a sound driver, move the declaration from
core.h to <linux/firewire.h>, best in the same patch in which you begin to
use the symbol.

> 2.I have a plan to use this function with wait_queue in driver's probe()
> function. Once generating bus-reset in probe(), the driver's update() is
> called. Then the wait_queue is completed and probe() continue to
> process. But I'm afraid of race condition between probe() and update().
> Does this way work well?

It is not going to work in this exact way.  fw_driver.probe(), .update(),
and .remove() are strictly serialized against each other.   This means
among else that .update() will not be called before .probe() returned
successfully.

I think scheduling the bus reset would have to be the very last step that
your .probe() performs; then it needs to return and leave the rest of the
work to .update().  While it wouldn't be a problem to let .probe() wait
for as long as it can take to receive the bus reset, .probe() wouldn't
receive the updated generation and node ID from firewire-core.  You get
these only in .update().

An alternative would be to implement this device quirk in firewire-core
instead of in the device driver.  I would prefer if device quirk handling
is done in the device driver, not in core.  However, in some cases we had
to put the device quirk handling into the core because there was simply no
other way to do it:
  - firewire: core: handle ack_busy when fetching the Config ROM
    https://git.kernel.org/linus/aaff12039ffd
    (This is only a partial solution though; the rest is implemented
    in userspace.)
  - firewire: core: fix unstable I/O with Canon camcorder
    https://git.kernel.org/linus/6044565af458
  - firewire: core: check for 1394a compliant IRM, fix inaccessibility of Sony camcorder
    https://git.kernel.org/linus/10389536742c
  - firewire: core: fix "giving up on config rom" with Panasonic AG-DV2500
    https://git.kernel.org/linus/d54423c62c2f

> Let me describe a reason to generating bus-reset by my drivers.
> 
> I've confirmed two devices often send no response in asynchronous
> transactions. This frequently causes transaction timeouts and a lack of
> smooth operation. Please see:
> [alsa-devel] [PATCH 39/39] bebob: Add support for M-Audio special
> Firewire series
> http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073484.html
> [alsa-devel] [PATCH 18/39] firewire-lib: Add a fallback at RCODE_CANCELLED
> http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073463.html

This quirk (ack_pending but no response packet) is obviously different
from the examples above (pause needed between ack_busy and request retry;
bus reset storms; malformed Configuration ROM).

> But a few days ago, I experienced that bus-reset changes this state.
> Once I generate bus-reset by FFADO tools or jujuutils, my device
> correctly send responses against requests from drivers.
> 
> The person who has another one also experienced similar situation.
> According to his experience, any AV/C transactions seem to cause this
> situation.
> 
> I don't know the reason that the devices need several bus reset. For me,
> all of devices are like 'black box'. But I guess bus-reset from other
> devices initializes device's internal queue and device's firmware
> requires this initialization.

Does this bus reset, which unjams the device, also cause a change of
bus topology?  In other words, is the root node after the reset
different from the one before the reset?
-- 
Stefan Richter
-=====-====- --== =---=
http://arcgraph.de/sr/



