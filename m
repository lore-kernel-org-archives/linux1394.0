From: Ben Collins <bcollins@debian.org>
Subject: Re: SedNet
Message-ID: <20050221143924.GA18602@internal>
References: <200502192307.j1JN7hL4026525@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200502192307.j1JN7hL4026525@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 21 08:30:25 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Honestly I don't know if zero-copy can be done outside of an embedded
situation.

If it were to be done, it needs a lot of rework between the host drivers
and the ieee1394 core, so that when packets come in, the buffer doesn't
get returned to the host until the core is done with it (when the packet
is deleted). Would require a lot of bookkeeping in the host drivers.

I don't think ohci1394 can return a single buffer, so it would have to
account for out-of-order returns. I hole (a packet that doesn't get
returned before others that came after it) would backup quite a few
packets were of buffers.

It's not like an ethernet controller where you have ring buffers where you
allocate seperate memory for each buffer and can return single packets
back to the ring.

On Sun, Feb 20, 2005 at 12:08:30AM +0100, Stefan Richter wrote:
> Andrew Hogue wrote:
> > I was just wondering if I could get anybody's opinion on :
> > http://www.mindready.com/documents/embedded/Embedded_software_SedNetLLA.pdf
> > 
> > It says there is a linux port, but I'm not sure if provide any more
> > functionality or speed than the current firewire drivers...
> 
> On their web site, they list "Breaks the IEEE-1394 standard limits on packet
> sizes" under "Benefits"... Well, I guess this is a matter of perspective.
> 
> They also mention that their API (or rather, implementation...) is
> zero-copy. Which is a good thing. Are there any parts of the
> architecture or implementation of the linux1394 stack that prevent
> zero-copy where it would be desirable?
> 
> >From the PDF:
> "400 Mbps asynchronous and isochronous data transfer supported"
> Linux1394 supports also higher data rates.
> 
> "Easy to use and integrate"
> Not if you look upon it as a potential replacement for the linux1394
> stack and for APIs provided by the stack and associated libraries.
> 
> "Transaction layer and bus management not included"
> I do not want to comment on the missing transaction layer here. It is
> perhaps not that important in embedded applications. But missing bus
> management is important: 1. Where is the IRM? 2. No bus management means
> asynchronous transactions have the same serious handicap as under the
> linux1394 stack: Missing gap count optimization, therefore considerably
> decreased bandwidth on 1394(a). However it is quite easy to implement
> (and even easier to hack) gap count optimization in user space if you
> have an API that provides for bus reset callbacks, self ID reception,
> and transmission of phy config packets. Libraw1394 provides such an API
> and the SedNet API does probably too. That said, I am considering to
> contribute improvements to Linux' ieee1394's nodemgr which may even lead
> to gap count optimization implemented in kernel space (in a few weeks,
> if I have spare time).
> 
> "The High-Level API:" [...]
> "Easy way to send and receive 1394 packets using only seven functions"
> Well, the really basic stuff takes only a few functions of the linux1394
> high-level API too. And then there is so much more functionality
> provided by linux1394's protocol drivers and the user-space libraries.
> 
> "The Low-Level API:" [...]
> "Full access to all driver services and hardware registers"
> Well, since Linux1394 is free software, it provides full access too.
> 
> Take my comments only as some random thoughts, not as well-founded
> critique. I am definitely not familiar with requirements in the embedded
> and RT domain, and I do not know more about SedNet than what I
> understand from their web site and 2-page PDF flyer.
> -- 
> Stefan Richter
> -=====-=-=-= --=- =--==
> http://arcgraph.de/sr/
> 
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



