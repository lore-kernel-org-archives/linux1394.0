From: Ben Collins <bcollins@debian.org>
Subject: Re: This bug appears under 2.6.0-test8 as well
Message-ID: <20031028150124.GC7904@phunnypharm.org>
References: <20031018132741.GV866@phunnypharm.org> <20031018180741.69117.qmail@web40912.mail.yahoo.com> <20031018194617.GZ866@phunnypharm.org> <20031027201348.GH4511@matchmail.com> <20031027202131.GW7904@phunnypharm.org> <3F9E4FB3.6010706@basmevissen.nl>
Mime-Version: 1.0
In-Reply-To: <3F9E4FB3.6010706@basmevissen.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 08:08:29 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bas Mevissen <ml@basmevissen.nl>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 28, 2003 at 12:14:59PM +0100, Bas Mevissen wrote:
> Ben Collins wrote:
> 
> >
> ># cd /usr/src/linux-2.6.0-test9
> ># rm -rf drivers/ieee1394
> ># wget -o trunk.tar.gz 
> >http://www.linux1394.org/viewcvs/trunk/trunk.tar.gz?tarball=1
> ># tar zxf trunk.tar.gz 
> ># mv trunk drivers/ieee1394
> ># rm -f trunk.tar.gz
> >
> >It doesn't get any simpler than that.
> >
> 
> One step simpler would be when the version number is filled in in the 
> source files from the tarball. Last time I checked, there was nothing 
> filled in there.

That's because the viewcvs export doesn't do the keyword expansion.
You'll have to use an svn client to checkout the source if you want
that.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



