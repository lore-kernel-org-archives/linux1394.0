Subject: eth1394 updates
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1054232809.19128.44.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 29 11:27:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

There are 2 new changes to the eth1394 driver: 

1.  Broadcast packets are now supported (for the most part).  There is a
data corruption problem that I've seen with broadcast packets that get
fragmented.  This is under investigation (its reproducible on one
machine and not another).  I suspect that its related to how I insert
the packet header information for fragmented packets. 

2.  eth1394 now uses the EUI for the hardware address rather than the
node ID.  Some information is still referenced by its node ID since
requisite ConfigROM support has not been added yet.  As a result, ARP
packets are still needed after a bus reset to re-establish communication
with a remote node. 

There have also been some tidying of the code in places as well.  I've
committed the code as it currently stands since existing functionality
is unaltered and maybe someone else can help me spot the problem with
fragmented broadcast packets or come up with a solution that avoids
copying the entire datagram and doesn't require a change to the core API
to allow non-contiguous memory for the packet data.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




