From: Ben Collins <bcollins@debian.org>
Subject: Re: Several bugs fixed for ieee1394
Message-ID: <20040217182153.GG957@phunnypharm.org>
References: <20040214143135.GA594@phunnypharm.org> <200402141609.i1EG8upW007926@einhorn.in-berlin.de> <20040214161931.GA771@phunnypharm.org> <1077042870.10078.6.camel@paragon.slim>
Mime-Version: 1.0
In-Reply-To: <1077042870.10078.6.camel@paragon.slim>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 10:41:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jurgen Kramer <gtm.kramer@inter.nl.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Feb 17, 2004 at 07:34:30PM +0100, Jurgen Kramer wrote:
> On Sat, 2004-02-14 at 17:19, Ben Collins wrote:
> > On Sat, Feb 14, 2004 at 05:11:35PM +0100, Stefan Richter wrote:
> > > On 14 Feb, Ben Collins wrote:
> > > > On Sat, Feb 14, 2004 at 09:54:26AM +0100, Jurgen Kramer wrote:
> > > >> I presume this fix is also in current SVN? I just tried current SVN (I
> > > >> didn't work yesterday):
> > > > 
> > > > I'm going to need you to try and track this down. I can't even reproduce
> > > > it (and I put three sbp2's devices on my bus at once).
> > > 
> > > ...and
> > > >> On Thu, 2004-02-12 at 21:11, Ben Collins wrote:
> > > >>> Linus has the fix, so I expect to see it in bk soon.
> > > 
> > > I.e. the fix is outside of drivers/ieee1394/, isn't it? (IOW it
> > > is not sufficient to update the linux1394.org sources alone.)
> > 
> > Yes, I missed that. You need the latest bk, or what for 2.6.3-rc4
> 
> I just tried 2.6.3-rc3-mm1 but it didn't solve the problems (reading the
> changelog I expected that the fix was in). It seems that the fix didn't
> make it into 2.6.3-rc4 either. Ben can you confirm that?

-rc4 has the bus_for_each_dev() fix. So if your problem still exists,
then it's something else.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



