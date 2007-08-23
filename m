Date: Thu, 23 Aug 2007 13:40:30 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708232040.l7NKeUJV013985@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

>[Matthias H�nel wrote:]
>>>that sounds to me like our very old SMP lockup problem for asynchronous
>>>transfer. Some time ago I found a good solution for my need as described here:
>>>http://marc.info/?l=linux1394-devel&m=112323572730905&w=3
>>>and here:
>>>http://marc.info/?l=linux1394-devel&m=111686572002047&w=3

>The buffer size related patch was about asynchronous reception into ARM
>buffers.  Isn't Andrew's trouble with isochronous reception?

I don't even know. Its test-mpeg2.

>The locking related patch was, at least according to its description,
>about any asynchronous I/O.  It's hard to tell from the diff whether it
>touched more.  I don't want to belittle Matthias' work, but the patch
>tried to fix lockups by removing locks around critical sections which
>need lock protection.

Yeah, I knew it was a hack but I've been changing hardware and writing
test programs for a week now and was getting desperate for a work
around. I thought I had a chance since I only had one process using
firewire.

>> Compiling now...
>> What do you think my chances are?

>The way to fix deadlocks is to find them and get the algorithms right,
>not replace lockups by data corruption.

Yes. Didn't work anyway. Locked up after 92MB...

Do you think its worth my work to get the other part of the patch
into a new kernel or is video from a set top box asynchronous reception?

>When I did the 2.6.19 bugfix, I believe I also looked through the lock
>usage in the whole raw1394.c.  The outcome of this was
>http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=f9edc4f5c1dd9fab5ceedd69e77d20e508e41e8d
>However I did not do a full auditing regarding deadlocks with ieee1394's
>and ohci1394's locks.  Andy Wingo mentions in his 2.6.14 bugfix
>description that he found and fixed such kind of deadlock between
>raw1394 and ohci1394.  That's the kind of traps that we have to go after.

I do have all the mutex debug stuff turned on as well as the nmi soft
lockup detection turned on. Wouldn't that catch deadlocks?

>I don't believe it's something as easy as sleeping in atomic context.

Plus I have enough debug options turned on to get a warning for those.

Do you have any suggestions where my time would be best spent?

Thanks for your response
Andrew




