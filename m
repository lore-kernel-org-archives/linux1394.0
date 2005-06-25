From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
Message-ID: <20050625215355.GH30169@phunnypharm.org>
References: <200506252004.j5PK4CMV007010@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200506252004.j5PK4CMV007010@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:55:37 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jun 25, 2005 at 10:04:08PM +0200, Stefan Richter wrote:
> According to 1394a section 8.3.2.5.4, 1394-1995 devices show always
> a ROM generation of 0. Nodemgr mistakes that for a ROM that did not
> change upon last bus reset. Nodemgr should re-probe a device if
> busopt.generation == 0.

What do other devices show? I forget, is it always >0? If it's not, then
the whole check becomes pointless.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



