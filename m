From: Ben Collins <bcollins@debian.org>
Subject: Re: protocol driver (dis)association via sysfs
Message-ID: <20040117145742.GD611@phunnypharm.org>
References: <200401132307.i0DN7Dr4007584@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200401132307.i0DN7Dr4007584@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 17 08:00:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> Excuse me if I'm talking rubbish here. Also don't expect a patch
> from me implementing these features anytime soon. :-)

This all sounds good. I would think the only thing we would need is a
way to make a driver detach from a device. Probably just something like:

echo 1 > /sys/bus/ieee1394/devices/$unit/detach

That should suffice. This can be done in nodemgr for each unit-directory
that is claimed by a driver.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



