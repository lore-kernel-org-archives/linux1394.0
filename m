From: Ben Collins <bcollins@debian.org>
Subject: Re: OXFW 911 Dual IDE problem
Message-ID: <20040828132744.GA31541@phunnypharm.org>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de> <1093092764.7775.10.camel@localhost> <1093115156.7714.69.camel@localhost> <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost> <1093474942.10287.5.camel@localhost> <1093659871.2704.28.camel@dell> <39A7C262-F8D7-11D8-AAA4-00039303BE58@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <39A7C262-F8D7-11D8-AAA4-00039303BE58@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 28 08:18:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andreas Klauer <Andreas.Klauer@metamorpher.de>, Patric <pakar@imperialnet.org>, Steve Kinneberg <kberg@pobox.com>

On Sat, Aug 28, 2004 at 11:47:07AM +0200, Stefan Richter wrote:
> On Aug 28, Steve Kinneberg wrote:
> >The ConfigROM dump posted by Adreas has a single unit directory that
> >contains information for both drives.  That unit directory has 2
> >Dependent Info (key id 0x14) [...]
> ...as opposed to separate unit directories for each physical unit.
> 
> When multi-unit support was added to sbp2 in the kernel 2.4 days,
> there were two development steps, supporting two different types
> of multi-unit config ROMs at last. Is one of the two types broken
> in the 2.6 drivers, or do we see a third type here?

I believe one of the two types is broken, but I have yet to find the time
to fix it. Most likely the code in question is in sbp2, in the probe
callbacks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



