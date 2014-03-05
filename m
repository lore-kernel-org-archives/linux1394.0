Message-ID: <5317701D.4030809@hurleysoftware.com>
Date: Wed, 05 Mar 2014 13:42:37 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>	<5311F319.5000009@hurleysoftware.com>
	<bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>
In-Reply-To: <bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On 03/05/2014 06:35 AM, Stephan Gatzka wrote:
>
>> I'm sorry to say this is a small fraction of the number of problems
>> with device work.
>>
> ...
>
> Understood. And I'm absolutely willing to help to sort this out.
> But ATM I don't know how to approach this.

Neither do I, at least not with certainty.

My first 2 attempts at fixing the device work inversions led me
to realize the scope of the problem. When I failed the second time
is when I wrote that last email, so at least you weren't wasting
your time.

At this point, I *think* the proper re-design is to only perform
state transitions within the device work itself: fw_node_event()
would only set a "next state" and schedule device work (atomically).

What needs to be determined is if the entire chain of previous
fw_node_event()'s needs to be preserved and evaluated in sequence
or if every chain can be collapsed with each new run of device work
such that only a single "next state" needs to be tracked.

What I'm doing now is trying to come up with a complete list of
things I'd like fw_node_event() + device work to do, and see if
any preclude conditionally setting a "next state" (as opposed to
adding to a list of previous events).

For example:
- Don't re-schedule device work if a config ROM transaction
   returns RCODE_GENERATION
- Move up device work scheduling delay for certain fw_node_events;
   fw_node_event(INITIATED_RESET) should cause fw_device_init() to
   run immediately if it hasn't already.
- fw_node_event(INITIATED_RESET) should not cause fw_device_refresh()
   if fw_device_init() has not yet run, but should if fw_device_init()
   has already successfully read the rom header.
etc.

I'm not sure this is the right approach because it may require
significantly more interim states defined to work properly.

Regards,
Peter Hurley






