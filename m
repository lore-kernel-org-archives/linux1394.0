From: Ben Collins <bcollins@debian.org>
Subject: Re: trunk drivers freeze during/after init
Message-ID: <20040229032652.GC11537@phunnypharm.org>
References: <20040228220121.GA11537@phunnypharm.org> <200402290008.i1T08BYA031596@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402290008.i1T08BYA031596@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 19:42:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

How about this, in the kmem_cache_create, change the SLAB_HWCACHE_ALIGN
to 0, and see if that fixes it for you.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



