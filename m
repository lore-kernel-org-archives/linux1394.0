From: Ben Collins <bcollins@debian.org>
Subject: Re: Call for patches
Message-ID: <20040405191137.GN13168@phunnypharm.org>
References: <20040405190149.54539.qmail@web80504.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040405190149.54539.qmail@web80504.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 12:25:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: Ben Collins <bcollins@phunnypharm.org>, linux1394-devel@lists.sourceforge.net

> Consider the following screnario: hpsb_receive_packet arrives early and
> submits the packet to the completion queue. The thread is awoken and it
> fetches the packet from the queue. hpsb_packet sent arrives and the
> ackcode is not ACK_PENDING. The code will drop the reference (and we just
> may get unlucky enough on SMP that completion thread will call
> hpsb_free_packet right away and free it and hpsb_packet_sent will continue
> work with a stale packet pointer - i will sent the patch later) and try to
> unlink from the some list and then submit into completion queue again. If
> completion thread just grabbed the packet and is freeing it the packet is
> in list again and we get __skb_free bitching at us. You see?

That's a valid problem, but it needs a better fix. So what you are
saying is that we do:

1. transmit packet on bus
2. TX complete interrupt, so call hpsb_packet_sent
3. ACK or whatever comes back (maybe data) calls hpsb_packet_received

So when 2 and 3 get reversed, that's what causes the problem.

We need to avoid that being an issue. I really consider it buggy that
this could happen (maybe my OHCI cards just don't do this, because I
have never seen it), but it's an issue for sure.

Why do we queue the packet for completion if ackcode != ACK_PENDING
anyway? We should really only queue it in hpsb_packet_sent if the
ackcode is one which there is no possibility for a response packet.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



