From: Ben Collins <bcollins@debian.org>
Subject: Getting ready to upgrade Subversion on main repo
Message-ID: <20030616164932.GY542@hopper.phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 10:56:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The main repo will be upgraded to 0.24.1 today. Several reasons for
this. One is that the protocol used by svnserve appears to be much
faster in 0.24, due to some cleanups that make it better over high
latency connections. Second is that I want to recompile using
bdb-4.0.14.  I've noticed a lot of lockups using bdb-4.1.25.

This means that, yet again, all users of the repo (including developers)
will need to get 0.24 clients. I've places some new static clients at
http://www.phunnypharm.org/pub/svn/clients/linux/.

Good news is that the SVN folks say that the ra_svn protocol should
stabalize with 0.24, and not require us to upgrade on every new version.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



