From: Ben Collins <bcollins@debian.org>
Subject: Re: Firewire
Message-ID: <20030725161803.GJ1512@phunnypharm.org>
References: <20030725012723.GF23196@ruvolo.net> <20030725012908.GT1512@phunnypharm.org> <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725154009.GF1512@phunnypharm.org> <20030725160706.GK23196@ruvolo.net>
Mime-Version: 1.0
In-Reply-To: <20030725160706.GK23196@ruvolo.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 09:31:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sam Bromley <sbromley@cogeco.ca>, Torrey Hoffman <thoffman@arnor.net>, gaxt <gaxt@rogers.com>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

On Fri, Jul 25, 2003 at 09:07:06AM -0700, Chris Ruvolo wrote:
> On Fri, Jul 25, 2003 at 11:40:09AM -0400, Ben Collins wrote:
> > Ok, so revert everything and try this patch.
> 
> FYI, I got this compile warning (but I don't think its relevant).  Full
> output from module load follows.

Ok, in ieee1394_core.c, when it does the "packet removed in
abort_timedouts" could you make it print the value of jiffies, expire
and packet->sendtime?

Thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



