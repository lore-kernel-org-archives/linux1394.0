Subject: Re: Persistent devices using nodemgr with driver support
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <1076789037.3848.110.camel@dell.kberg.us>
References: <20040214144201.GB594@phunnypharm.org>
	 <1076789037.3848.110.camel@dell.kberg.us>
Message-Id: <1076860660.1803.2.camel@Wizard.knechthome.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 08:01:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Ben Collins <bcollins@debian.org>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sat, 2004-02-14 at 12:03, Steve Kinneberg wrote:

> 
> Would this limbo host be able to support more than 62 detached devices? 
> I think that it would have to support 62 times the number of physical
> hosts in the system.  Either that, or you would have to have one limbo
> host for each physical host.
> 

Unfortunately, no. The circuit design of the Phy does the bus
enumeration, and those circuits only count from 0-63. Beyond that I
don't believe you can every have more than 63 devices on a single bus.

- Mark




