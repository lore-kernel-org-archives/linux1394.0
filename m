Message-ID: <3DBD36DB.4050504@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:10:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> Question- should the cycle number simply count mod 8000, or should it
> also include some of the 'seconds' bits from the CYCLE_COUNT register?

What does the hardware provide. I think, if we get the complete cycle 
time (i.e. cycle offset, cycle count and second count) of a packet we 
receive, we should report it (maybe it is useful for some applications).
And if hardware allows starting transmission at a certain second count 
and cycle count, we should also provide that feature in libraw1394.

> Here is the issue - to avoid massive numbers of system calls and
> context switching, packets are processed in large batches (by default
> 1000 packets at a time). So internall raw1394_loop_iterate() does
> this:
> 
> for(int i = 0 ; i < 1000; i++)
> 	call_iso_packet_handler();
> tell_kernel_packets_are_handled();
> 
> Now assume that on one call to the iso packet handler, the user calls
> raw1394_iso_stop(). Instead of looping through the rest of the
> packets, we need to break out of the loop, and skip the 'tell_kernel'
> step. This would be rather messy to implement in libraw, though it
> could be done.

OK. Therefore we should discuss, if raw1394_iso_stop immediatly stops 
handling isochonous packets. It would be possible to just stop the 
reception of new packets, but continue handling already queued ones.
That is the current behaviour of libraw. If you stop isochronous 
reception, there are usually already queued iso packets in the kernel 
buffer and they will be handled by subsequent calls to 
raw1394_loop_iterate. If we keep that behaviour, we will not have the 
problem you mention.

> I have not worked with the asynchronous side of libraw very much. What
> is the policy on calling libraw from a signal handler?

Signal handlers are executed asynchronously. Since libraw1394 allows one 
handle only to be used by one thread simultanously, the signal handler 
may generate a new raw1394 handle and use it, but it should not use a 
raw1394 handle, that is used by another program thread.

>>That is no good idea. If I get POLLOUT, that indicates, that I
>>should be able to write to the device file without blocking, and
>>POLLIN indicates that I can read without blocking. If you change
>>that behaviour, that will be very misleading.
> 
> 
> Well, there must be *some* way to distinguish between pending read()
> events and pending isochronous activity. If raw1394_loop_iterate()
> cannot tell the difference, then it may block unexpectedly. (remember,
> applications are not allowed to read or write on the fd themselves).

I do not understand. raw1394_loop_iterate just reads one message 
(request) from the device file (that might be a response to an 
asynchronous transaction, isochronous packets, etc.) and handles it. So 
if we know, that read does not block, we also know that 
raw1394_loop_iterate will not block.

> The only alternative I can think of is returning POLLIN plus some
> other signal, like POLLIN | POLLPRI. Then raw1394_loop_iterate() can
> tell the difference when it polls the fd.

No good idea. All that POLL* constants have a defined meaning. We should 
not misuse them.

> Or, raw1394_loop_iterate() could *always* check for isochronous
> activity when transmitting or receiving; this would result in some
> extra syscalls, but it wouldn't affect poll().

How do we get isochronous data? I thought, we get it via queued requests 
we read from raw1394, don't we? (I should start looking at your code... ;-))

Manfred




