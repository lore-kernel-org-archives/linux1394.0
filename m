Subject: Re: image capture and hubs
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030618211736.33b83385.billfink@mindspring.com>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	 <200306181721.49592.Daniel.A.Christian@NASA.gov>
	 <20030618211736.33b83385.billfink@mindspring.com>
Message-Id: <1055992875.1363.102.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 20:30:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Daniel.A.Christian@NASA.gov, mattp@lsil.com, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

I seem to recall that the attempt-root parameter was removed about the
time that a patch was applied to nodemgr that checked the capabilities
of the root node (is it cycle master capable?) and the IRM (is it
compliant with 1394a?) and set the force_root bit in the appropriate
PHY, clear the force_root bit in all other nodes, and issue a bus reset
if necessary.

I'm now wondering if the code that sends the PHY packet that sets/clears
the force_root bit is not working correctly.  Another thing to check is
if the IRM/Bus Manager needs to send the root node a special packet to
start sending cycle start packets (I can't remember if there is such a
PHY packet or not and I won't have access to the specs until morning).


On Wed, 2003-06-18 at 18:17, Bill Fink wrote:
> Hi Dan,
> 
> Yeah, I've run into the same type of problem and also noticed there's
> no longer an "attempt-root" parameter.  In my case I was able to
> workaround the problem by using gscanbus to do a bus reset which
> then put the Linux OHCI-1394 node at the top of the tree, and then
> my dv1394 device (a Sony DV media converter) would work once more.
> 
> 						-Bill
> 
> 
> 
> On Wed, 18 Jun 2003, Dan Christian wrote:
> 
> > How do I do that?
> > 
> > There used to be a "attempt-root" parameter, but that isn't there 
> > anymore.
> > 
> > On Wednesday 18 June 2003 17:07, Matt Pujol wrote:
> > >
> > > Sounds like a root node selection issue to me.  Try forcing the Linux
> > > box to be root.





