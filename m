From: Ben Collins <bcollins@debian.org>
Subject: Re: New Oops at boot with 2.6.3-mm1
Message-ID: <20040219124728.GE456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com> <20040218145449.513a54b2.akpm@osdl.org> <20040218230848.GB456@phunnypharm.org> <1077150546.2577.16.camel@mischief.mahonia.com> <20040219003158.GC456@phunnypharm.org> <1077170365.2474.15.camel@mischief.mahonia.com>
Mime-Version: 1.0
In-Reply-To: <1077170365.2474.15.camel@mischief.mahonia.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 05:09:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark McPherson <mark@mahonia.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

> I then rebooted the box with the external disk attached and powered up. 
> Everything came up cleanly, the ext3 journal replayed, I ran e2fsck for
> grins and all was well -- no data loss and no oops, nothing in the log
> to remark on.
> 
> So this is pretty limited testing but I would say the two patches work
> nicely for me.  Thanks a lot.  Anything else I can do for you?

Were the other two "oopses" actually BUG()'s from the fs layer? I can
reproduce that. Problem is I have no idea how to cleanly push down to
the VFS that a disk was removed while it was mounted so that it can be
handled somewhat gracefully.

Any hints on this would be appreciated.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



