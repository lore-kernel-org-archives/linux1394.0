Subject: Re: image capture and hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306191510.48364.Daniel.A.Christian@NASA.gov>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
	<20030618211736.33b83385.billfink@mindspring.com> 
	<200306191510.48364.Daniel.A.Christian@NASA.gov>
Message-Id: <1056137904.6045.7175.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 12:39:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

There is a bug in the Linux 1394 code that is not properly detecting
cycle master capabilities of the root node and issuing resets properly
(one bug is that it doesn't even do the check in the first place).  I'm
working on fixing it at the moment.  I'll post a patch for testing when
I think I have it working.


On Fri, 2003-06-20 at 10:47, Dan Christian wrote:
> <This may be a re-post, but our mail is acting funny and I haven't seen 
> it on the list.>
> 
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
> -Dan
> 
> On Wednesday 18 June 2003 18:17, Bill Fink wrote:
> > Hi Dan,
> >
> > Yeah, I've run into the same type of problem and also noticed there's
> > no longer an "attempt-root" parameter.  In my case I was able to
> > workaround the problem by using gscanbus to do a bus reset which
> > then put the Linux OHCI-1394 node at the top of the tree, and then
> > my dv1394 device (a Sony DV media converter) would work once more.
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: INetU
> Attention Web Developers & Consultants: Become An INetU Hosting Partner.
> Refer Dedicated Servers. We Manage Them. You Get 10% Monthly Commission!
> INetU Dedicated Managed Hosting http://www.inetu.net/partner/index.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




