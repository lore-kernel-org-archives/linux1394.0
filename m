From: Ben Collins <bcollins@debian.org>
Subject: Working Logical_Unit_Number support
Message-ID: <20030513144718.GV433@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 13 08:25:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: ddennedy@linux1394.org

Our LUN support in SBP-2 was limited to Logical_Unit_Directory entries.
I've added support for multiple Logical_Unit_Number immediates (we
already supported one entry). These can be in unit-directories or
logical-unit-directories.

The person who asked me to add this has tested it, and found it to be
working for a 4 LUN device (Oxford 911 based).

Dan, could you update the website to reflect this about SBP-2? Trunk and
2.4 branch are both updated.

Enjoy.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



