From: Ben Collins <bcollins@debian.org>
Subject: Re: Several bugs fixed for ieee1394
Message-ID: <20040213003301.GF716@phunnypharm.org>
References: <20040212201139.GC716@phunnypharm.org> <20040212233315.GA2599@codepoet.org>
Mime-Version: 1.0
In-Reply-To: <20040212233315.GA2599@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 16:44:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Andersen <andersen@codepoet.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Feb 12, 2004 at 04:33:15PM -0700, Erik Andersen wrote:
> On Thu Feb 12, 2004 at 03:11:39PM -0500, Ben Collins wrote:
> > A problem with bus_for_each_dev() and how nodemgr.c was using it ended
> > up causing us quite a few problems. The bus_for_each_dev() function was
> > not handling it well when being passed a starting device, and things got
> > kind of screwy.
> > 
> > This fixes the recent "Badness in kobject_get" problems, aswell as
> > problems with multiple SBP-2 devices, and also SBP-2 devices that had
> > LUN directories.
> > 
> > Linus has the fix, so I expect to see it in bk soon.
> 
> Is this a 2.6.x only thing, or is it also relevant to 2.4.x?

Only relevant to 2.6.x.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



