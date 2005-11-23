Message-ID: <438569D1.2050702@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Controlling power to IEEE1394 devices?
References: <4383962B.9040209@gentoo.org> <4384D800.7090505@s5r6.in-berlin.de> <4384E500.10605@gentoo.org>
In-Reply-To: <4384E500.10605@gentoo.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 23 23:22:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Daniel Drake <dsd@gentoo.org>

Daniel Drake wrote:
> Stefan Richter wrote:
>> IEEE 1394a specifies PHY packets which allow to suspend and resume
>> the physical interfaces of remote nodes.
...
> Any hints on those phyid and port 
> fields? I can see phyid's 0 and 1 mentioned in the ohci1394 debug 
> output, but I'm not sure what port is referring to.

The phy_ID field in the disable port command packet is the phy_ID of 
that one of the target (i.e. of the camera). The same field in the 
resume packet is the phy_ID of the sender (i.e. of the PC). The PHY IDs 
are configured dynamically each time a node joins or leaves a bus. PHY 
IDs are counted from 0 upwards. The most intuitive way to check PHY IDs 
is with gscanbus.

The port number is also counted from 0 upwards on each PHY. Perhaps you 
need to suspend only the port that is connected with the bus, or perhaps 
you need to suspend all ports. Again, gscanbus is the easiest way to 
check port numbers. Gscanbus reads that info from the local node's 
topology map CSRs which contain self IDs of all nodes. Self ID packets 
are broadcast from each node after a bus reset and captured by the OHCI 
chip and ieee1394 driver. They contain information about present PHYs, 
among it some about a PHY's ports.

As soon as you suspend the port of the camera's PHY which is connected 
to the bus, the camera will vanish from the bus (if it has a fully 1394a 
compliant PHY). It will reappear after broadcast of a resume packet.

Again, it is unclear what effect this will have on the camera. At least 
the camera will loose (and regain) the connection to the bus, similar to 
as if you unplugged (and replugged) the cable.

> I assume the resume packet is more of a global wake-up since it has no 
> destination field and is broadcasted..?

Yes, it is global and undirected. It has to be because suspended PHYs 
cannot be addressed. They are basically invisible, except that PHY port 
status of connected and active PHYs gives hints about possibly connected 
but suspended PHYs.
-- 
Stefan Richter
-=====-=-=-= =-== ==---
http://arcgraph.de/sr/



