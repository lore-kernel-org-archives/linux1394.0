From: Ben Collins <bcollins@debian.org>
Subject: Re: Per host 1394 address space allocation
Message-ID: <20030926180116.GR31386@phunnypharm.org>
References: <1064523061.6656.9.camel@stevek.sncorp.intranet.com> <3F74686A.2040203@bitplanet.net> <1064595740.6656.61.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1064595740.6656.61.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 26 11:03:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Kristian H?gsberg <krh@bitplanet.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> > I'm not saying your per-host address allocation isn't needed, just that 
> > for this problem there may be a better solution.
> 
> That's a good point, however, I'd like to at least keep the descriptor
> leaf with the text "Linux 1394 - PCI-Lynx" for PCI-Lynx cards and "Linux
> 1394 - OHCI" for OHCI cards.  It would be possible to make them the same
> length by removing the chipset portion of the string if that's desired.
> 
> I kept the other PCI-Lynx stuff just to reduce unnecessary changes. 
> I'll go ahead and remove the module info directory in the config-rom-2.4
> pcilynx driver.

You could just do:

	"Linux 1394 - %s", host->driver->name

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



