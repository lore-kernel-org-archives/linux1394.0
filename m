From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: gasp-666
Message-ID: <20021116051304.GE522@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1037324300.2506.3470.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 21:15:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

-                      attempt_root ? " and attempting to become root" : "");
-               set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
+                      (arg == 1 || attempt_root) ?
+                       " and attempting to become root" : "");
+               set_phy_reg_mask (ohci, 1, 0x40 | ((arg = 1 || attempt_root) ?
+                                                   0x80 : 0));


Bug in the "arg = 1" part. Fixing it in the branch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



