Subject: Re: Several bugs fixed for ieee1394
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040214143135.GA594@phunnypharm.org>
References: <20040212201139.GC716@phunnypharm.org>
	 <1076748865.9801.1.camel@paragon.slim>
	 <20040214143135.GA594@phunnypharm.org>
Message-Id: <1076773189.11266.2.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 07:39:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2004-02-14 at 15:31, Ben Collins wrote:
> On Sat, Feb 14, 2004 at 09:54:26AM +0100, Jurgen Kramer wrote:
> > On Thu, 2004-02-12 at 21:11, Ben Collins wrote:
> > > A problem with bus_for_each_dev() and how nodemgr.c was using it ended
> > > up causing us quite a few problems. The bus_for_each_dev() function was
> > > not handling it well when being passed a starting device, and things got
> > > kind of screwy.
> > > 
> > > This fixes the recent "Badness in kobject_get" problems, aswell as
> > > problems with multiple SBP-2 devices, and also SBP-2 devices that had
> > > LUN directories.
> > > 
> > > Linus has the fix, so I expect to see it in bk soon.
> > 
> > Ben,
> > 
> > I presume this fix is also in current SVN? I just tried current SVN (I
> > didn't work yesterday):
> 
> I'm going to need you to try and track this down. I can't even reproduce
> it (and I put three sbp2's devices on my bus at once).

This could of course be specific to my FW-IDE enclosure. Maybe it's
configROM is non-standard/buggy? But then again it did work normally
with older versions of the linux 1394 drivers. If I can be of any
assistance...

Jurgen





