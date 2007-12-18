Subject: Re: [PATCH] firewire: fw-ohci: v2 Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171827t1534643dn13faf678f4399378@mail.gmail.com>
References: <1197868123.4549.16.camel@pisces.mit.edu>
	<59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>
	<1197933084.27127.49.camel@aries.csail.mit.edu>
	<59ad55d30712171529h1b12e56fp1846b9940bea230a@mail.gmail.com>
	<1197941428.26107.6.camel@pisces.mit.edu>
	<59ad55d30712171827t1534643dn13faf678f4399378@mail.gmail.com>
Date: Mon, 17 Dec 2007 21:41:08 -0500
Message-Id: <1197945668.26107.12.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 21:27 -0500, Kristian Høgsberg wrote:
> > I guess that's fine if you can guarantee that at_context_queue_packet()
> > is not called from a _different_ tasklet, such as the
> > ar_context_tasklet, since two different tasklets might be running
> > concurrently on different CPUs.
> >
> > Is that a safe assumption?
> 
> I don't think it happens in the stack today, but I wouldn't call it a
> safe assumption.  However, it's also not a problem. One tasklet can
> disable another, there is no "deadly embrace" type of dead lock where
> both tasklets wait for the resource the other has locked.  Or is there
> a problem I'm not seeing?

If both tasklets are already in progress at the same time on different
CPUs and then both tasklets call tasklet_disable() -- it won't stop
either tasklet from proceeding since they are already running.  Then,
the list operations might take place concurrently and corrupt each
other.

-David




