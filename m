From: Ben Collins <bcollins@debian.org>
Subject: WARNING: Committing config-rom to trunk
Message-ID: <20040201130915.GL868@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 05:18:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I say "WARNING" because it is currently broken. Not in the sense that it
will break crash, but in the sense that something is not scanning
unit-dir's, so things like SBP-2 wont work.

I really want to get this stuff merged, and I fear that putting it in a
branch will only serve to prolong that happening. I'm hoping that by
putting it into trunk, people will step up and fix things.

There's lots of cleanups involved compared to the config-rom branch,
mainly in the nodemgr and highlevel.

Stephen, one thing I'd like to see about is a flag to csr1212_parse_csr
(maybe something in the csr struct) to force it to do quad-at-a-time
reads of the config rom bus info block instead of causing long delays by
trying to do the full read. I've never seen it work (except on local
host reads, which is fast anyway).

So get to testing and hacking :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



