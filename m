From: Ben Collins <bcollins@debian.org>
Subject: Re: svn wedged?
Message-ID: <20050306142530.GC29804@internal>
References: <200503032245.j23MjHlW032279@einhorn.in-berlin.de> <20050304162344.GA28236@internal> <20050305180732.GG1111@conscoop.ottawa.on.ca> <20050305200206.GB29804@internal> <20050305222826.GJ1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050305222826.GJ1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 23:08:32 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Mar 05, 2005 at 05:28:26PM -0500, Jody McIntyre wrote:
> On Sat, Mar 05, 2005 at 03:02:06PM -0500, Ben Collins wrote:
> > The SVN repo is back up, and should be more stable now that it is using
> > fsfs instead of the ever locking bdb storage system.
> 
> I can't get there, but it's a network issue this time, so I'll try again
> tomorrow.
> 
> --- bristol.phunnypharm.org ping statistics ---
> 24 packets transmitted, 0 received, 100% packet loss, time 22997ms

What's the IP it's picking up? If it's 65.207.35.130, then it's taking
awhile for DNS to propogate to you. The server was placed in a colo over a
week ago (which should help server stability) and the IP, NS and DNS all
changed.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



