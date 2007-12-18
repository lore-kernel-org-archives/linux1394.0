Subject: Re: [PATCH] firewire: fw-ohci: v2 Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171529h1b12e56fp1846b9940bea230a@mail.gmail.com>
References: <1197868123.4549.16.camel@pisces.mit.edu>
	<59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>
	<1197933084.27127.49.camel@aries.csail.mit.edu>
	<59ad55d30712171529h1b12e56fp1846b9940bea230a@mail.gmail.com>
Date: Mon, 17 Dec 2007 20:30:28 -0500
Message-Id: <1197941428.26107.6.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 18:29 -0500, Kristian Høgsberg wrote:
> On Dec 17, 2007 6:11 PM, David Moore <dcm@mit.edu> wrote:
> > On Mon, 2007-12-17 at 17:41 -0500, Kristian Høgsberg wrote:
> > > One of the things that got out of hand with the old stack was the
> > > locking.  Introducing more locks is going down that road and I really
> > > want to keep things simple in juju.  Just use tasklet_disable() when
> > > you build the programs to lock out the tasklet, and don't do anything
> > > in the tasklet.
> >
> > The trouble with that approach is that at_context_queue_packet() is
> > often called from inside a tasklet.  at_context_queue_packet eventually
> > calls context_get_descriptors().  Any other ideas?
> 
> You can disable a tasklet from within the tasklet.  All disabling does
> is prevent it from being run if it's scheduled.  Since a tasklet never
> runs more than one at a time (i.e. only ever on one cpu), it doesn't
> have any effect, as long as the tasklet is reenabled before leaving
> it.

I guess that's fine if you can guarantee that at_context_queue_packet()
is not called from a _different_ tasklet, such as the
ar_context_tasklet, since two different tasklets might be running
concurrently on different CPUs.

Is that a safe assumption?

-David




