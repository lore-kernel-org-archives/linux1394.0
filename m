Subject: Re: Per host 1394 address space allocation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030926180116.GR31386@phunnypharm.org>
References: <1064523061.6656.9.camel@stevek.sncorp.intranet.com>
	 <3F74686A.2040203@bitplanet.net>
	 <1064595740.6656.61.camel@stevek.sncorp.intranet.com>
	 <20030926180116.GR31386@phunnypharm.org>
Message-Id: <1064600378.6656.75.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 26 11:40:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian H?gsberg <krh@bitplanet.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-09-26 at 11:01, Ben Collins wrote:
> > > I'm not saying your per-host address allocation isn't needed, just that 
> > > for this problem there may be a better solution.
> > 
> > That's a good point, however, I'd like to at least keep the descriptor
> > leaf with the text "Linux 1394 - PCI-Lynx" for PCI-Lynx cards and "Linux
> > 1394 - OHCI" for OHCI cards.  It would be possible to make them the same
> > length by removing the chipset portion of the string if that's desired.
> > 
> > I kept the other PCI-Lynx stuff just to reduce unnecessary changes. 
> > I'll go ahead and remove the module info directory in the config-rom-2.4
> > pcilynx driver.
> 
> You could just do:
> 
> 	"Linux 1394 - %s", host->driver->name

This doesn't prevent the descriptor leaf from being different lengths
for different hardware drivers in the ConfigROM image.  If you meant:

	"Linux 1394 - %-10.10s", host->driver->name

that would make a little more sense in that it forces the text to always
be a fixed size, truncating and padding as needed.

Or, are you jult talking about removing the csr1212 calls from the
low-level drivers altogether and let another module deal with it
generically, like csr.c?

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




