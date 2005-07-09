From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] refrigerator change in Linux 2.6.13
Message-ID: <20050709180121.GF29099@phunnypharm.org>
References: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de> <20050709104424.3c1c3178.rdunlap@xenotime.net>
Mime-Version: 1.0
In-Reply-To: <20050709104424.3c1c3178.rdunlap@xenotime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 11:02:03 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: randy_dunlap <rdunlap@xenotime.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

The development environment has nothing to do with our syncing problems,
so let's not get on a rant about how we support our project. The problem
is that I took a leave of absense and left the project in someone elses
hands, and that things were not maintained with the level that I had done.

That's changing at this very moment.

Yes, we are way out of sync. Yes it is being addressed. No SBP2 is not
orphaned. Someone changed that in MAINTAINERS incorrectly, and I've sent a
patch to Linus to fix that.


On Sat, Jul 09, 2005 at 10:44:24AM -0700, randy_dunlap wrote:
> On Sat, 9 Jul 2005 19:16:23 +0200 (CEST) Stefan Richter wrote:
> 
> | Update to 2.6.13's refrigerator calls. Required to insert linux1394's
> | trunk into the mainline kernel pre-release. Patch is derived from commit
> | 3e1d1d28d99dabe63c64f7f40f1ca1d646de1f73, author Christoph Lameter
> | <christoph@lameter.com>, 25 Jun 2005.
> | 
> | Warning: This breaks linux1394's compatibility with Linux 2.6.11 and
> | 2.6.12 at source level.
> 
> 
> <rant on> // not directed at Stefan personally
> 
> You realize that no other in-kernel-tree subsystem tries to maintain
> 2.6.* source level compatibility, right?
> 
> And that no other in-kernel-tree subsystem tries to support
> out-of-tree drivers the way that linux1394 does, right?
> (e.g., CONFIG_IEEE1394_FULL_API or whatever it is called)
> 
> And that no other kernel subsystem uses SVN for maintaining
> patches that are not yet submitted...
> However, I wouldn't want to push git for that either.
> 
> Has anyone considered using quilt and a patch-series for
> maintaining pending patches?
> 
> linux1394 really needs to stay more current with mainline
> kernel development (yes, that's just one person's opinion).
> 
> It's not clear whether sbp2 is maintained or orphaned, but
> the only IEEE1394 devices that I have are a hard drive and
> a DVD+/-RW, so I'm willing to try and help out...
> 
> ---
> ~Randy
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



