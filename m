From: Ben Collins <bcollins@debian.org>
Subject: Re: ohci hotplug problem
Message-ID: <20031115141749.GT7904@phunnypharm.org>
References: <3FB638C1.5090509@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3FB638C1.5090509@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 06:55:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

> It seems, that the problem is fixed in trunk, because with linux 
> 2.6.0test9 I do not have this problem.

That's probably just a coincedence. The hotplug support in 2.6.0 comes
from the internal driver layer, which has it's own locking. Can you
add some debugging around the nodemgr's up/down calls for the serialize
lock to see if something is hanging? I suspect that's the case, and I'd
bet it wouldn't show up if you disabled the internal chip (IOW, it's one
of those rarely seen bugs that affects multiple nodemgr threads).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



