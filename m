From: Ben Collins <bcollins@debian.org>
Subject: Re: trunk drivers freeze during/after init
Message-ID: <20040228220121.GA11537@phunnypharm.org>
References: <20040228204227.GB3337@phunnypharm.org> <200402282059.i1SKxdMl020650@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402282059.i1SKxdMl020650@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 14:16:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Feb 28, 2004 at 10:02:14PM +0100, Stefan Richter wrote:
> > Are you sure that it isn't 1166 that works and 1167 that doesn't?
> 
> Yes, 1165 works (apart from another problem in nodemgr later;
> a segfault after a topology change) but 1166 definitively gets
> stuck obviously when the first packet is to be composed or sent.

Do you have preempt enabled or something? I've been using that code for
days with no problems.

Can you add pritnk's inside of hpsb_packet_ctor on enter and exit of
that function to see if it's stopping inside of it?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



