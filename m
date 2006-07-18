Message-ID: <44BD32A1.1050907@s5r6.in-berlin.de>
Date: Tue, 18 Jul 2006 21:12:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2util_node_write_no_wait failed & ext3 with prop. fix
References: <200607171830.UAA19507@faui40p.informatik.uni-erlangen.de>
In-Reply-To: <200607171830.UAA19507@faui40p.informatik.uni-erlangen.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Cc: linux1394-devel@lists.sourceforge.net

Toerless Eckert wrote:
[...]
>   - Problem only happens with ext3 filesystem - not with ext2 filesystem.
>     With ext2 filesystem, writing files to raid works fine.

Interesting.

>   - If sbp2 option serialize_io is set to 0, then the behavior stays the
>     same, but above error is shown multiple times.

This is expected. Without serialization, the queue between the SCSI
layer and sbp2 is 8 commands deep instead of 1 command.

[...]
>   - Checking the behavior of the 'count' semaphore for the transaction
>     labels, it does fluctuate between 63 and going down to maybe 60
>     when using ext2 filesystem, but when using ext3 filesystem, it
>     stays in the same range for a while (< 10 sec), and then quickly
>     goes down to 0 through a range of sbp2util_node_write_no_wait() calls
>     that are all in the condition irqs_disabled() == 1.

BTW, Andrew Morton's -mm patchset or
http://me.in-berlin.de/~s5r6/linux1394/updates/ v121 does not have that
semaphore anymore but an equivalent waiter mechanism. (That change is
not yet in Ben's IEEE 1394 development tree.) Still, callers from atomic
context won't sleep but will immediately fail when no transaction label
is available. Below I will describe the reason why callers must sleep
(instead of e.g. busy-wait) to guaranteedly get a transaction label.

>   - Candidate reason (guessing here): The ext3 filesystem must be doing
>     something (related to the journal ?) which will call 
>     sbp2util_node_write_no_wait() many times with irqs disabled.

Enqueuing of SCSI commands is happening in the block layer's software
interrupt context. Since sbp2 runs SBP-2 transactions which announce new
commands to the target in this context, it can only emit the
transactions' request subaction but cannot wait for the response
subaction. Hence...

>     Because of irqs disabled, hpsb_get_tlabel() will not wait for a label
>     (down()), but instead run out of them.

...one of sbp2's current problems is that its communication with the
target breaks off once the tlabel pool is exhausted.

My plan was and still is to move all handling of SBP-2 transactions into
process context, so that sbp2 is able to sleep if necessary.

>   - More debugging reveals that
>     drivers/ieee1394/ieee1394_core.c:queue_packet_complete() is still
>     called after every sbp2util_node_write_no_wait() (not sure what's
>     the call order), BUT hpsbpkt_thread() is never called in before the
>     actual error message. Looks as if the ext3 activity happens
>     somehow without any possible kernel thread switch in beteween these calls.

Yes, this is very well possible.

> Candidate analysis (guessing here, only looked at this stuff for two days):
>   - To avoid the problem of starvation ot transaction labels, 
>     these transaction labels need to be recycled. This happens in
>     the current code via queue_packet_complete(), which enqueues
>     the packet for the hpsbpkt_thread(), and that kernel thread will
>     then run the packet completion routine (part of the packet header),
>     which will the return the transaction label used by the packet.
>   
>   - The reason why queue_packet_complete() does not seem to call the
>     packet completion routine itself but instead let hpsbpkt_thread()
>     do this is because in some instances queue_packet_complete() may
>     be called from a context where waiting or context switching is
>     not appropriate

The actual reason is that there may be an arbitrary delay between start
and end of an IEEE 1394 transaction, and...

>     and some completion routines like complete_packet()
>     will cause such a context switch - via the "complete()" routine,
>     probably to the initiating process.
>   
>   - For packets generated via sbp2util_node_write_no_wait() on the
>     other hand, the packet completion routine is sbp2_free_packet,
>     which simply frees the tlabel and packet structures, but does not
>     cause any context switch. Thus it does seem unnecessary to
>     require scheduling of hpsbpkt_thread() to reclaim the tlabels for
>     those packets. Instead, for those packets, queue_packet_complete()
>     could call the completion routine directly.

...a transaction label must not be freed before the IEEE 1394
transaction was completed. "Completed" usually means "when a response
packet was received from the remote node", which may happen 1/10 second
after the request was sent, as per IEEE 1394 default timing constants.
However there are some more ways a transaction can be completed.

To retain the tlabel all this time is a requirement from the IEEE 1394
spec itself. The tlabel is one of the elements to uniquely identify
request--response pairs.

Of course you cannot know that without having read IEEE 1394 (or Don
Anderson's FireWire book). Nevertheless I am very grateful for your
thorough analysis and proposals. Problems which involved
"sbp2util_node_write_no_wait failed" have been discussed only
occasionally in the past, and the issue has never been tracked down as
far as you did.

> Proposed solution:
>  -  Appended diff:
>     - Add a new argument "waiter" (boolean) to 
>       hpsb_set_packet_complete_task(...,waiter). Set to 1, the caller
>       indicates that the completion routine needs to be called
>       via hpsbpkt_thread() (default). Set to 0, the caller indicates
>       that the completion routine can be executed directly by
>       queue_packet_complete(), aka: that calling the completion routine
>       is interrupt safe.
>     - Modified all calls to hpsb_set_packet_complete_task() to use
>       waiter = 1, except sbp2util_node_write_no_wait(). That routine
>       will use 0, if the new module parameter "reclaim_tlabels" is set
>       to 1 (default to 0). Aka: changes introduce NO differences in
>       the code EXCEPT for packets generated by 
>       sbp2/sbp2util_node_write_no_wait() IF the user loads it with this
>       new parameter set. Like: this patch should be very safe to add.

Yes it is, but:
 - It changes the ieee1394 core's API which we'd like to avoid within
   the lifetime of a Linux 2.x series unless necessary.
 - More importantly, it will introduce behaviour that does not conform
   to IEEE 1394, because...

>     - Provided debugging output to suggest to the user to set this
>       parameter when the initial error ("sbp2util_node_write_no_wait failed")
>       is encountered.
>  - Results: Works as expected, no more errors, no more timeout with ext3.

...transaction labels may and probably will be reused too early.
Multiple ongoing transactions could get the same transaction label. This
will cause unpredictable results. The fact that it works for you is
AFAICS mere luck, facilitated by the fact that the response subactions
of SBP-2's "ring doorbell" and "write orb_pointer" transactions don't
carry any information besides that the transactions were completed.

> Summary:
>  - Please tell me what else i should do to get some form of fix (the one
>    o proposed or a different one) for this problen into the linux kernel,
>    and/or suggestions of what else i should/could test as workarounds.

See above. IMO the only possible solution is to rewrite sbp2's command
queueing to use a protocol handler thread (via a generic thread or the
workqueue API), so that sbp2 can sleep whenever IEEE 1394 transactions
are involved.

The IEEE 1394 transactions issue aside, requirements on patches are
described in linux/Documentation/SubmittingPatches. The patch format
described there ("diff -up" or "diff -uprN") is also very welcome if a
diff is posted only for discussion since it is easier to read.

>  - I have not tried to extend the analysis into ext3, mainly because
>    that seemed complex, and even though it looks bogus to me that
>    ext causes this continuous calls to sbp2util_node_write_no_wait()
>    without context switches happening, it looks even more bogus to
>    not imediately recplain simple data structures like tlabels - especially
>    if the behavior after failures is 20 seconds timeout.
[...]

Yes, the point were the bug lies is sbp2 (not your hardware/software
setup nor ext3 nor the SCSI layer and its choice of timeout nor the
ieee1394 core layer). But not to reclaim transaction labels (too early)
is correct. The solution should address the point where sbp2 _allocates_
transaction labels. Sbp2 should be able to sleep there. (This can
probably be further optimized to ring the doorbell or write the
orb_pointer register only once if sbp2 got multiple SCSI commands in
very fast succession.)

BTW I intend to spend spare time during the next two months to implement
the solution that I described. (Initially I hoped I could do that during
last December/ January.) This should not hold you back from using your
current patch or from trying to fix sbp2's allocation of tlabels, if you
are interested.
-- 
Stefan Richter
-=====-=-==- -=== -====
http://arcgraph.de/sr/



