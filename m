From: Ben Collins <bcollins@debian.org>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
Message-ID: <20040325013917.GK2255@phunnypharm.org>
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br> <200403242100.i2OL0Fok011532@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200403242100.i2OL0Fok011532@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 18:41:39 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: oliva@lsd.ic.unicamp.br, linux1394-devel@lists.sourceforge.net

On Wed, Mar 24, 2004 at 10:03:09PM +0100, Stefan Richter wrote:
> On 24 Mar, Alexandre Oliva wrote:
> > I'd had a number of `aborting sbp2 command' error before, but those
> > don't appear to be critical.
> 
> Depends on what is critical in your eyes. Aborted commands are
> generally critical WRT data integrity.

What it means is that someone is calling hpsb_free_packet() on a packet
still in the queue (waiting for a reply). For some reason, the refcount
drops to zero even though it shouldn't. Somewhere this packet is getting
free'd twice, and it's still on an skb queue.

Now, we could just dequeue each packet before calling kfree_skb(), but I
would really like to find out why and where this is happening and fix
that instead.

There's only two queue's the packet can be on. One is the host's queue
for packets waiting for an ack. The other is the complete queue
(khpsbpkt).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



