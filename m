Message-ID: <402F9CAB.4080901@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Persistent devices using nodemgr with driver support
References: <20040214144201.GB594@phunnypharm.org>	 <1076789037.3848.110.camel@dell.kberg.us> <1076860660.1803.2.camel@Wizard.knechthome.com>
In-Reply-To: <1076860660.1803.2.camel@Wizard.knechthome.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 08:26:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: , Ben Collins <bcollins@debian.org>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Mark Knecht wrote:
> On Sat, 2004-02-14 at 12:03, Steve Kinneberg wrote:
> 
>>Would this limbo host be able to support more than 62 detached devices? 
>>I think that it would have to support 62 times the number of physical
>>hosts in the system.  Either that, or you would have to have one limbo
>>host for each physical host.
> 
> Unfortunately, no. The circuit design of the Phy does the bus
> enumeration, and those circuits only count from 0-63. Beyond that I
> don't believe you can every have more than 63 devices on a single bus.

The limbo host would be a software construction, a container for the 
data structures that represent temporary unplugged devices.  It can hold 
as many devices as you can fit in a linked list ;)

Kristian



