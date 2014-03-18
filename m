Message-ID: <53279837.9000100@sakamocchi.jp>
Date: Tue, 18 Mar 2014 09:49:59 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp> <20140317150049.746e82e1@stein>
In-Reply-To: <20140317150049.746e82e1@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

> It is not going to work in this exact way.  fw_driver.probe(), .update(),
> and .remove() are strictly serialized against each other.   This means
> among else that .update() will not be called before .probe() returned
> successfully.

Now I'm sure that they're strictly serialized.

>> Let me describe a reason to generating bus-reset by my drivers.
>>
>> I've confirmed two devices often send no response in asynchronous
>> transactions. This frequently causes transaction timeouts and a lack of
>> smooth operation. Please see:
>> [alsa-devel] [PATCH 39/39] bebob: Add support for M-Audio special
>> Firewire series
>> http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073484.html
>> [alsa-devel] [PATCH 18/39] firewire-lib: Add a fallback at RCODE_CANCELLED
>> http://mailman.alsa-project.org/pipermail/alsa-devel/2014-February/073463.html
>
> This quirk (ack_pending but no response packet) is obviously different
> from the examples above (pause needed between ack_busy and request retry;
> bus reset storms; malformed Configuration ROM).

The patch 39/39 includes an example of transactions without response and 
a lack of smooth operation. The patch 18/39 is an example of a solution 
for this state in Sound subsystem.

> Does this bus reset, which unjams the device, also cause a change of
> bus topology?  In other words, is the root node after the reset
> different from the one before the reset?

I don't know exactly. Could I request you to show the way to check it?


Thanks

Takashi Sakamoto
o-takashi@sakamocchi.jp




