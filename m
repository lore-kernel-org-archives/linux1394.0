From: Ben Collins <bcollins@debian.org>
Subject: Re: HDD not detected in kernel >=2.6.4
Message-ID: <20040602025832.GI11678@phunnypharm.org>
References: <200406012325.27531.Andreas.Klauer@metamorpher.de>
Mime-Version: 1.0
In-Reply-To: <200406012325.27531.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 20:39:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 01, 2004 at 11:25:27PM +0200, Andreas Klauer wrote:
> Hi,
> 
> I have an Oxford911 enclosure which holds two devices, 
> one HDD and one DVD recorder, as Master/Slave pair on
> a single IDE cable. In 2.6.2 and 2.6.3 both work fine.
> 
> However, in Linux 2.6.4 and up to 2.6.7-r2 (most recent
> SVN version of Linux1394 drivers), the HDD is no longer
> detected. The DVD recorder still works, though.

Sounds like the same problem I was looking at last week (was that you?).
Something changed in the way that the sbp2 device handles LUN's and it
is only seeing the second LUN (lun 1, not seeing lun 0).

I can try tracking this down, but someone else may get time before I do.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



