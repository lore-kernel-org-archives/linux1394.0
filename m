From: Ben Collins <bcollins@debian.org>
Subject: Re: Firewire
Message-ID: <20030725154715.GH1512@phunnypharm.org>
References: <1059095616.1897.34.camel@torrey.et.myrio.com> <20030725012723.GF23196@ruvolo.net> <20030725012908.GT1512@phunnypharm.org> <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725155355.GJ23196@ruvolo.net>
Mime-Version: 1.0
In-Reply-To: <20030725155355.GJ23196@ruvolo.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 09:00:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sam Bromley <sbromley@cogeco.ca>, Torrey Hoffman <thoffman@arnor.net>, gaxt <gaxt@rogers.com>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

On Fri, Jul 25, 2003 at 08:53:55AM -0700, Chris Ruvolo wrote:
> On Fri, Jul 25, 2003 at 10:29:26AM -0400, Ben Collins wrote:
> > Yeah. Which is usually the case for a successful ack packet. Something
> > is clearing the list of pending packets, but I'm not sure what. Please
> > revert the patches thus far and apply this patch. It should tell us
> > where pending_packets is getting changed.
> > 
> > My best guess right now is that abort_timedouts is killing packets from
> > the pending list too quickly. We'll cross that bridge when we see the
> > results here.
> 
> Interesting.  I think you forgot the patch.  I'm guessing that this is what
> it would have looked like.  Output follows.

That's exactly what it looked like, and the info is exactly what I
thought would be produced. Could you tell me the value for HZ on your
system? Also try the patch I sent just prior to this email.


Thanks, your testing is very helpful.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



