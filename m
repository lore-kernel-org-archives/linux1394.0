From: Ben Collins <bcollins@debian.org>
Subject: Re: trunk drivers freeze during/after init
Message-ID: <20040228204227.GB3337@phunnypharm.org>
References: <200402282028.i1SKSAMl018777@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402282028.i1SKSAMl018777@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 12:57:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 28, 2004 at 09:30:45PM +0100, Stefan Richter wrote:
> On 28 Feb, I wrote:
> > I don't know yet which particular revision introduced the bug.
> 
> Revision 1166 is the bad apple.

Are you sure? I can't see how that change could affect anything.
Basically that just moved the packet initialization to the kmem_cache
ctor. Are you sure that it isn't 1166 that works and 1167 that doesn't?


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



