From: Bill Fink <billfink@mindspring.com>
Subject: Re: image capture and hubs
Message-Id: <20030618211736.33b83385.billfink@mindspring.com>
In-Reply-To: <200306181721.49592.Daniel.A.Christian@NASA.gov>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 18:18:17 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: mattp@lsil.com, linux1394-devel@lists.sourceforge.net

Hi Dan,

Yeah, I've run into the same type of problem and also noticed there's
no longer an "attempt-root" parameter.  In my case I was able to
workaround the problem by using gscanbus to do a bus reset which
then put the Linux OHCI-1394 node at the top of the tree, and then
my dv1394 device (a Sony DV media converter) would work once more.

						-Bill



On Wed, 18 Jun 2003, Dan Christian wrote:

> How do I do that?
> 
> There used to be a "attempt-root" parameter, but that isn't there 
> anymore.
> 
> On Wednesday 18 June 2003 17:07, Matt Pujol wrote:
> >
> > Sounds like a root node selection issue to me.  Try forcing the Linux
> > box to be root.



