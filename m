Message-ID: <46CEA681.20306@s5r6.in-berlin.de>
Date: Fri, 24 Aug 2007 11:36:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
References: <BBAE756DD108364190F99D76BF1B410139CF80@srv-com-1-bode.bode.local>
In-Reply-To: <BBAE756DD108364190F99D76BF1B410139CF80@srv-com-1-bode.bode.local>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumergroup.com>
Cc: linux1394-devel@lists.sourceforge.net

Hänel Matthias wrote:
...
> Sure, I it's been about isochronous reception. Unfortunately, I am not sure what
> test-mpeg2 does. I assume it's some kind of a DV layer. If it's DV and based on
> libdv1394 there are isochronous transfers and you have to forget about my 
> asynchronous patches they won't work.

At least the current test-mpeg2, which is part of the libiec61883 source
distribution, works over libiec61883/ libraw1394/ raw1394.

Apart from the isochronous data transfer, there is the asynchronous CMP
traffic (Connection Management Procedures).  There I don't know which
node is requester and which node responder, and if this traffic is
somehow interleaved with the iso traffic.  (I suppose not, unless maybe
in case of bus resets.  I don't know the spec.)

...
> Yes, the fix is only for asynchronous transfer and locking up SMP based machines. 
> I agree with you fixing lockups is only a good idea when fixing them in the right 
> place. That time in late 2005 I remeber some long days full of kernel debugging :) 
> I think I understand now, I did not made it very clear where the lockup comes from. 
> As I remember there are some parts that call each other under certain circumstances. 
> That causes the lockup for asynchronous transfer. I'll try to summarize and clarify 
> it in a better way :)

Yes, would be good if you could point out the trouble spots, despite the
two years delay in the discussion.

> The second patch (restricting the asynchronous receive queue) was almost reviewed 
> by Ben :) It's the same approach for packet dropping as it is in isochronous 
> transfer instead of making it customizable since I don't think 4 MB RAM for
> isochronous are enough for all types of application. Imagin a digital camera 
> that can make even higher traffic than 4MB per frame either in isochronous or
> in asynchronous transfer.

Certainly, there are applications which profit from large buffers.  Alas
I haven't familiarized myself with the drivers' buffer management yet
but eventually need to do so...

As a side note, I got a problem report off list about eth1394/ohci1394
where heavy traffic leads to buffer overflow of ohci1394's AR DMA.  This
is something I'd like to look into at the moment too --- am just short
of spare time at the moment.

...
> With doing atomic variables you don't have to care about corrupting data anymore.

You still have to care about data corruption.  atomic_t's accessors
merely provide atomicity for that particular access.  Hence

	if (atomic_read(&a) != 0)
		atomic_sub(&a);

most certainly doesn't do what you want because that's two accesses.
(It's one to two accesses, to be precise...)  But

	atomic_add_unless(&a, -1, 0);

might work better.  Doesn't fit your code though which tested for > 0,
but maybe you can live with != 0.

However, an atomic_t variable used for synchronization purposes
basically always interacts with other data structures, like the receive
buffer.  To make this interaction work as expected, you have to take
care of the order of memory accesses.  I.e. you have to prevent
reordering by compiler optimization and possibly by hardware
optimization.  And of course you have to take into account with what
hardware you interact:  CPU vs. CPU, or CPU vs. PCI device, or CPU vs.
CPU vs. PCI device.  In many cases, atomic_t in itself is therefore
insufficient as a synchronization primitive; it rather needs to be
combined with barriers (of which there is a bunch of different types),
MMIO flushes etc.

(Some of the atomic_t accessors already imply barriers.  In old kernels
more so than in very recent ones, therefore older buggy code may have
worked in the past by accident but may be full of heisenbugs with recent
kernels and some architectures --- popular architectures too though.)

In short, a lockless algorithm can be more difficult than an algorithm
which resolves concurrency issues with locks.  However, lockless
algorithms in IEEE 1394 drivers cannot be avoided.  In particular, there
is necessarily lockless interaction between CPU and OHCI-1394 PCI device.

> Each data receiption decrements the available maximum buffer. It works like a FIFO.
> When you are reading from the buffer from some libraw1394 based software. The maximum
> buffer is instantly increased. That means the driver can only hold as much data as 
> it is sepcified as maximum. That prevents the driver and subsequently the PC from
> swapping data. I found some problems with devices that provide 40MByte/s on a 1394a 
> system. I attached two of them to my PC each device had it's own OHCI controller
> and so there are two different busses. In this case it's pretty likely that the user 
> space software might not run that fast so it get every packet. There must be some
> kind of packet dropping, otherwise the asynchronous receive queue is getting bigger
> and bigger. That's why the first swap will cause the CPU to stall and the stall 
> prevents the userspace to run in most cases. That will increase the receive queue 
> once more ... and so on.

I really need to examine the raw1394 ARM code some time.  When I dealt
with it on past occasions, I found that code to be among the harder to
read parts of the driver.  No offense to the author(s) of that code, but
formally it wouldn't be acceptable for mainline Linux by todays
standards anymore.

And if raw1394 indeed continues to allocate memory if the userspace
application doesn't respond in time, then that's a design bug in raw1394.

In case of buffer overflows, the packets must not be merely dropped.
The requesting node has to be informed that the transaction failed.
(Sorry for going offtopic from Andrew's bug report.)
-- 
Stefan Richter
-=====-=-=== =--- ==---
http://arcgraph.de/sr/



