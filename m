From: Ben Collins <bcollins@debian.org>
Subject: Re: svn wedged?
Message-ID: <20050306152702.GA2945@internal>
References: <200503032245.j23MjHlW032279@einhorn.in-berlin.de> <20050304162344.GA28236@internal> <20050305180732.GG1111@conscoop.ottawa.on.ca> <20050305200206.GB29804@internal> <20050305222826.GJ1111@conscoop.ottawa.on.ca> <20050306142530.GC29804@internal> <20050306171030.GK1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050306171030.GK1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  6 23:01:21 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

It's correct. I email sunfish and get him to fix things. You should be
able to ping 206.246.247.150. You can also, in the meantime do:

svn://206.246.247.150/ieee1394/trunk

to get the repo.

On Sun, Mar 06, 2005 at 12:10:30PM -0500, Jody McIntyre wrote:
> On Sun, Mar 06, 2005 at 09:25:30AM -0500, Ben Collins wrote:
> 
> > > --- bristol.phunnypharm.org ping statistics ---
> > > 24 packets transmitted, 0 received, 100% packet loss, time 22997ms
> > 
> > What's the IP it's picking up? If it's 65.207.35.130, then it's taking
> > awhile for DNS to propogate to you. The server was placed in a colo over a
> > week ago (which should help server stability) and the IP, NS and DNS all
> > changed.
> 
> That's it.  There's definately something wrong with the DNS.
> ns1.phunnypharm.org doesn't respond at all (I get 65.207.35.130 for its
> IP) and sunfish.linuxis.net reports 65.207.35.130 for both
> ns1.phunnypharm.org and bristol.phunnypharm.org (which is a CNAME for
> svn.linux1394.org.)
> 
> The root entry for ns1.phunnypharm.org is 206.246.247.150.  If that's
> correct, then sunfish is misbehaving.  If not, the entry needs to be
> updated.
> 
> Jody
> 
> > 
> > -- 
> > Debian     - http://www.debian.org/
> > Linux 1394 - http://www.linux1394.org/
> > Subversion - http://subversion.tigris.org/
> > WatchGuard - http://www.watchguard.com/
> 
> -- 

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



