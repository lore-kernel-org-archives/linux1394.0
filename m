Message-ID: <5326C47E.1010302@ladisch.de>
Date: Mon, 17 Mar 2014 10:46:38 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp>
In-Reply-To: <5326B651.4070309@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> 1.Currently, I want to use 'fw_schedule_bus_reset()' in my drivers. This
> symbol is exported but there is no headers to other subsystem. Are there
> any reasons?

It is exported from firewire-core so that firewire-ohci can use it.
So far, it hasn't been used anywhere else, so it was not necessary
to have it in a public header.

Just move it from core.h to firewire.h.

> 2.I have a plan to use this function with wait_queue in driver's probe()
> function. Once generating bus-reset in probe(), the driver's update() is
> called. Then the wait_queue is completed and probe() continue to
> process. But I'm afraid of race condition between probe() and update().
> Does this way work well?

fw_schedule_bus_reset() just calls queue_delayed_work(); the update()
callback would not be run synchronously.

In any case, on the FireWire bus, everything is asynchronous; it is
already possible for a bus reset to happen at _any_ time.  AFAIK the
device callbacks are already protected against such races.

> I've confirmed two devices often send no response in asynchronous
> transactions. This frequently causes transaction timeouts and a lack of
> smooth operation.
> But a few days ago, I experienced that bus-reset changes this state.

I doubt that M-Audio has bothered to implement it, but have you tried
writing to the RESET_START register?


Regards,
Clemens



