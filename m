Subject: Re: Persistent devices using nodemgr with driver support
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <402F9CAB.4080901@bitplanet.net>
References: <20040214144201.GB594@phunnypharm.org>
	 <1076789037.3848.110.camel@dell.kberg.us>
	 <1076860660.1803.2.camel@Wizard.knechthome.com>
	 <402F9CAB.4080901@bitplanet.net>
Message-Id: <1076874978.2362.66.camel@Wizard.knechthome.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 12:00:01 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: , Ben Collins <bcollins@debian.org>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-02-15 at 08:22, Kristian Høgsberg wrote:
> Mark Knecht wrote:
> > On Sat, 2004-02-14 at 12:03, Steve Kinneberg wrote:
> > 
> >>Would this limbo host be able to support more than 62 detached devices? 
> >>I think that it would have to support 62 times the number of physical
> >>hosts in the system.  Either that, or you would have to have one limbo
> >>host for each physical host.
> > 
> > Unfortunately, no. The circuit design of the Phy does the bus
> > enumeration, and those circuits only count from 0-63. Beyond that I
> > don't believe you can every have more than 63 devices on a single bus.
> 
> The limbo host would be a software construction, a container for the 
> data structures that represent temporary unplugged devices.  It can hold 
> as many devices as you can fit in a linked list ;)
> 

Sorry...I think I was totally misunderstanding the conversation here.
Certainly, if you're trying to keep track of all devices that have ever
been attached to the system, then that list can be as large as you want
it to be. I agree that from an earlier email, if a device is attached,
disconnected and then reattached, you can make mount points resume in
some way that doesn't look like you have to recreate them all over
again. (I.e. more consistent, I guess. However, and this is where I'm
most certainly missing the real point, if this 'detached' device device
was physically attached to another system, changed in some way (as in a
hard drive being reformatted or just directories moving around) I don't
see what is supposed to happen when this limboed device becomes active
again.

I think I'm just not clear what you all are trying to accomplish. What's
the real problem you're trying to solve?




