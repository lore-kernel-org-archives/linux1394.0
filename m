Message-ID: <41E79169.4060709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
References: <20050111170416.GB17120@conscoop.ottawa.on.ca>	 <de010f22fa2cfa780aadb17d78adeb8a@localhost>	 <20050112220546.GA25389@conscoop.ottawa.on.ca>	 <20050112233239.GC25389@conscoop.ottawa.on.ca> <1105677331.7830.66.camel@kino.dennedy.org>
In-Reply-To: <1105677331.7830.66.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 14 01:33:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> What is the conclusion on this?
> I have committed a number of patches tonight that I am fairly confident
> are safe and correct. Do you want to wait and test the stability after
> the already committed patches before committing this one? Or, Stefan, do
> you want to be the second signer on this one, I can commit it, and then
> we can get the original bug reporter to test it?

About signing it off: So far I only looked at the code but did not run
it. I cannot really test it because 1. the few devices I have are not
affected and 2. I will be out of town.

About the order of tests and commission: The possible effects of the
last committed patches to this particular problem are not clear to me.
In the best case, they might already solve the case although weaknesses
of nodemgr WRT timing remain. I suggest: Commit Jody's patch, then ask
the reporter in http://bugme.osdl.org/show_bug.cgi?id=4004 to try the
drivers from our repo _without_ and _with_ IRM disabled. We should also
post the same request for feedback at linux1394-user, because this and
similar problems were brought up there several times recently and in the
past. --- This means of course, if we are lucky and the new code already
works for these people without the new IRM workaround, we should
strongly consider to back the disable_irm patch out again.

This might be more productive than asking the users to first try drivers
from svn, than try with the patch on top of it.
-- 
Stefan Richter
-=====-=-=-= ---= -===-
http://arcgraph.de/sr/



