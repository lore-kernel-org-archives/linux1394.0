From: Ben Collins <bcollins@debian.org>
Subject: Re: svn wedged?
Message-ID: <20050305200206.GB29804@internal>
References: <200503032245.j23MjHlW032279@einhorn.in-berlin.de> <20050304162344.GA28236@internal> <20050305180732.GG1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050305180732.GG1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 23:08:27 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

The SVN repo is back up, and should be more stable now that it is using
fsfs instead of the ever locking bdb storage system.

Let me know if there are any problems. Good thing about this new storage
scheme is that things like viewcvs do not need to lock the db in order to
present the files through web browsers. I'm sure the crawlers were
wreaking havoc on the repo through viewcvs, even though I have robots.txt
telling them to ignore it.

On Sat, Mar 05, 2005 at 01:07:32PM -0500, Jody McIntyre wrote:
> On Fri, Mar 04, 2005 at 11:23:45AM -0500, Ben Collins wrote:
> > I surely hope it is not diverging from the main repository. I don't want
> > our users to have to use bk to get the latest patches.
> 
> It diverges only when SVN is down.  Right now, there's one patch in SVN
> that's not yet in BK, and there are two patches in BK that are not yet
> in SVN.  SVN has been down every time I've tried it for over a week, but
> I'll certainly sync it with BK when it comes back.
> 
> Another place where the latest patches (but no revision history) can be
> found is in the -mm kernel series:
> http://kernel.org/pub/linux/kernel/people/akpm/patches/2.6/
> 
> Look in the broken-out directory for bk-ieee1394.patch .
> 
> Jody

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



