Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <495DF776.4020003@s5r6.in-berlin.de>
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
	<1230884541.21144.376.camel@localhost.localdomain>
	<495DF776.4020003@s5r6.in-berlin.de>
Date: Sat, 03 Jan 2009 14:17:43 -0800
Message-Id: <1231021063.21144.449.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2009-01-02 at 12:16 +0100, Stefan Richter wrote:
> I haven't looked at libdc1394's /dev scanning code yet.  Do you have
> some requirements in this department which call for an ioctl addition?
> I brought up the question of a new ioctl to determine the maximum device
> speed; such a new ioctl could also be used to get some other readily
> available information out of the kernel like number of cards, topology
> maps, whatever...

libdc1394 just opens /dev/fw* and tries to read config ROMs for any
device that it can.  In this way, it needs write access only to those
devices which are cameras.

I think the new ioctl for getting device speed will be very useful to
have -- especially once libdc1394 starts doing bandwidth allocation with
juju.

I don't have any particular ideas for other pieces of data that might be
useful -- I have tried to keep libdc1394 as minimally dependent on the
specifics of firewire as possible, a decision that recently paid off
when I was able to add some USB support without requiring API changes.

-David




