Message-ID: <20040401030842.53511.qmail@web80504.mail.yahoo.com>
From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 19:09:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Apologies for breaking the thread but for some reason
none of the mails I send from Kmail reached the list.
Anyone knows why it happens? Anyway, the real message
below:

On Wednesday 31 March 2004 05:11 pm, Alexandre Oliva
wrote:
> On Mar 30, 2004, Alexandre Oliva
<oliva@lsd.ic.unicamp.br> wrote:
> 
> > I thought of this because the two times I got the
problem I described,
> > it was after leaving the notebook on overnight,
and I found the disks
> > dead when I got up.
> 
> So today I got it while actively using the disks,
while running kernel
> builds on them, even.  So it's certainly not it.
> 

I think there is a race between hpsbpkt_thread and
hpsb_packet_sent:

hpsb_packet_received comes earliy, before
hpsb_packet_sent (is it possible?)
and it puts packet into hpsbpkt_queue.
hpsb_packet_sent will most likely get
ack code different from ACK_PENDING, will decrement
refcount and will put the
packet in question in hpsbpkt_queue again. At the
meantime hpsbpkt_thread is
running and tries to free the packet (refcount allows
it).

Question: can hpsb_packet_received and
hpsb_packet_sent be running
simultaneously for the same packet or they are
serialized? Should
packet->state be protected by a spinlock?

--
Dmitry



