From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: nodemgr in linux-2.4 = broken
Message-ID: <20030327205017.A30840@morpheus>
References: <200303272057.h2RKuurw021255@hirsch.in-berlin.de> <1048800952.9511.1084.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1048800952.9511.1084.camel@localhost>; from dan@dennedy.org on Thu, Mar 27, 2003 at 04:35:52PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 27 17:51:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> I do not deny your claim, but let me put it this way... something after
> Rev 810 made ieee1394 extremely less stable for me. Do you deny that 810
> is more stable than a later Rev? A recently introduced bug is typically
> easier to chase down than a 2 year old bug.

My guess is that you can trace the instability to bus reset handling
in either ohci1394 or nodemgr... 

Somewhere around rev. 815 there was a bogus patch that introduced
lockups in ohci1394 during bus resets. I already reverted that
patch. 

I'm pretty sure nodemgr still has some bugs with respect to bus reset
handling. Jim Radford posted a patch that alters the bus reset backoff
behavior - this cures the "reset storms" I was seeing with recent
revs. (the unpatched nodemgr has problems settling down after a bus
reset, and often triggers additional resets unnecessarily)

However, I am still getting lots of crashes with the latest linux-2.4
rev. They always happen when I either insert or remove the ohci1394
module. The crashes that I've bothered to trace all happened in
nodemgr.c. My guess is that nodemgr forgets to take a lock somewhere
or frees some structure too early, corrupting its internal bus/node
info data structures.

These crashes happen much more often without Jim's patch, which leads
me to believe that they are triggered by a bus reset. With Jim's
patch, there is less of a chance for crashes because fewer bus resets
occur.

If I had time (which I don't right now), I would start by auditing
nodemgr.c to find out precisely what it tries to do after a bus reset,
and where it corrupts itself...

Regards,
Dan




