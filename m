Message-ID: <20040405190149.54539.qmail@web80504.mail.yahoo.com>
From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: Call for patches
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 12:03:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@phunnypharm.org>
Cc: linux1394-devel@lists.sourceforge.net

Apologies for breaking the thread...

On Monday 05 April 2004 11:24 am, Ben Collins wrote:
> On Mon, Apr 05, 2004 at 12:06:45AM -0500, Dmitry Torokhov wrote:
> > On Thursday 01 April 2004 10:37 am, Ben Collins wrote:
> > > Can I get people to resend patches to me that have not been merged
in
> > > the repo? I've got some time to get things merged and sync with
Linus
> > > again.
> > > 
> > 
> > Please consider my trailing whitespace fixing patches and the patch
> > curing race between hpsb_packet_sent and hpsb_packet_received. They
> > are at:
> > 
> > http://www.geocities.com/dt_or/ieee1394/
>
> I can't see how your race fix could even work.
> 
> Consider that skb_unlink and skb_queue_tail both grab list lock. How
> could it be a problem that it unlinks from hpsbpkt_queue and then adds
> it back to the tail?
> 
> The only problem I can see is that after it takes it off the list, an
> interrupt comes in that calls hpsb_packet_received, which would add it
> back to the completion list while it is still being processed.

> Sounds really bad to me. Anyway, I would think the better thing is to
> hold the hpsbpkt_queue.lock while we are processing the queue in
> hpsbpkt_thread.

> Have you really seen the case in hpsb_packet_sent where the packet is on
> the hpsbpkt_queue and gets unlinked/requeued, or were you just guessing?

Statement: packet should enter the completion queue once, otherwise
drivers code may try to release tlabel twice and try to call
hpsb_free_packet twice as well.

Consider the following screnario: hpsb_receive_packet arrives early and
submits the packet to the completion queue. The thread is awoken and it
fetches the packet from the queue. hpsb_packet sent arrives and the
ackcode is not ACK_PENDING. The code will drop the reference (and we just
may get unlucky enough on SMP that completion thread will call
hpsb_free_packet right away and free it and hpsb_packet_sent will continue
work with a stale packet pointer - i will sent the patch later) and try to
unlink from the some list and then submit into completion queue again. If
completion thread just grabbed the packet and is freeing it the packet is
in list again and we get __skb_free bitching at us. You see?
 
Now, my change was to not submit a packet in completion queue twice. So if
a packet already in the queue  hpsb_packet_send should not remove it
otherwise we'll leak memory as queue_packet_complete will refuse to put it
back.

As far as implementation goes I was considering grabbing hpsbpkt_queue
lock instead of having completion_armed but atomic_dec_and_test is enough,
we don't need stronger guard there and I did not want to disable
interrupts (spin_lock_irqsave) in hpsb_packet_sent unless I had to.
   
--
Dmitry



