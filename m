From: Ben Collins <bcollins@debian.org>
Subject: Re: oops in hpsbpkt_thread
Message-ID: <20040321140107.GX2255@phunnypharm.org>
References: <16477.34063.925279.380539@cargo.ozlabs.ibm.com>
Mime-Version: 1.0
In-Reply-To: <16477.34063.925279.380539@cargo.ozlabs.ibm.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 06:29:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Mackerras <paulus@samba.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Mar 21, 2004 at 11:05:35PM +1100, Paul Mackerras wrote:
> I am getting oopses in hpsbpkt_thread when accessing a hard disk via
> firewire.  The oops will usually happen within about 10 minutes if I
> rsync some large directory trees to the hard disk.  The oops occurs at
> line 1036 of drivers/ieee1394/ieee1394_core.c, which is the call to
> complete_routine.  In the cases I have investigated, complete_routine
> was 0x32, i.e. not NULL but not a valid pointer either.

Can you show me the full backtrace from the oops?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



