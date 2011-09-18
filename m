Date: Sun, 18 Sep 2011 17:42:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire-net acceleration
Message-ID: <20110918174237.1f86c69b@stein>
In-Reply-To: <4E75FE9D.4070704@gatzka.org>
References: <4E75CA78.8090404@gatzka.org> <20110918154351.79c62be2@stein>
	<4E75FE9D.4070704@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Sep 18 Stephan Gatzka wrote:
> > It may be advisable to
> > add printk_ratelimit() to firewire-ohci's posted write error reporting in
> > irq_handler then.
> 
> Is there a reason not to use printk_ratelimited()? At least printk.h 
> says that printk_ratelimit is deprecated.

The author of commit 77006a0a8282 forgot to Cc all users of
printk_ratelimit. ;-)

Each struct ratelimit_state takes up space for a spinlock and some more
though, so maybe firewire-ohci should use __ratelimit.  Or just keep using
the globally shared state of printk_ratelimit.

> > Also, tests with non-Linux peers are definitely in
> > order.  I have Windows XP and OS X available for testing if needed.  But I
> > would be surprised if they had any issue with a respectively modified Linux
> > peer.
> 
> I've tested it with Windows XP and Windows 7 already. I didn't used the 
> Microsoft stack, but the OHCI and eth1394 solution from a third party 
> company, called Thesycon.
> 
> What I'm interested in is which FIFO addresses OS X and the original 
> Microsoft stack announce during the 1394-ARP.

        OS X 10.4:  0001 0000 0000
   Windows XP SP3:  0100 0000 0000
-- 
Stefan Richter
-=====-==-== =--= =--=-
http://arcgraph.de/sr/



