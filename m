Message-ID: <3DBE56CB.7030407@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus> <3DBD36DB.4050504@ict.tuwien.ac.at> <20021028094050.A20979@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 01:38:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> The re-entrancy issue remains however. The packet handler is called
> multiple times from raw1394_loop_iterate() (and currently it is also
> called from within raw1394_iso_start(), although I think it would be a
> good idea to change that). What should happen if the packet handler
> calls some other function in libraw1394? This could get messy -
> e.g. if it calls raw1394_destroy_handle(), raw1394_loop_iterate() must
> notice that and stop trying to queue packets!

Must it? It also could continue to queue the packets; it is just a 
matter of definition, what will happen in that case...
It will not be able to get new packets from the kernel (because the file 
descriptor is destroyed). But it could continue to handle the queued 
packets.
Another (probably cleanser solution) would be, that one call to 
raw1394_loop_iterate just processes one isochronous packet. So you would 
have to remember the current position in the iso receive buffer 
somewhere in the handle data structure. Then raw1394_destroy_handle 
would empty that buffer and the next call of raw1394_loop_iterate would 
not cause a packet handler to be called.
So that would reestablish the old policy that one call to 
raw1394_loop_iterate causes the call of (at most) one handler.
On the other hand that approach has the major drawback, that we could no 
more use poll to check, if raw1394_loop_iterate would block. Therefore 
we could add a new function that returns, whether raw1394_loop_iterate 
would block (i.e. there is iso data pending or poll reports pending data).

> I think perhaps it would be best to allow libraw1394 function calls,
> and set up some mechanism (e.g. a "I'm in the packet handler" flag) to
> prevent unwanted behavior.

The old policy was, that calls from within a handler were allowed and 
the application programmer has to care, if that could cause problems in 
his application. The root of this policy is probably, that it is allowed 
to call raw1394_loop_iterate within one thread; and since the handler is 
executed in the same thread, it might call raw1394_loop_iterate. But of 
course we could change that policy.

> rawiso does not use the queued read() interface. Isochronous
> transmission status needs to be updated with as little latency as
> possible, so it uses a special ioctl() that returns the very latest
> status of the ringbuffer.

You still could use the queued read() interface. Just queue a request 
similar to the old RAW1394_REQ_ISO_RECEIVE or RAW1394_REQ_BUS_RESET, 
that notifies you about changes in the iso transmission status. I would 
not expect latency problems. If you call raw1394_loop_iterate on a 
regular basis (in a loop, as it is supposed to be used), the queue will 
usually be empty (and if there are requests in the queue, they might 
need small latency as well...).
I think, it would be clean design, if we use that read mechanism for all 
notifications from kernel to userspace. And for the other direction 
(userspace to kernel) we should use either write or ioctl.

> The problem is that raw1394_loop_iterate() must choose to perform
> either one read() or one isochronous ioctl(). If isochronous activity
> is pending but no queued event is pending, the read() will block!
> poll() must provide some way to distinguish between a pending read()
> event and isochronous (ioctl) activity.

As I proposed above, you could also report the isochronous activity 
using the read() syscall. And then poll would work as before.

> I suppose I could add *another* ioctl() that tells you whether a read
> event() or isochronous activity are pending

Anyway it would not be correct, that poll reports, that there is data to 
read and then a read would block (because only an ioctl works).

Manfred




