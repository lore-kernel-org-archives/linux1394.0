From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: cycle times don't match
Message-ID: <20030512223951.A7420@morpheus>
References: <3EBFF041.7070701@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3EBFF041.7070701@keyww.com>; from tgriggs@keyww.com on Mon, May 12, 2003 at 12:04:33PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 12 19:40:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis -

The simple answer is to use a smaller transmission buffer.

There are actually two issues here - the first is the latency of the
transmission buffer, the second is the latency of the receiver.

> But its cycle times will be nowhere near the other (in fact they
> seem to consistently be ~4000 off). When the other run resumes, it
> will pick up where it was before the other run started.

What you are seeing is the latency of the transmission buffer. The
transmission buffer should remain almost full at all times, if your
program is operating correctly. If it wasn't full, that would mean
your program is lagging behind and getting close to underflow. To put
it another way, the natural state of the transmission buffer is to be
within one irq_interval's worth of packets of being completely full.

The reason you are seeing a 4000-cycle discrepancy between the sender
and the receiver is that 4000 or so packets are back-logged in the
transmission queue, waiting to be transmitted.

If you send the current cycle time along with each packet, you should
see that the cycle times do match - it's just that the sender operates
one buffer-length ahead of the receiver.

If 4000 cycles is too much latency for you, then you should use a
smaller buffer on the transmitter. (the size of the receiver's buffer
does not matter, although keep in mind the below-mentioned caveat
about multi-channel mode, which limits the minimum latency of the
receiver to 4096 bytes worth of packets).

So, the simple answer is to use a smaller transmission buffer. This
does increase the risk of underflow, but that's a trade-off you have
to make.

> Looking at the captured feedback, I can see a run of ever increasing
> cycle times for the one type of callback, and then a run of the
> other will occur.

Yes, that is to be expected with the packet batching. (both
transmission and reception are proceeding simultaneously, but the
rawiso driver delivers packets to your program in batches).

In most cases, setting irq_interval to 1 will effectively disable
packet batching. However, I'm guessing that you are using
multi-channel reception. There is a special limitation of the OHCI
chipset that prevents rawiso from receiving packets one-by-one in
multi-channel mode. The minimum batch size is 4096 bytes (one page) of
packet data. There needs to be at least this much data in the
reception buffer in order to get rawiso's attention. We could lower
this limit somewhat by breaking pages into several DMA blocks, but
unfortunately there is no way to absolutely guarantee instantaneous
packet reception in multi-channel mode on any OHCI card.

Regards,
Dan



