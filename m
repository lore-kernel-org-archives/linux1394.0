Subject: Re: Persistent devices using nodemgr with driver support
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <402F9CAB.4080901@bitplanet.net>
References: <20040214144201.GB594@phunnypharm.org>
	 <1076789037.3848.110.camel@dell.kberg.us>
	 <1076860660.1803.2.camel@Wizard.knechthome.com>
	 <402F9CAB.4080901@bitplanet.net>
Message-Id: <1076865106.3848.449.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 09:15:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Mark Knecht <markknecht@comcast.net>, Ben Collins <bcollins@debian.org>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-02-15 at 08:22, Kristian H��gsberg wrote:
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

Hmmm.  I guess I was imagining from Ben's description that the limbo
host would be implemented as a kind of virtual host.  If it were to be
implemented that way, then it too would be limited to 63 total nodes
(one node being itself).  As the number of devices in limbo exceeds 62,
another limbo host would need to be created.

I'm concerned that handling nodes in limbo in a special manner would
clutter the nodemgr code with a bunch of special cases.  By making the
limbo host a virtual host and adding some device migration code, the
limbo host code could use the already established API to present the
devices to the higher level drivers and sysfs.  Personally, I think that
would be an easier, less intrusive route.

Steve






