From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: Aliases are broken with ieee1394 modules
Message-ID: <20040531131334.GA11334@phunnypharm.org>
References: <20040531050158.46aa95a3.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040531050158.46aa95a3.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 06:52:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

> MODULE_ALIAS_CHARDEV(IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_VIDEO1394 * 16);
> 
> The bad result is that in /lib/modules/2.6.6/modules.alias the following 
> line appears:
> 
> alias char-major-171-1 * 16 video1394
> 
> I use gcc 3.3.2, if that matters. Similar problem exists with other 
> ieee1394 modules.

Never used aliasing myself. Always depended on hotplug to load modules.
I guess we need a way to make sure that IEEE1394_MINOR_BLOCK_VIDEO1394
is expanded, or maybe we should hardcode it (same for other modules).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



