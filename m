Message-ID: <52EC0C79.9010507@ladisch.de>
Date: Fri, 31 Jan 2014 21:50:01 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
References: <20140131183504.GC3312@redhat.com>
In-Reply-To: <20140131183504.GC3312@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> on a machine here with a LSI FW322/323 chip, firewire_ohci sometimes (~20% of
> the time or so) fails to probe successfully because it fails to read phy reg 4.

I got a few of these messages for my LSI FW643e; sometimes when unloading
firewire-ohci.

> I've tested that this allows firewire_ohci to always probe succesfully
> on the problematic machine I have here.  It also did not cause a
> regression on a machine with a
> "Texas Instruments XIO2200A IEEE-1394a-2000 Controller (PHY/Link) (rev 01)"
> but I have not yet tested it on other chips.

None of my TI/VIA/Ricoh controllers have this problem.


Regards,
Clemens



