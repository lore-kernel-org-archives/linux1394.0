Subject: Re: image capture and hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030620181148.3e98733a.billfink@mindspring.com>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
	<20030618211736.33b83385.billfink@mindspring.com>
	<200306191510.48364.Daniel.A.Christian@NASA.gov>
	<20030620154214.3796e204.billfink@mindspring.com>
	<1056139038.9714.7186.camel@stevek> 
	<20030620181148.3e98733a.billfink@mindspring.com>
Message-Id: <1056150191.6044.7294.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 16:04:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Daniel.A.Christian@NASA.gov, mattp@lsil.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-06-20 at 15:11, Bill Fink wrote:
> I think it's an improvement but I can't say for certain.  When my
> Sony media converter is initially powered off, and then subsequently
> powered on, gscanbus has given me a good topology and everything has
> worked fine over 5 tries of loading the drivers.
> 
> However I still have a problem when the Sony media converter is powered
> on before loading the drivers, although this may be a separate problem
> from Dan's hub problem.  When I do this the topology is:

This patch won't help fix anything about being stuck in reset.  I'm
afraid that'd be a different issue.  I'm not sure how to help you with
that one.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




