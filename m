From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021027154503.A19415@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DBBEBA1.6000108@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Sun, Oct 27, 2002 at 02:35:29PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 12:46:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

Hi Manfred, thanks for taking time to look at rawiso!

> As I wrote, the cycle count is the only feature, that could not
> easily be implemented (because the lowlevel drivers do [did] not
> report it).  You can read the local cycle count register, but since
> the packets are reported delayed to the higher layers, that will not
> help...

Right, in rawiso the cycle number is very carefully managed by
libraw. It is not simply the current value of the cycle count
register. It is the exact value the cycle count had or will have when
the current packet was received or will be transmitted.

Question- should the cycle number simply count mod 8000, or should it
also include some of the 'seconds' bits from the CYCLE_COUNT register?
(it may be helpful to include the 'seconds' bits for start-on-cycle
purposes, since OHCI at least requires some of the seconds bits for
setting when to start/stop DMA)

> I do not see the real reason, why it makes the trouble. The only
> problem I see, is that the handler will call itself, because
> raw1394_iso_stop will internally call raw1394_loop_iterate to get
> the result of stopping.

Here is the issue - to avoid massive numbers of system calls and
context switching, packets are processed in large batches (by default
1000 packets at a time). So internall raw1394_loop_iterate() does
this:

for(int i = 0 ; i < 1000; i++)
	call_iso_packet_handler();
tell_kernel_packets_are_handled();

Now assume that on one call to the iso packet handler, the user calls
raw1394_iso_stop(). Instead of looping through the rest of the
packets, we need to break out of the loop, and skip the 'tell_kernel'
step. This would be rather messy to implement in libraw, though it
could be done.

I have not worked with the asynchronous side of libraw very much. What
is the policy on calling libraw from a signal handler?

I would prefer to signal actions with a return value from the handler
- like RAW1394_ISO_OK, RAW1394_ISO_STOP, etc...

> raw1394_loop_iterate); for example my config ROM functions do that. I 
> think, many raw1394 functions could immediately return the result; just 
> asynchronous transactions must queue the result, because it is not 
> available immediatley after the request.
> But maybe it would be cleaner for these functions (that immediately 
> return the result) to switch from write over to ioctl...

rawiso works as you describe here. It does not use the queued event
mechanism like other parts of libraw1394.

> That is no good idea. If I get POLLOUT, that indicates, that I
> should be able to write to the device file without blocking, and
> POLLIN indicates that I can read without blocking. If you change
> that behaviour, that will be very misleading.

Well, there must be *some* way to distinguish between pending read()
events and pending isochronous activity. If raw1394_loop_iterate()
cannot tell the difference, then it may block unexpectedly. (remember,
applications are not allowed to read or write on the fd themselves).

The only alternative I can think of is returning POLLIN plus some
other signal, like POLLIN | POLLPRI. Then raw1394_loop_iterate() can
tell the difference when it polls the fd.

Or, raw1394_loop_iterate() could *always* check for isochronous
activity when transmitting or receiving; this would result in some
extra syscalls, but it wouldn't affect poll().

>> One more issue to discuss - should the raw1394_iso API contact the
>> IRM and perform bandwidth/channel allocation automatically? Or
>> should this be dealt with at a higher level?
>
> That definitely must be done by higher layers. Raw1394 may not do that
> automatically.
> Please keep in mind, that the device, that performs isochronous
> transmission, is usually different to the device that has to allocate
> the resources (at least for IEC61883 compliant transmission).

OK, I see. That makes things easier for me anyway =).

Regards,
Dan



