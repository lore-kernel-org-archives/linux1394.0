Message-ID: <403E2045.2050507@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: problem with 1394b nodes
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 08:48:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

I did some experiments with 1394b nodes offering one S200 and two S400 
ports.
As demanded by 1394b these nodes report 3 as speed code (phy speed) in 
their self id packets. According to 1394b this means: "Speed 
capabilities reported in PHY port registers".

The Linux 1394 driver, especially build_speed_map in ieee_1394_core 
handles this like any other speed code: higher speed code means higher 
phy speed. This interpretation is only true, if the node reporting 3 as 
speed code supports S800.

Therefore if I send for instance a read request from one S400 node to 
another and I have the S200 port of that 1394b node between them, my 
node will (according to its local speed map) send and S400 packet to the 
other node, which will never arrive.

I am not sure, what a really clean solution to this problem in a 1394b 
network would be. The speed map (as part of CSR) is oboleted since 
1394a, but anyway, even if the speed map is not provided to other nodes, 
each node will have to create an equivalent data structure to find out, 
how fast it could communicate with each other node.
In 1394-1995 and 1394a-2000 it was possible to get this information from 
the selfid packets *). I searched 1394b for a proper solution, but the 
only way I found to find out the speed of a link, was to read the 
corresponding phy registers.
Therefore I see only two solutions to this problem:

1) We could treat all nodes reporting 3 as phy speed in the selfid 
packets as S100 nodes (worst case). This means replacing the line
                         speedcap[n] = sid->speed;
in ieee1394_core.c (in function build_speed_map) with
                         speedcap[n] = ((sid->speed == 3)?0:sid->speed);
The major drawback of this solution is, that all 1394b devices would be 
treated as S100 nodes. Therefore higher capabilities as S200, S400, 
S800... would not be used.
So this is no good solution, but a quick hack, which would Linux1394 
make work in a network with 1394b nodes (slower than S800).

2) We could read the corresponding phy registers. For that purpose we 
have to send remote access phy packets (actually it would be sufficient, 
if only one node on the bus sends those packets) and the nodes will send 
remote reply phy packets reporting the content of the queried register. 
This information must then be used when generating the speed map. We 
would also need a small adaptation in the lowlevel drivers to make them 
report phy packet to the higher layers (this can easily be implemented 
in the ohci1394 driver, I am not yet sure about the pcilynx driver).
The major drawback of this solution is, that it will generate additional 
traffic after each bus reset.

If someone knows a better solution, please let me know.


I have another solution, which unfortunately only works for sending 
response packets. When sending a response packet, we could (instead of 
consulting the local speed map) use the same speed, which was used in 
the request packet. Maybe this would be cleaner anyway. However, this 
would also require a small adaptation of the lowlevel drivers. They 
would have to report the speed code to hpsb_packet_received. But this 
could very easily be implemented in both lowlevl drivers.


BTW one last comment about the speed map: Since the speed map was 
obsoleted in 1394a, we should consider eventually removing it from csr.c 
(accessing it should result in an address error). However, in that case 
we would have to provide an interface to raw1394 to provide the 
equivalent information to user space programs in some other way.

comments please!

Manfred

*) This is not completely true. According to 1394a the link_spd field of 
the bus info block should be examined to find out the link speed of the 
node (which might be less then the phy speed). When accessing a node at 
most the link speed might be used; if the node is only used as repeater, 
then the phy speed matters.




