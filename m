From: Ben Collins <bcollins@debian.org>
Subject: ViewCVS re-enabled, problem found
Message-ID: <20040227171415.GS4019@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 27 09:27:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The issue with viewcvs was that I had enscript markup enabled, but
didn't have the enscript binary installed. When execution of enscript
failed, viewcvs didn't cleanup after itself and left the repo in a
broken state.

I've installed enscript now, and things seem stable.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



