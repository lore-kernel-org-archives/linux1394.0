Subject: Re: hang on everything past 2.4.20
From: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
In-Reply-To: <20040304214927.GY1078@phunnypharm.org>
References: <1078351274.1656.13.camel@eclerk.csail.mit.edu>
	 <200403042102.i24L2jc1017874@einhorn.in-berlin.de>
	 <20040304214927.GY1078@phunnypharm.org>
Message-Id: <1078780412.4144.4.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  8 13:31:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Thu, 2004-03-04 at 16:49, Ben Collins wrote:
> On Thu, Mar 04, 2004 at 10:05:21PM +0100, Stefan Richter wrote:
> > On  3 Mar, Jonathan Wolfe wrote:
> > > r809 causes what looks to be the same hang that I've experienced, and it
> > > happened when I tried to switch modes in Coriander (I'm running 0.99 and
> > > using the raw1394 mode, by the way).
> > > 
> > > This rev was: "merge the rawiso implementation from trunk ohci1394.c". 
> > 
> > Does this rawiso merge require updates of the userspace (libs)?
> 
> Even if it did, it shouldn't hang the computer.

Agreed.  I've done a little debugging and found something interesting:

One post-hang boot, my kernel only recognized one of the two processors
on this machine.  All possible tweakings of the settings of my camera
through Coriander didn't hang my machine at all, so I reconfigured a
2.6.3 kernel without SMP support and those drivers don't hang my machine
either.  Perhaps this is all happening due to some rawiso/SMP conflict?




