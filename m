Message-ID: <531EF092.6030501@hurleysoftware.com>
Date: Tue, 11 Mar 2014 07:16:34 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Fix unsafe 64-bit timestamp
References: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
	<20140311103901.2c071b15@stein>
In-Reply-To: <20140311103901.2c071b15@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 03/11/2014 05:39 AM, Stefan Richter wrote:
> On Mar 10 Peter Hurley wrote:
>> On 32-bit archs, the 64-bit timestamp, fw_card.reset_jiffies, cannot
>> be loaded or stored atomically without locks.
>>
>> Add fw_card_reset_jiffies() accessor which on 32-bit archs uses a
>> seqlock to prevent split reads. Add fw_card_timestamp_bus_reset()
>> to use the seqlock for updates on 32-bit archs. Add
>> fw_card_after_bus_reset() helper to simplify elapsed time comparisons
>> since last bus reset.
>>
>> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
>> ---
>>   drivers/firewire/core-card.c   | 34 ++++++++++++++++++++++++++++++----
>>   drivers/firewire/core-cdev.c   |  3 +--
>>   drivers/firewire/core-device.c |  5 ++---
>>   drivers/firewire/core.h        |  9 +++++++++
>>   include/linux/firewire.h       | 29 ++++++++++++++++++++++++++++-
>>   sound/firewire/iso-resources.c |  2 +-
>>   6 files changed, 71 insertions(+), 11 deletions(-)
>
> There are a few issues with this patch.  In no particular oder:
>    - It introduces alternative architecture-dependent implementations
>      of atomics into device driver code.

No different than if using a spinlock to protect split access.
Some mechanism for 32-bit arches which is not required by 64-bit arches
is necessary to use 64-bit timestamps.

>    - The implementation for 64 bit architectures is not future-proof, or
>      maybe already broken.  (See PPC64's implementation of atomic64_set; I
>      don't know whether they just wanted to share the implementation with
>      PPC32 or actually require this for PPC64.)

Yes it is. Otherwise RCU wouldn't work.

>    - Why add a seqlock for what a spinlock would do just as well, notably
>      an already existing one like card->lock?  (Downside of using the
>      latter one is that interactions with other locks needs to be kept in
>      mind, e.g. core-cdev.c's client->lock.  But more on that below.)

You note at least one reason yourself.

>    - There is atomic64_read/write also.  (But read below; atomic access to
>      card->reset_jiffies on its own is not going to cut it.)

Author's perogative.

>    - Symbols are exported without using them.
>      (BTW, as far as firewire-core's API to protocol drivers is concerned,
>      EXPORT_SYMBOL and EXPORT_SYMBOL_GPL are arguably synonymous.)

Initially, I didn't provide a helper for sound. After adding the
sound helper, leaving the raw accessor seemed like a good idea.

>    - #include <linux/jiffies.h> should be removed from files which no
>      longer use it.

Ok.

> But the biggest issue:  What is the patch meant to achieve?  Obviously it
> is not about fixing kernel panics or user memory corruption or such.  If
> it is about strictly ensuring the intended behavior as observed by peers on
> the wire, then the patch achieves little with a whole lot of LOC:
>
>    - core-card.c::bm_work is already safe because card->generation and
>      card->reset_jiffies are read in a single card->lock protected
>      section, while core-topology.c::fw_core_handle_bus_reset writes
>      card->generation and card->reset_jiffies in a single card->lock
>      protected section too.

You're not seriously suggesting that unlocked access should be special-cased
here simply because these two particular areas of code _currently_ happen
to be mutually exclusive?

>    - To make core-cdev.c::iso_resource_work strictly compliant,
>      card->reset_jiffies and device->generation need to be
>      accessed as dependent data.  That is, fw_core_handle_bus_reset must
>      write card->reset_jiffies before card->generation, and
>      iso_resource_work needs to device->generation before
>      card->reset_jiffies.

I disagree.

Everything that is not in bus_reset_work context has a stale view; the
time computations accurately reflect the stale view.

>      Alternatively, let iso_resource_work access device->generation and
>      card->reset_jiffies within a single card->lock protected section.
>
>      Either way ensures that iso_resource_work never emits transactions
>      within a generation which is newer than the one in which reset_jiffies
>      was set.
>
>    - Similar in core-card.c::br_work, but there are additional questions:
>      Does reset_bus need to be made generation safe?  If yes, how, and what
>      about rescheduling br_work?
>
>    - Not sure right now what it takes in core-device.c::fw_device_shutdown.
>      Basically, it is supposed to be timed against core-topology.c's
>      emission of node detections.
>
> Without these measures, the patch takes care only of a fraction of the
> actual window of races against new bus resets.
>
> (I believe I have not thought about this race before.  The whole thing was
> still race-free when Kristian introduced reset_jiffies to
> fw_core_handle_bus_reset and fw_card_bm_work in commit 931c4834c8d1.
> I haven't look through the subsequent history, but I guess I was the one
> who added race-prone accesses to reset_jiffies.)

Regards,
Peter Hurley




