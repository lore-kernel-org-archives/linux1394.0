Subject: Re: Several bugs fixed for ieee1394
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040217182153.GG957@phunnypharm.org>
References: <20040214143135.GA594@phunnypharm.org>
	 <200402141609.i1EG8upW007926@einhorn.in-berlin.de>
	 <20040214161931.GA771@phunnypharm.org>
	 <1077042870.10078.6.camel@paragon.slim>
	 <20040217182153.GG957@phunnypharm.org>
Message-Id: <1077212821.9015.2.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 09:50:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2004-02-17 at 19:21, Ben Collins wrote:
> On Tue, Feb 17, 2004 at 07:34:30PM +0100, Jurgen Kramer wrote:
> > On Sat, 2004-02-14 at 17:19, Ben Collins wrote:
> > > On Sat, Feb 14, 2004 at 05:11:35PM +0100, Stefan Richter wrote:
> > > > On 14 Feb, Ben Collins wrote:
> > > > > On Sat, Feb 14, 2004 at 09:54:26AM +0100, Jurgen Kramer wrote:
> > > > >> I presume this fix is also in current SVN? I just tried current SVN (I
> > > > >> didn't work yesterday):
> > > > > 
> > > > > I'm going to need you to try and track this down. I can't even reproduce
> > > > > it (and I put three sbp2's devices on my bus at once).
> > > > 
> > > > ...and
> > > > >> On Thu, 2004-02-12 at 21:11, Ben Collins wrote:
> > > > >>> Linus has the fix, so I expect to see it in bk soon.
> > > > 
> > > > I.e. the fix is outside of drivers/ieee1394/, isn't it? (IOW it
> > > > is not sufficient to update the linux1394.org sources alone.)
> > > 
> > > Yes, I missed that. You need the latest bk, or what for 2.6.3-rc4
> > 
> > I just tried 2.6.3-rc3-mm1 but it didn't solve the problems (reading the
> > changelog I expected that the fix was in). It seems that the fix didn't
> > make it into 2.6.3-rc4 either. Ben can you confirm that?
> 
> -rc4 has the bus_for_each_dev() fix. So if your problem still exists,
> then it's something else.
It must be. I tried 2.6.3 final and 2.6.3 final with r1136, both to no
avail. I'll have to put in some debug code again.

Jurgen




