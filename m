From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028094050.A20979@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus> <3DBD36DB.4050504@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DBD36DB.4050504@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Mon, Oct 28, 2002 at 02:08:43PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 06:41:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

* Manfred Weihs (weihs@ict.tuwien.ac.at) wrote:
> What does the hardware provide. I think, if we get the complete cycle 
> time (i.e. cycle offset, cycle count and second count) of a packet we 
> receive, we should report it (maybe it is useful for some applications).
> And if hardware allows starting transmission at a certain second count 
> and cycle count, we should also provide that feature in libraw1394.

OHCI gives you cycle count plus a few bits of seconds (2 bits I think).

I think I may need to provide some macros for accessing the cycle
number and seconds fields. e.g.

int raw1394_iso_cycle_count(int cycle) { return cycle & 0x1FFF; }

> OK. Therefore we should discuss, if raw1394_iso_stop immediatly stops 
> handling isochonous packets. It would be possible to just stop the 
> reception of new packets, but continue handling already queued ones.
> That is the current behaviour of libraw. If you stop isochronous 
> reception, there are usually already queued iso packets in the kernel 
> buffer and they will be handled by subsequent calls to 
> raw1394_loop_iterate. If we keep that behaviour, we will not have the 
> problem you mention.

Right, raw1394_iso_stop is defined to leave queued packets queued.

The re-entrancy issue remains however. The packet handler is called
multiple times from raw1394_loop_iterate() (and currently it is also
called from within raw1394_iso_start(), although I think it would be a
good idea to change that). What should happen if the packet handler
calls some other function in libraw1394? This could get messy -
e.g. if it calls raw1394_destroy_handle(), raw1394_loop_iterate() must
notice that and stop trying to queue packets!

I think perhaps it would be best to allow libraw1394 function calls,
and set up some mechanism (e.g. a "I'm in the packet handler" flag) to
prevent unwanted behavior.

> > I have not worked with the asynchronous side of libraw very
> > much. What is the policy on calling libraw from a signal handler?

Sorry that was a typo - I meant "packet handler", not "UNIX signal
handler"...

> I do not understand. raw1394_loop_iterate just reads one message
> (request) from the device file (that might be a response to an
> asynchronous transaction, isochronous packets, etc.) and handles
> it. So if we know, that read does not block, we also know that
> raw1394_loop_iterate will not block.

rawiso does not use the queued read() interface. Isochronous
transmission status needs to be updated with as little latency as
possible, so it uses a special ioctl() that returns the very latest
status of the ringbuffer.

The problem is that raw1394_loop_iterate() must choose to perform
either one read() or one isochronous ioctl(). If isochronous activity
is pending but no queued event is pending, the read() will block!
poll() must provide some way to distinguish between a pending read()
event and isochronous (ioctl) activity.

I suppose I could add *another* ioctl() that tells you whether a read
event() or isochronous activity are pending, but that seems much worse
than using an extra POLL* flag to give the same information!

Regards,
Dan



