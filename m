Message-ID: <20040405201350.24104.qmail@web80508.mail.yahoo.com>
From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: Call for patches
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 13:14:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@phunnypharm.org>
Cc: linux1394-devel@lists.sourceforge.net

> > Consider the following screnario: hpsb_receive_packet arrives early
and
> > submits the packet to the completion queue. The thread is awoken and
it
> > fetches the packet from the queue. hpsb_packet sent arrives and the
> > ackcode is not ACK_PENDING. The code will drop the reference (and we
> > just may get unlucky enough on SMP that completion thread will call
> > hpsb_free_packet right away and free it and hpsb_packet_sent will
> > continue work with a stale packet pointer - i will sent the patch
> > later) and try to unlink from the some list and then submit into
> > completion queue again. If completion thread just grabbed the packet
> > and is freeing it the packet is in list again and we get __skb_free
> > bitching at us. You see?
> 
> That's a valid problem, but it needs a better fix. So what you are
> saying is that we do:
>
> 1. transmit packet on bus
> 2. TX complete interrupt, so call hpsb_packet_sent
> 3. ACK or whatever comes back (maybe data) calls hpsb_packet_received
> 
> So when 2 and 3 get reversed, that's what causes the problem.

Yes, that is correct.

> We need to avoid that being an issue. I really consider it buggy that
> this could happen (maybe my OHCI cards just don't do this, because I
> have never seen it), but it's an issue for sure.

It may have to do with the orders tasklets are scheduled. I do not think
that the fact they are get reversed should be considered an issue.

> Why do we queue the packet for completion if ackcode != ACK_PENDING
> anyway? We should really only queue it in hpsb_packet_sent if the
> ackcode is one which there is no possibility for a response packet.

Because hpsb_packet_sent is asynchronous - it's a response from the
hardware that packet has been sent to a device and it is executed in IRQ
context (tasklet actually). Sequence:

Driver code(Sbp2) -> hpsb_send_packet -> device's transmit code
....
device accepts packet (IRQ context) -> dma_trm_tasklet ->hpsb_packet_sent

Now, if send failed or something else happened (so it's not pending) we
need to free resources so we schedule packet for completion. We don't
expect a response, we just need to do cleanup. The original thread that
called hpsb_send_packet does not have to wait so it may be long gone off
to do some other task.

--
Dmitry 



