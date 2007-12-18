Message-ID: <4767C2CE.1060301@s5r6.in-berlin.de>
Date: Tue, 18 Dec 2007 13:53:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v2 Dynamically allocate buffers for
	DMA descriptors
References: <1197868123.4549.16.camel@pisces.mit.edu>	<59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>	<1197933084.27127.49.camel@aries.csail.mit.edu>	<59ad55d30712171529h1b12e56fp1846b9940bea230a@mail.gmail.com>	<1197941428.26107.6.camel@pisces.mit.edu>	<59ad55d30712171827t1534643dn13faf678f4399378@mail.gmail.com>	<1197945668.26107.12.camel@pisces.mit.edu>
	<59ad55d30712172008j57ca21aat214dfbbf074c1425@mail.gmail.com>
In-Reply-To: <59ad55d30712172008j57ca21aat214dfbbf074c1425@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On Dec 17, 2007 9:41 PM, David Moore <dcm@mit.edu> wrote:
>> On Mon, 2007-12-17 at 21:27 -0500, Kristian Høgsberg wrote:
>> > > I guess that's fine if you can guarantee that at_context_queue_packet()
>> > > is not called from a _different_ tasklet, such as the
>> > > ar_context_tasklet, since two different tasklets might be running
>> > > concurrently on different CPUs.
>> > >
>> > > Is that a safe assumption?
>> >
>> > I don't think it happens in the stack today, but I wouldn't call it a
>> > safe assumption.

There are a few different OHCI interrupt event types per context, aren't
there?  We would have to take care that all handlers which need to touch
the buffer of a particular context are consolidated within one single
tasklet.

>> > However, it's also not a problem. One tasklet can
>> > disable another, there is no "deadly embrace" type of dead lock where
>> > both tasklets wait for the resource the other has locked.  Or is there
>> > a problem I'm not seeing?
>>
>> If both tasklets are already in progress at the same time on different
>> CPUs and then both tasklets call tasklet_disable() -- it won't stop
>> either tasklet from proceeding since they are already running.  Then,
>> the list operations might take place concurrently and corrupt each
>> other.
> 
> Well, tasklet_disable() waits for the tasklet to finish, but that
> doesn't solve the problem, that just means that the tasklets *can* end
> up blocking on each other.
> 
> OK, then I guess we should just require context_get_descriptors() to
> always be called under the ohci->lock spin lock, or as is common, make
> a __context_get_descriptors() that requires the lock to be held and
> make context_get_descriptors() take the lock and call
> __context_get_descriptors(). This gets a little tricky since
> context_tasklet() needs to hold the lock, but must release it before
> calling out of fw-ohci.c (eg packet->callback() in handle_at_packet).

IMO the per-context spinlock instance solution would be easier and safer
than this.  These locks are highly specialized and would enclose only
very small and simple critical sections, so the danger of deadlocks due
to interaction with other locks is close to zero.

> Alternatively, if we think about the bigger picture, I guess there is
> a pattern in how the different contexts interact.  Each of the AR, IT
> and IR contexts is the only one manipulating its queue from the
> tasklet, so there is never going to be a dead lock involving one of
> those.
...

I agree, the contexts don't interfere with each other.

But there is one other thing:
  - A tasklet (hopefully just one tasklet) accesses the per-context
    buffer,
  - processes access them too, via ioctls.

We need to have mutual exclusion of the processes as well, wherever
those could happen.  (Multiple threads playing with the same file
descriptor -- bad idea but not impossible.)  Or does the kernel already
take care of mutual exclusion of file_operations per file?
-- 
Stefan Richter
-=====-=-=== ==-- =--=-
http://arcgraph.de/sr/



