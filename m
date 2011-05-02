Date: Mon, 2 May 2011 08:58:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Bug in recent ohci_set_config_rom implementations
Message-ID: <20110502085827.10496976@stein>
In-Reply-To: <4D4C5F77-AF9B-4C35-B2D4-ADB8BED3502F@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
	<33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
	<20110501234328.6699f111@stein>
	<4D4C5F77-AF9B-4C35-B2D4-ADB8BED3502F@mhlabs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 01 B.J. Buchalter wrote:
> Do you see anything wrong with my analysis? I don't think there
> is ever any more inconsistency than the original approach ever had.

I am talking about this unlikely but not impossible sequence:

	ohci_set_config_rom()
	bus reset
	bus_reset_tasklet()
	# all fine at this point
	bus reset
	ohci_set_config_rom()
	bus_reset_tasklet()
	# inconsistency from here on

I think the existing code as well as yours and mine has got this race.
The description is for OHCI 1.1 chips; OHCI 1.0 chips behave arguably
better in that sequence.  Plus, the inconsistency on OHCI 1.1 should end
after a period of about 2 seconds when the next bus reset is goinf to
happen.

Anyway.  Before we address everything that may theoretically happen (the
race above; -ENOMEM; special cases for OHCI 1.0...), a minimal patch that
only removes the -EBUSY condition without bigger reorganization would be
beneficial for release in 2.6.39 and backmerge to 2.6.38.y...2.6.36.y.
The rest can be taken on later on top of the minimal change.

Would you resubmit your patch with a changelog and signed off?
-- 
Stefan Richter
-=====-==-== -=-= ---=-
http://arcgraph.de/sr/



