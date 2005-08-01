Message-ID: <42EE8C04.2060008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: topology map
References: <47f50d69a0498ebdb3873983ef7c6cc2@key.net>
In-Reply-To: <47f50d69a0498ebdb3873983ef7c6cc2@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  1 13:57:45 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Travis Griggs wrote:
> when I plug in a card with 4 ports on it, I find that there is 
> no "more" SelfID packet in there. I know the Linux drivers don't 
> implement the protocol that is responsible for the topology, but they 
> keep track of the topology nevertheless.

Well, it implements the topology_map registers but it does not claim
bus manager capability though and does not contend for bus manager
role (yet). Software should not expect the topology map in the CSRs
of a node that is not bus manager, but we know it's in Linux, has
ever been, and will ever be. :-)

> Is it possible that it's not 
> currently capable of putting the "more" SelfID packets in its topology 
> info? Trying to figure out why it's not there otherwise.

I have a 6-port repeater, and gscanbus reads all its port info just
fine from the local CSRs. Have a look at ieee1394_core.c, check_selfids()
and build_speed_map(). Extended selfIDs are supported there.

Maybe your 4-port card has actually a 3-port PHY. Check what chip is
on there.
-- 
Stefan Richter
-=====-=-=-= =--- ----=
http://arcgraph.de/sr/



