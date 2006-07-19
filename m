Message-ID: <44BE1F22.9010502@s5r6.in-berlin.de>
Date: Wed, 19 Jul 2006 14:01:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2util_node_write_no_wait failed & ext3 with prop. fix
References: <200607190346.FAA22618@faui40p.informatik.uni-erlangen.de>
In-Reply-To: <200607190346.FAA22618@faui40p.informatik.uni-erlangen.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Cc: linux1394-devel@lists.sourceforge.net

Toerless Eckert wrote:
> [...]
>> ...one of sbp2's current problems is that its communication with the
>> target breaks off once the tlabel pool is exhausted.
> 
> Sure. But this does not explain why there is no problem with ext2, and
> there is a problem with ext3 at intervals that i would bet are related
> to journaling.
> 
> Any ideas what i could do to figure out what this difference is ? As you
> said, the block layer in between the file system and ieee1394 makes it
> hard to track stuff.

I can't help with that; I never looked into the filesystem or block
layer yet.

That it works for you with ext2 but not with ext3 is influenced by these
layers but is to be fixed in sbp2, not below or above.

[...]
>> To retain the tlabel all this time is a requirement from the IEEE 1394
>> spec itself. The tlabel is one of the elements to uniquely identify
>> request--response pairs.
> 
> Ok. Let me try to understand this: What you are saying is that by the
> time queue_packet_complete() is called for a packet it is NOT appropriate
> to release the tlabel of this packet, but instead only at the time
> when hpsbpkt_thread() is being run. I am not buying this yet:

I'd like to look at this from a more abstract level. The implementation
is the source of information for you; but I am looking at the spec and
then check as to what extent our implementation fulfills the requirements.

>   Eg: The only reason that i could see to logically make sense for that
>   statement is if a "transaction" would actually constitute of multiple
>   packets with tlabels allocated, and you would not want to reuse any single
>   tlabel from that transaction unless you've gone through with all of them.

That's the point. An IEEE 1394 transaction generally consists of
"request subaction" and "response subaction". There are different types
of transactions; one that _may_ be used when sbp2 rings the doorbell or
sets the target's ORB pointer is the "split transaction". (Whether this
transaction or a so-called unified transaction is used depends on the
target implementation.)

A split transaction consists of:
 - request subaction =
   request packet from A to B + ack packet from B to A
   (ack immediately after request)
 - arbitrarily long pause, duration up to the value of the
   SPLIT_TIMEOUT bus parameter
 - response subaction =
   response packet from B to A + ack packet from A to B
   (ack immediately after response)
This picture may look differently in failure cases.

Request packet and response packet contain a transaction label in their
header, which together with source node ID and target node ID and the
knowledge about eventual occurences of bus resets is used to associate
requests and responses.

>   But: If this was true, then you are saying that today the only way
>   to ensure this is to have a single kernel-thread or interrupt context
>   run these operations to completion. Aka: ensure that no other
>   kernel thread gets scheduled in between queue_packet_complete() being
>   called for the multiple tlabels of a "transaction".

No. IEEE 1394 transactions can be supported by singlethreaded
implementations as well as multithreaded implementations of the
transaction layer and application layer at 1394 nodes.

The choice that was made early during development of Linux' 1394 stack
was that there is a helper thread supplied by the ieee1394 core layer
which is responsible to initiate any actions after completion of
transactions.

>   This i think would even exclude running the ieee1394 stuff from a kernel
>   thread, but would require all interrupt blocked context for all of them,
>   because otherwise you may get interrupted when the kernel runs in
>   preempt mode.
> 
>   I don't know the linux kernel well enough, but this semantic would also
>   require the kernel to be completely single-threaded during this time.

No, this is not necessary...

>   Is that the case ? That would be pretty gross.

...and it isn't implemented that way.

>   If it's not, then i think
>   that what i coded as a patch is what would also naturally happen in
>   a multi-processor system: Aka: 
> 
>      -> How about a multi-processor system, where one CPU (A) is free to
> 	run hpsbpkt_thread(), and another CPU (B) is executing
> 	queue_packet_complete() ? This would also cause the immediate
> 	release of the tlabel, because (A) would immediately do that
> 	when (B) signals it in queue_packet_complete().
> 
> 	In result you would have the same time at which a tlabel is
> 	returned as you will get with my patch.

The kernel has to
 - take care to retain tlabels as long as necessary,
and
 - handle its tlabel tracker in an atomic fashion because tlabel
   allocation runs concurrently with tlabel deallocation.

Applications (including the sbp2 driver) should be able to
 - wait (i.e. sleep) as long as necessary to allocate a tlabel
or
 - recover properly from situations when no tlabel is available while
   the application cannot sleep.

The sbp2 driver does not fulfill one or the other requirement.

>   So, where i am wrong here ? Also: can you define whether a "transaction"
>   involved a single tlabel or multiple tlabel ?

Each transaction, of which I described just one possible type above,
involves a single tlabel.

>> Of course you cannot know that without having read IEEE 1394 (or Don
>> Anderson's FireWire book).
> 
> Hey, i am just a user trying to get a bloody file server to work.

And you are already posting driver patches. This speaks for you but
ultimately not for our drivers.

[...]
>>  - It changes the ieee1394 core's API which we'd like to avoid within
>>    the lifetime of a Linux 2.x series unless necessary.
> 
> Well, it would be easy to contain the API changes to just sbp2 by
> changing it such that hpsb_set_packet_complete_task() has the same
> parameters, and we simply add a hpsb_set_packet_complete_task_nowait()
> to be used just by sbp2...

The apparent need for a special case for sbp2 is IMO just a symptom of a
design flaw in sbp2, as I mentioned.

>>  - More importantly, it will introduce behaviour that does not conform
>>    to IEEE 1394, because...
> 
> See above. I am not persuaded of that yet. 

As I said, the requirement as to when a tlabel may be freed is quite
simple. There are many ways to implement a compliant behaviour. Whether
the ieee1394 core's implementation is OK or not is something which I
cannot assess because I am not too familiar with all the details of the
implementation. But I know that the core's implementation generally does
work and that sbp2 can be modified to properly work together with it.
(And IMO this is the way to resolve the issue.)

[...]
> How can it make sense to call queue_packet_complete() before a transaction
> is finnished ? Can you define exactly the condition upon which a transaction
> is determined to be complete ?

As mentioned, there are several different types of how a transaction is
complete because there are different kinds of transactions to begin with
and because there are a few failure cases.

The driver stack does know when a successful "split transaction" is
complete when a response subaction with matching tlabel + node ID was
received (passed up from the low-level driver's interrupt handler)
before SPLIT_TIMEOUT ran up and before a bus reset occurred.

>> This
>> will cause unpredictable results. The fact that it works for you is
>> AFAICS mere luck, facilitated by the fact that the response subactions
>> of SBP-2's "ring doorbell" and "write orb_pointer" transactions don't
>> carry any information besides that the transactions were completed.
> 
> So, what are those subactions ? Do they utilize the same or a different
> transaction label than the first packet ? "Read the Bible" ? ;-))

I think the basics are now clear from my description above, so you don't
need to dig up the bible.

> If they
> use the same tlabel, why again would queue_packet_complete() have been
> called in before these sub-actions complete ? Wouldn't it make more
> sense to have some form of transaction_complete() call at a point which
> likely is what you describe to be after "write orb_pointer" And recolled
> the tlabel there ?

The point in time when a tlabel may be released for reuse is, in our
implementation, determined by the ieee1394 core, which is the correct
layer of abstraction.

After a request subaction went out successfully, a packet --- or rather
a representation of the transaction; the choice of names for datatypes
and functions might not reflect the whole picture --- is put into a
queue which feeds hpsbpkt_thread. queue_packet_complete() must be called
_after_ a transaction is complete.

The code is difficult to understand though because
 - there are different ways how transactions are finished, as mentioned,
and
 - the respective code in ieee1394's core handles all asynchronous types
   of communication, not only transactions. I think it should suffice
   here to just point out that there are indeed other asynchronous types
   besides transactions.

> In any case i wouldn't want to continue using something that isn't safe for my
> data, so if you think it's incorrect, i would like to understand better
> if it still might be safe.

It is impossible to predict how targets will react if there are
occasionally invalid tlabels sent out since this depends on the target's
implementation. The IEEE 1394 spec clearly forbids that situation but I
don't remember if it says something about how to handle this invalid
situation at the receiver's side. And if it did say something you still
can't know if the receiver implemented it that way.

That said, I suppose the possible effects on data integrity are similar
to or even lower than that of command abortions.

Generally I think that sbp2 has never been in a shape to be safely used
for what suits would call mission-critical systems. But as mentioned, I
have ambitions to improve on that.

[...]
> Once you have persuaded me that i am wrong and you are right, i
> guess i would first go back and try to figure out why this isn't a problem
> with ext2 but with ext3, and whether ext3 is somehow broken then.

Maybe it is somehow broken, maybe not. I don't know anything about the
filesystem layers and the block layer and I know only little about the
SCSI layer; but what I do know (or believe to be true) is that sbp2 does
not fulfill the basic requirements mentioned above. Once sbp2 was
changed to fulfill them, there shouldn't remain any differences between
ext2 and ext3 as far as the transport layer is concerned. Sbp2 has to
function independently of scheduling behaviour of upper layers.

[...]
> So today some of this stuff is in interrupt disabled kernel
> mode

More exactly, in "atomic context". This is broader than context with
interrupts disabled. sbp2scsi_queuecommand for example is entered within
soft IRQ context but in addition with local IRQs disabled --- or that's
what Linux' SCSI lowlevel API documentation says.

> and you want to put it into a kernel thread ? Is that the gist of it ?

Yes, i.e. I want to move some functionality out of these restricted
contexts.

This adds kernel-internal overhead but I can't see how it could be
safely implemented otherwise. And as mentioned, there may be
possibilities to reduce protocol overhead as a bonus.
-- 
Stefan Richter
-=====-=-==- -=== =--==
http://arcgraph.de/sr/



