Message-ID: <46CDE96D.8030505@s5r6.in-berlin.de>
Date: Thu, 23 Aug 2007 22:09:17 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <200708231823.l7NINH5O022468@cichlid.com>
In-Reply-To: <200708231823.l7NINH5O022468@cichlid.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net, mhaenel@baumergroup.com

Andrew Burgess wrote:
[Matthias Hänel wrote:]
>>that sounds to me like our very old SMP lockup problem for asynchronous
>>transfer. Some time ago I found a good solution for my need as described here:
>>http://marc.info/?l=linux1394-devel&m=112323572730905&w=3
>>and here:
>>http://marc.info/?l=linux1394-devel&m=111686572002047&w=3
> 
>>Unfortunately, both patch weren't accpted to the kernel tree sources.
>>Basically the one disabled some spinlocks inside raw1394 and the other
>>one just restricts the async receive queue. I assume the second one will
>>solve your problem.
> 
>>Maybe you just try it and give us a response if it worked for you.

The buffer size related patch was about asynchronous reception into ARM
buffers.  Isn't Andrew's trouble with isochronous reception?

The locking related patch was, at least according to its description,
about any asynchronous I/O.  It's hard to tell from the diff whether it
touched more.  I don't want to belittle Matthias' work, but the patch
tried to fix lockups by removing locks around critical sections which
need lock protection.

As a side note, the problem that Matthias' patches went over the list
without actual echo and didn't go upstream, maybe in revised form or
replaced by a different approach, is caused by nobody having been there
who was able to review this.  Alas the situation now is not much better
than two years ago.  Although I did at least learn a bit more about
constructs like
	if(atomic_read(&arm_buffer_size)>0)
		atomic_sub(arm_req->buffer_length, &arm_buffer_size);

> Thank you!
> 
> The patch doesn't apply to my new kernel but I thought I would 
> just try this (rather than think about it ;-)
> 
> #undef spin_lock_irqsave
> #undef spin_unlock_irqrestore
> #define spin_lock_irqsave(x,y) do {} while(0)
> #define spin_unlock_irqrestore(x,y) do {} while(0)
> 
> Compiling now...
> What do you think my chances are?

The way to fix deadlocks is to find them and get the algorithms right,
not replace lockups by data corruption.

A quick look at gitweb shows that we had the following locking related
changes in raw1394.c since the start of git's history in April 2005:

[09/2006, in 2.6.19, bugfix]
ieee1394: raw1394: arm functions slept in atomic context
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=3253b669eed7194ae490acb4aadab7262bbfeb8d

[07/2006, in 2.6.19, API conversion]
ieee1394: raw1394: remove redundant counting semaphore
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=45289bf6ac70b106f5000d10b040e4485dd3e9d5

[10/2005, in 2.6.14, bugfix]
raw1394: fix locking in the presence of SMP and interrupts
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=4a9949d7ac9e2bc51939f27b184be6e1bd99004e

When I did the 2.6.19 bugfix, I believe I also looked through the lock
usage in the whole raw1394.c.  The outcome of this was
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=f9edc4f5c1dd9fab5ceedd69e77d20e508e41e8d
However I did not do a full auditing regarding deadlocks with ieee1394's
and ohci1394's locks.  Andy Wingo mentions in his 2.6.14 bugfix
description that he found and fixed such kind of deadlock between
raw1394 and ohci1394.  That's the kind of traps that we have to go after.

I don't believe it's something as easy as sleeping in atomic context.
Such bugs should be known and fixed by now.
-- 
Stefan Richter
-=====-=-=== =--- =-===
http://arcgraph.de/sr/



