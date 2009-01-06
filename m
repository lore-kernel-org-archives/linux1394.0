Message-ID: <20090106001004.32617.qmail@stuge.se>
Date: Tue, 6 Jan 2009 01:10:04 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
	<1230884541.21144.376.camel@localhost.localdomain>
	<495DF776.4020003@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <495DF776.4020003@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
..
> a new ioctl could also be used to get some other readily available
> information out of the kernel like number of cards, topology maps,
> whatever...

USB already tried this and moved from ioctl to sysfs. I think sysfs
is the better way.


//Peter



