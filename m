From: Ben Collins <bcollins@debian.org>
Subject: Ok to break 2.4.x compat in trunk
Message-ID: <20021223192928.GA28606@hopper.phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 11:31:08 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm declaring it ok to break 2.4.x compatibility in trunk now.

I want to start moving to some 2.5.x specific things like entire device
layer. Most of this will be a real pain to support compatibility with
2.4.x and will also add complexity that can only breed bugs.

Since we have a 2.4.x branch, we'll stick with that, and diverge trunk
to be 2.5.x only.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



