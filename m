From: Ben Collins <bcollins@debian.org>
Subject: Takers on converting dv/amdtp/video1394 to rawiso code?
Message-ID: <20040301041558.GJ1078@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 20:32:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Anyone using these drivers willing to make the changes to support the
rawiso code (iso.c) as opposed to directly accessing OHCI? This would
decouple these drivers from OHCI1394 and would make them more portable
for new adapters (or adapters on embedded systems).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



