Message-ID: <4962AE6E.4090403@s5r6.in-berlin.de>
Date: Tue, 06 Jan 2009 02:05:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev: ioctls needed for
	libraw1394's	raw1394_channel_modify and raw1394_bandwidth_modify?
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>	<1230884541.21144.376.camel@localhost.localdomain>	<495DF776.4020003@s5r6.in-berlin.de>
	<20090106001004.32617.qmail@stuge.se>
In-Reply-To: <20090106001004.32617.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
> ..
>> a new ioctl could also be used to get some other readily available
>> information out of the kernel like number of cards, topology maps,
>> whatever...
> 
> USB already tried this and moved from ioctl to sysfs. I think sysfs
> is the better way.

Right, sysfs as a plaintext based interface is typically preferable to a
binary interface like ioctl to get device configuration info out to
userspace.

But I think now that the particular issue of libraw1394 requiring access
the local node to enumerate ports can probably be fixed without any new
ioctl or new sysfs attributes.  Or at least I will give it a shot.

Regarding the export of maximum possible streaming speed to libdc1394,
that's also a typical job for sysfs; but an ioctl is more appropriate
because libdc1394 would use it in conjunction with the ioctl based
interfaces for camera control and iso receive setup.
-- 
Stefan Richter
-=====-==--= ---= --==-
http://arcgraph.de/sr/



