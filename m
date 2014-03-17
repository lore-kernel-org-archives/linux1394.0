Message-ID: <5326D0AA.8060403@sakamocchi.jp>
Date: Mon, 17 Mar 2014 19:38:34 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp> <5326C47E.1010302@ladisch.de>
In-Reply-To: <5326C47E.1010302@ladisch.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, linux1394-devel@lists.sourceforge.net

Hi Clemens,

>> 1.Currently, I want to use 'fw_schedule_bus_reset()' in my drivers. This
>> symbol is exported but there is no headers to other subsystem. Are there
>> any reasons?
>
> It is exported from firewire-core so that firewire-ohci can use it.
> So far, it hasn't been used anywhere else, so it was not necessary
> to have it in a public header.

So if there are some practical reasons, can I request to move the 
prototype from core.h to firewire.h?

> Just move it from core.h to firewire.h.

Yes. I've tested with the changed header and confirmed my driver 
generates bus-reset.

>> 2.I have a plan to use this function with wait_queue in driver's probe()
>> function. Once generating bus-reset in probe(), the driver's update() is
>> called. Then the wait_queue is completed and probe() continue to
>> process. But I'm afraid of race condition between probe() and update().
>> Does this way work well?
>
> fw_schedule_bus_reset() just calls queue_delayed_work(); the update()
> callback would not be run synchronously.
>
> In any case, on the FireWire bus, everything is asynchronous; it is
> already possible for a bus reset to happen at _any_ time.  AFAIK the
> device callbacks are already protected against such races.

Hm. In my plan, just after calling 'fw_schedule_bus_reset()', my drivers 
executes any transactions.
So, if possible, I make my drivers to execute transactions after 
processing bus-reset.
But I think there are no ways except for adding sleep any msecs...

>> I've confirmed two devices often send no response in asynchronous
>> transactions. This frequently causes transaction timeouts and a lack of
>> smooth operation.
>> But a few days ago, I experienced that bus-reset changes this state.
>
> I doubt that M-Audio has bothered to implement it, but have you tried
> writing to the RESET_START register?

I did:
$ ./lsfirewire
fw0: Linux Firewire Juju
fw1: M-AUDIO FW 1814
$ ./firewire-request /dev/fw1 write 0xfffff000000c 0xffffffff

Referring to IEEE1212, there is no indication about the value to write 
into this register. So I understand any quadlet values have the same 
effect, 'command reset'.

[ 4061.934918] firewire_ohci 0000:0c:06.0: AT spd 2 tl 0f, ffc0 -> ffc1, 
ack_pending , QW req, fffff000000c = ffffffff
[ 4061.935588] firewire_ohci 0000:0c:06.0: AR spd 2 tl 0f, ffc1 -> ffc0, 
ack_complete, W resp
[ 4066.172330] firewire_ohci 0000:0c:06.0: AT spd 2 tl 10, ffc0 -> ffc1, 
ack_pending , QW req, fffff000000c = 11111111
[ 4066.173038] firewire_ohci 0000:0c:06.0: AR spd 2 tl 10, ffc1 -> ffc0, 
ack_complete, W resp
[ 4070.433534] firewire_ohci 0000:0c:06.0: AT spd 2 tl 11, ffc0 -> ffc1, 
ack_pending , QW req, fffff000000c = 00000000
[ 4070.434185] firewire_ohci 0000:0c:06.0: AR spd 2 tl 11, ffc1 -> ffc0, 
ack_complete, W resp

But these operations seem to have no effect...

On the other hand, short or long bus-reset have an expected effect.


Thanks

Takashi Sakamoto
o-takashi@sakamocchi.jp




