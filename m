From: Ben Collins <bcollins@debian.org>
Subject: Re: hang on everything past 2.4.20
Message-ID: <20040308211843.GR1082@phunnypharm.org>
References: <1078351274.1656.13.camel@eclerk.csail.mit.edu> <200403042102.i24L2jc1017874@einhorn.in-berlin.de> <20040304214927.GY1078@phunnypharm.org> <1078780412.4144.4.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
In-Reply-To: <1078780412.4144.4.camel@eclerk.csail.mit.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  8 13:49:12 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, Mar 08, 2004 at 04:13:32PM -0500, Jonathan Wolfe wrote:
> On Thu, 2004-03-04 at 16:49, Ben Collins wrote:
> > On Thu, Mar 04, 2004 at 10:05:21PM +0100, Stefan Richter wrote:
> > > On  3 Mar, Jonathan Wolfe wrote:
> > > > r809 causes what looks to be the same hang that I've experienced, and it
> > > > happened when I tried to switch modes in Coriander (I'm running 0.99 and
> > > > using the raw1394 mode, by the way).
> > > > 
> > > > This rev was: "merge the rawiso implementation from trunk ohci1394.c". 
> > > 
> > > Does this rawiso merge require updates of the userspace (libs)?
> > 
> > Even if it did, it shouldn't hang the computer.
> 
> Agreed.  I've done a little debugging and found something interesting:
> 
> One post-hang boot, my kernel only recognized one of the two processors
> on this machine.  All possible tweakings of the settings of my camera
> through Coriander didn't hang my machine at all, so I reconfigured a
> 2.6.3 kernel without SMP support and those drivers don't hang my machine
> either.  Perhaps this is all happening due to some rawiso/SMP conflict?

Sounds like some sort of race...perhaps we need some locking somewhere.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



