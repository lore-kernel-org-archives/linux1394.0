Message-ID: <487E58CE.10903@joow.be>
Date: Wed, 16 Jul 2008 22:23:42 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Packet-per-buffer support
References: <1216186903.5831.18.camel@pisces.mit.edu>	<1216232293.26078.3.camel@dmoore.corp.google.com>	<20080716182728.10467.qmail@stuge.se>
	<487E4194.10600@s5r6.in-berlin.de>
In-Reply-To: <487E4194.10600@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Peter Stuge wrote:
>> On Wed, Jul 16, 2008 at 11:18:13AM -0700, David Moore wrote:
>>>> ioctl()
>>> Oops, this is a read() not an ioctl(), but my reasoning still
>>> applies.
>> Mine too.
> 
> I'm only guessing, but I too think that process context is preferable. 
> Then the involved CPU load is subject to the normal scheduling which the 
> user can influence, more or less.

Now that the word scheduling appears... I also have a comment on that.

First of all: process context is best IMHO, since that allows it to be 
done at high scheduling priority when an application needs it.

Secondly: I don't know how many of you are aware of the realtime patches 
maintained by Ingo Molnar. They try to make the kernel as preemptable as 
possible and try to make all kernel paths as short as possible. It is 
generally used in the pro-audio distributions to give top-notch latency 
and reliability (far better than windows and even OSX). Auite some of 
the (upcoming) 1394 users are audio users, since firewire is the 
dominant bus at the moment for new (semi-) pro audio interfaces.

The patchset includes a feature called "threaded interrupts", in which 
all interrupt handlers are running in their own thread, and are hence 
also subject to scheduling. This allows to e.g. give the firewire 
interrupt higher priority than the video card interrupt, resulting in 
way better worst-case scheduling for the firewire interrupt.

Even more, it allows to give user-space processes a higher scheduling 
priority than hardware interrupts. This can give rise to a very 
performant audio setup.

However, when talking to the RT patch maintainers, I uncovered one 
problem with the 1394 drivers that make the RT patches very ineffective 
for them. The issue is that most of the work is deferred to a tasklet. 
This is good practice for normal kernel drivers, but is actually 
counterproductive for the RT-patched kernels. This due to the fact that 
there is only one thread that runs all tasklets. So if e.g. a network 
card or filesystem driver also defers processing to a tasklet, the 1394 
processing directly competes with this other processing.

For general usage this is not a problem, but when trying to achieve 
low-latency ISO operation this is a problem. Which of course is exactly 
what we want (have) to do.

The RT people's solution proposal is to include a patch for the 1394 
drivers into the RT patchset that moves RT-sensitive work back into the 
main interrupt handler. It might look counterintuitive, but with 
threaded handlers there is not really a need for tasklets. Although they 
can still be very handy since all non-RT work can be offloaded to 
tasklets, while all (possibly) RT work can be done in the thread handler 
itself.

I haven't yet investigated how difficult it would be to implement this 
in both the old and the new driver stack, but I'd thought I'd let all of 
you know about this such that it can be kept in mind.

Greets,

Pieter



