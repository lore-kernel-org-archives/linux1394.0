From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005221152.o4MBqLFO011927@mercury.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Sat, 22 May 2010 21:22:21 +0930 (CST)
In-Reply-To: <mailman.436008.1274463044.5237.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at May 21,
	2010 05:30:44 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

Stefan Richter wrote:

> How about we schedule the ieee1394 kernel stack for removal in 2.6.36?
> This is going to be released in about 5...6 months (in about 2.5...3
> months if you count 2.6.36-rc1).

I would prefer that the functionality of FFADO under the new stack was known
to be at least as good as under the old stack before the old stack was
scheduled for removal.  Currently the situation regarding ffado and the new
stack is *way* too confusing and contradictory.  It's not hard to find posts
where people say the new stack works great, but it's no harder to find an
equal number of posts from people for whom the new stack is somewhere
between "intermittantly glitchy" and "completely unusable".

In addition, recent posts on the ffado website basically say that the new
stack still doesn't work with ffado (or at the very least gives an ambigious
answer for new users):

  Is ffado running with the new firewire stack?

  The answer is kind of yes. ... The other answer is still no.

Admittedly one of the issues is that libraw1394 2.0.5 is required if the new
stack is to be used, and AFAIK only the very recent distributions have
picked this up.  I note that Ubuntu Studio 10.04 is still shipping
libraw1394 2.0.4 and thus isn't ready to run ffado under the new stack
without also upgrading this library.  This creates a problem; if the old
stack is removed in 3-6 months, even the distributions which are "current"
today will have ffado broken by a kernel upgrade, forcing the user to
upgrade libraw1394 at the same time.  Now arguably this isn't a major issue
- if you have the knowledge and need to upgrade the kernel a userspace
library upgrade shouldn't be an issue.  But it still makes me a little
uncomfortable - I can see numeous support issues cropping up as a result of
this if the removal is done as soon as 2.6.36.

In summary, I don't believe the old stack should be scheduled for removal
until these issues have been sorted and it can be said with absolute
confidence that ffado works under the new stack.

For what it's work I'm still developing ffado under the old stack.  There
appears to be far too much uncertainty surrounding the new stack at present
and quite frankly I don't have the time to waste chasing issues which may
turn out to be caused by problems in the new stack.  If I as a developer am
confused as to the real situation, imagine what it must be like for an
interested potential user.

> Is there any big TODO that should be resolved before removal of the old
> stack?  I don't think so.

The situation of FFADO's behaviour needs to be unambiguously determined and
any issues which are identified need to be addressed.  Admittedly this isn't
directly related to the kernel driver itself, but while there is
demonstrated need for the old stack to remain in order to support an
important part of userspace infrastructure I don't think its removal should
be scheduled.

> PS:  It is too late to remove it in 2.6.35 already, as 2.6.35's merge
> window is already open since last weekend.

For the reasons stated above I think 2.6.35 would have been *way* too early,
especially since there's been no formal warning about it.

Regards
  jonathan



