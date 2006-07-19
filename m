From: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Message-Id: <200607190346.FAA22618@faui40p.informatik.uni-erlangen.de>
Subject: Re: sbp2util_node_write_no_wait failed & ext3 with prop. fix
In-Reply-To: <44BD32A1.1050907@s5r6.in-berlin.de> from Stefan Richter at "Jul
	18, 2006  9:12:33 pm"
Date: Wed, 19 Jul 2006 05:46:58 +0200 (MEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, eckert@i4.informatik.uni-erlangen.de

> >   - Problem only happens with ext3 filesystem - not with ext2 filesystem.
> >     With ext2 filesystem, writing files to raid works fine.
> 
> Interesting.
[...]
> >   - Candidate reason (guessing here): The ext3 filesystem must be doing
> >     something (related to the journal ?) which will call 
> >     sbp2util_node_write_no_wait() many times with irqs disabled.
> 
> Enqueuing of SCSI commands is happening in the block layer's software
> interrupt context. Since sbp2 runs SBP-2 transactions which announce new
> commands to the target in this context, it can only emit the
> transactions' request subaction but cannot wait for the response
> subaction. Hence...
[...]
> ...one of sbp2's current problems is that its communication with the
> target breaks off once the tlabel pool is exhausted.

Sure. But this does not explain why there is no problem with ext2, and
there is a problem with ext3 at intervals that i would bet are related
to journaling.

Any ideas what i could do to figure out what this difference is ? As you
said, the block layer in between the file system and ieee1394 makes it
hard to track stuff.

> My plan was and still is to move all handling of SBP-2 transactions into
> process context, so that sbp2 is able to sleep if necessary.

While i do applaude that noble plan, let me try to call on your arguments
below in the meantime ;-)

[...]
> The actual reason is that there may be an arbitrary delay between start
> and end of an IEEE 1394 transaction, and...
[...]
> >     those packets. Instead, for those packets, queue_packet_complete()
> >     could call the completion routine directly.
> 
> ...a transaction label must not be freed before the IEEE 1394
> transaction was completed. "Completed" usually means "when a response
> packet was received from the remote node", which may happen 1/10 second
> after the request was sent, as per IEEE 1394 default timing constants.
> However there are some more ways a transaction can be completed.
> 
> To retain the tlabel all this time is a requirement from the IEEE 1394
> spec itself. The tlabel is one of the elements to uniquely identify
> request--response pairs.

Ok. Let me try to understand this: What you are saying is that by the
time queue_packet_complete() is called for a packet it is NOT appropriate
to release the tlabel of this packet, but instead only at the time
when hpsbpkt_thread() is being run. I am not buying this yet:

  Eg: The only reason that i could see to logically make sense for that
  statement is if a "transaction" would actually constitute of multiple
  packets with tlabels allocated, and you would not want to reuse any single
  tlabel from that transaction unless you've gone through with all of them.

  But: If this was true, then you are saying that today the only way
  to ensure this is to have a single kernel-thread or interrupt context
  run these operations to completion. Aka: ensure that no other
  kernel thread gets scheduled in between queue_packet_complete() being
  called for the multiple tlabels of a "transaction".

  This i think would even exclude running the ieee1394 stuff from a kernel
  thread, but would require all interrupt blocked context for all of them,
  because otherwise you may get interrupted when the kernel runs in
  preempt mode.

  I don't know the linux kernel well enough, but this semantic would also
  require the kernel to be completely single-threaded during this time.
  Is that the case ? That would be pretty gross. If it's not, then i think
  that what i coded as a patch is what would also naturally happen in
  a multi-processor system: Aka: 

     -> How about a multi-processor system, where one CPU (A) is free to
	run hpsbpkt_thread(), and another CPU (B) is executing
	queue_packet_complete() ? This would also cause the immediate
	release of the tlabel, because (A) would immediately do that
	when (B) signals it in queue_packet_complete().

	In result you would have the same time at which a tlabel is
	returned as you will get with my patch.

  So, where i am wrong here ? Also: can you define whether a "transaction"
  involved a single tlabel or multiple tlabel ?

> Of course you cannot know that without having read IEEE 1394 (or Don
> Anderson's FireWire book).

Hey, i am just a user trying to get a bloody file server to work. First
i lost a lot of time with MacosX which has lovely working firewire drivers
(;-), but suxx in the filesystem for a file server (HFS+, don't even get
me started), and now i try linux, and everything is honkey dorey except for
the guts of what i need *mumble* ;-))

>  - It changes the ieee1394 core's API which we'd like to avoid within
>    the lifetime of a Linux 2.x series unless necessary.

Well, it would be easy to contain the API changes to just sbp2 by
changing it such that hpsb_set_packet_complete_task() has the same
parameters, and we simply add a hpsb_set_packet_complete_task_nowait()
to be used just by sbp2...

>  - More importantly, it will introduce behaviour that does not conform
>    to IEEE 1394, because...

See above. I am not persuaded of that yet. 


> >     - Provided debugging output to suggest to the user to set this
> >       parameter when the initial error ("sbp2util_node_write_no_wait failed")
> >       is encountered.
> >  - Results: Works as expected, no more errors, no more timeout with ext3.
> 
> ...transaction labels may and probably will be reused too early.
> Multiple ongoing transactions could get the same transaction label.

How can it make sense to call queue_packet_complete() before a transaction
is finnished ? Can you define exactly the condition upon which a transaction
is determined to be complete ?

> This
> will cause unpredictable results. The fact that it works for you is
> AFAICS mere luck, facilitated by the fact that the response subactions
> of SBP-2's "ring doorbell" and "write orb_pointer" transactions don't
> carry any information besides that the transactions were completed.

So, what are those subactions ? Do they utilize the same or a different
transaction label than the first packet ? "Read the Bible" ? ;-)) If they
use the same tlabel, why again would queue_packet_complete() have been
called in before these sub-actions complete ? Wouldn't it make more
sense to have some form of transaction_complete() call at a point which
likely is what you describe to be after "write orb_pointer" And recolled
the tlabel there ?

In any case i wouldn't want to continue using something that isn't safe for my
data, so if you think it's incorrect, i would like to understand better
if it still might be safe.

> See above. IMO the only possible solution is to rewrite sbp2's command
> queueing to use a protocol handler thread (via a generic thread or the
> workqueue API), so that sbp2 can sleep whenever IEEE 1394 transactions
> are involved.

Well. Once you have persuaded me that i am wrong and you are right, i
guess i would first go back and try to figure out why this isn't a problem
with ext2 but with ext3, and whether ext3 is somehow broken then.

> The IEEE 1394 transactions issue aside, requirements on patches are
> described in linux/Documentation/SubmittingPatches. The patch format
> described there ("diff -up" or "diff -uprN") is also very welcome if a
> diff is posted only for discussion since it is easier to read.

Thanks. Will Do.

> Yes, the point were the bug lies is sbp2 (not your hardware/software
> setup nor ext3 nor the SCSI layer and its choice of timeout nor the
> ieee1394 core layer). But not to reclaim transaction labels (too early)
> is correct. The solution should address the point where sbp2 _allocates_
> transaction labels. Sbp2 should be able to sleep there. (This can
> probably be further optimized to ring the doorbell or write the
> orb_pointer register only once if sbp2 got multiple SCSI commands in
> very fast succession.)

Sure. So today some of this stuff is in interrupt disabled kernel
mode and you want to put it into a kernel thread ? Is that the gist of it ?

> BTW I intend to spend spare time during the next two months to implement
> the solution that I described. (Initially I hoped I could do that during
> last December/ January.)

Good luck.




