From: Bill Fink <billfink@mindspring.com>
Subject: Re: image capture and hubs
Message-Id: <20030620154214.3796e204.billfink@mindspring.com>
In-Reply-To: <200306191510.48364.Daniel.A.Christian@NASA.gov>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
	<20030618211736.33b83385.billfink@mindspring.com>
	<200306191510.48364.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 12:43:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: mattp@lsil.com, linux1394-devel@lists.sourceforge.net

I get problems on a fairly simple topology.  I have a dual 500 MHz G4
PPC system with two FireWire ports.  My physical topology is:

                          Linux
                        OHCI-1394
                          /   \
                         /     \
                        /       \
                   LaCie         Sony
                   80 GB         DVMC-DA2
                   FireWire      Media
                   Disk          Converter
                   (sbp2)        (dv1394)

When everything is working correctly and I run gscanbus, that's what
the topology looks like.  However, usually the gscanbus topology is
a single vertical line with the Linux OHCI-1394 node in the middle,
and then either the LaCie FireWire disk and/or the Sony media converter
won't work, until I use gscanbus to do a bus reset and if I can manage
to coerce the topology to what's pictured above.  It may not be
scientific but things seem to be much more problematic if the Sony
media converter is powered on when I boot the system and initially
load the various Linux IEEE1394 device drivers.  If I initially leave
the Sony media converter off and then subsequently turn it on after
first getting the LaCie FireWire disk functional, I usually can manage
to get a good topology by doing the bus resets.  I am currently using
SVN Revision 948 of the Linux IEEE1394 device drivers with a
2.4.20-ben10 kernel.

So this isn't just an issue with using a FireWire hub, but seems
to be more generic.

						-Bill

P.S.  Steve's suggested patch wouldn't be of any help to me since the
      cpu_to_be32 macro would be a noop on a big-endian PPC system.

P.P.S.  How about just adding back the attempt_root workaround until
        a better fix can be devised.



On Thu, 19 Jun 2003, Dan Christian wrote:

> I tried this, but it usually reconfigures the same way.  The hub is the 
> "root".  About one in ten times, it comes up with one of the cameras as 
> root ( image capture still doesn't work).  
> 
> This is an embedded system.  Even if it did reconfigure right some of 
> the time, it still wouldn't be good enough.  I need to be able to 
> configure it right every time.
> 
> The only way that I got Linux to be the root was to unplug everything 
> else.  As soon as I plug in the hub, something else becomes root.
> 
> On Wednesday 18 June 2003 18:17, Bill Fink wrote:
> >
> > Yeah, I've run into the same type of problem and also noticed there's
> > no longer an "attempt-root" parameter.  In my case I was able to
> > workaround the problem by using gscanbus to do a bus reset which
> > then put the Linux OHCI-1394 node at the top of the tree, and then
> > my dv1394 device (a Sony DV media converter) would work once more.



