From: Ben Collins <bcollins@debian.org>
Subject: Re: Should the SBP-2 problems be gone with r1125?
Message-ID: <20040208181339.GZ1042@phunnypharm.org>
References: <20040201130915.GL868@phunnypharm.org> <1076258912.14303.6.camel@paragon.slim>
Mime-Version: 1.0
In-Reply-To: <1076258912.14303.6.camel@paragon.slim>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  8 10:18:13 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 08, 2004 at 05:48:38PM +0100, Jurgen Kramer wrote:
> After catching up with last weeks mails I thought I should give
> the latest release from the SVN repo (r1125) a try. As far as I can see
> it doesn't fix the sbp-2 problems reported on the list. Should they be
> fixed? To get my CD-RW working I still have to comment out lines 609-610
> from sbp2.c.

Sounds like the nodemgr is giving that ud a UNIT_DIRECTORY_HAS_LUN_DIRECTORY
flag, but that it isn't processing that lun directory correctly. See if
you can track it down in nodemgr.c.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



