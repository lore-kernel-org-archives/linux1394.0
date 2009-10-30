Message-ID: <20091030003747.21383.qmail@stuge.se>
Date: Fri, 30 Oct 2009 01:37:47 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: BIOS Support for Firewire Drives
References: <1256837173.2722.1.camel@Lappy>
MIME-Version: 1.0
In-Reply-To: <1256837173.2722.1.camel@Lappy>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> Besides a Mac, any suggestions on hardware that supports booting
> from a Firewire drive?

Anything that coreboot[1] supports could use Linux in flash to boot
from fw.

I consider the ASUS M2V-MX SE to be the best supported mainboard at
the moment, but it's a little bit old and out of production. If you
can find one it's a good candidate. Get replacement flash chips from
http://bios-repair.co.uk/ for example. Go for the large MX DIP8
16Mbit parts so that Linux fits.


//Peter

[1] http://www.coreboot.org/Welcome_to_coreboot



