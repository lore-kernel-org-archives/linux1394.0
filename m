From: Bill Fink <billfink@mindspring.com>
Subject: Re: sbp2: initial bus scan gone
Message-Id: <20030430002210.4e7a00d4.billfink@mindspring.com>
In-Reply-To: <200304290929.41179.Daniel.A.Christian@NASA.gov>
References: <20030428160207.7baef7cc.billfink@mindspring.com>
	<200304282130.h3SLUbRo002039@hirsch.in-berlin.de>
	<20030428195755.22eadd7c.billfink@mindspring.com>
	<200304290929.41179.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 29 21:23:06 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi Dan,

On Tue, 29 Apr 2003, Dan Christian wrote:

> On Monday 28 April 2003 16:57, Bill Fink wrote:
> > On your last point, regarding the experimental nature of the Linux
> > IEEE1394 code, what is the proper test of stability?  At least as
> > stable as Windows (hardly use it myself so can't comment)?  Works
> > well for 90, 95, 98 % or whatever level of users?  Never causes a
> > kernel oops (which is probably unattainable)?  I assume the major
> > developers know best, but it would be nice to see the experimental
> > tag removed sometime soon.  Maybe another adjective would be better
> > but I can't come up with a great one at the moment.  Experimental
> > to me has the connotation of alpha level code, whereas the Linux
> > IEEE1394 code I would consider at least an advanced beta.
> 
> Never causing a oops is attainable and must be the standard.  The 
> reputation of Linux/Unix for stability is a result of constantly 
> striving for this.  It may take a while to get there, but that is the 
> only viable goals.

I agree that never causing an oops should be the goal.  However, I
also believe that the best should not be the enemy of the good.  While
always striving for the perfection of no kernel oops, my personal
litmus test for removing the experimental tag would be _almost_
never causing an oops, or never causing an oops under any commonly
used practices.  The last bug in any sufficiently complex system is
never found, especially when that system is constantly changing.  As
I pointed out earlier, I still get occasional kernel oopses from other
parts of the kernel that are not listed as experimental.

> The 1394/sbp2 subsystem might be ready for beta, but many of the other 
> 1394 functions are still pretty flakey.  Trying to work with cameras 
> and camcorders has been extremely problematic.

I don't have any experience with the digital camera support.  I do
use dv1394 with a Sony video<->DV converter which seems to work fairly
well.  I have experienced some oopses when turning the converter off
and on a lot.  I would consider this a common practice that should
never cause an oops, so that would be sufficient reason in my mind
to still label dv1394 as experimental.  Plus video1394 and dv1394
still seem to be in major developmental flux (if I understand things
correctly they may even eventually be phased out completely).

> Stefan's notes about the state of 1394 in the recently released kernels 
> really points out how unstable this subsystem has been.  From a user's 
> perspective, it's foolhardy to count on 1394 in Linux at this time.  
> I'm hoping that the next kernel release will be much more reliable.

It sounds like it will be.  I'm already pretty happy with the current
state of things, using both sbp2 and dv1394, and am not experiencing
any significant problems.  Perhaps I'm just lucky, but I think it's
more than that, and that at least certain parts of the Linux IEEE1394
code is more stable than the experimental tag might lead one to believe,
thanks to the fine efforts of the various developers.  Obviously the
developers know best about if and when to remove the experimental tag
from any portion of the Linux IEEE1394 code, so I'm just giving them
one data point that it's working pretty well for me already.

						-Bill



