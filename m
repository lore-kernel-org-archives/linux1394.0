Subject: Re: Fw: 2.6.6-rc2 - debug/trace messages
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20040423152157.GT3647@phunnypharm.org>
References: <20040423021857.2377273c.akpm@osdl.org>
	 <20040423152157.GT3647@phunnypharm.org>
Message-Id: <1082791271.1718.4.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 24 00:25:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, Robert Gadsdon <robert@rgadsdon2.giointernet.co.uk>

On Sat, 2004-04-24 at 01:21, Ben Collins wrote:
> On Fri, Apr 23, 2004 at 02:18:57AM -0700, Andrew Morton wrote:
> > 
> > hpsb_listen_channel() holds spin_lock_irq(&host_info_lock) while
> > calling into ohci_devctl()
> > 
> > Could I urge the 1394 developers to enable CONFIG_PREEMPT and
> > CONFIG_DEBUG_SPINLOCK_SLEEP while testing their code?  It will
> > pick these things up in a jiffy and the 1394 code does seem
> > rather prone to repeating the same mistake...
> 
> I do have both of those, but I also don't do too much dv stuff, so it
> doesn't bother me too much. I haven't had a chance to really look into
> it much.

I think unlisten does the same, it's the same problem I wrote you
about a few days ago. I don't understand the locking strategy of
the 1394 stack though, so I didn't propose a fix.

Ben.





