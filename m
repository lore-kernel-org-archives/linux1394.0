Message-ID: <3F7B4887.4000805@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Deprecating speed map
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  1 14:36:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

Another thing I'ld like to discuss, in relation to the incremental bus 
scan algorithm, is deprecating the speed map.  When I say speed map, I 
specifically mean the address range from 0xfffff0002000 to 
0xfffff0003000, where remote nodes can lookup max phy speed between any 
two nodes.  Internally, we will of course still need the ability to 
compute the max speed we can use to send packets to a destination node.

The 1394a-2000 amendment to the standard obsoletes the speed map 
(section 10.24), since with the introduction of the link_spd field in 
the bus info block, the information in the speed map could be invalid.

With the incremental bus scan in place, I want to use the topology graph 
to calculate the speed map, and the build_speed_map() function in 
ieee1394_core.c will have to go.  When the speed map calculation is 
based on the topology graph structure, we can better support the 
link_spd parameter, since we only need to read it on the initial device 
probe.  Likewise, the topology graph better supports proper 1394b speed 
calculation, where you have to send phy remote access packets to read 
out port speeds for a remote phy.  The port speeds can be stored in the 
topology graph structure, so we also only need to read them on the 
initial device probe.

It is possible to calculate all the max speeds with the topology map 
code, but I'ld rather not support it. I don't think the speed map is 
used much (I haven't seen any device access it), but we could register 
an address handler for the speed_map that just returns S100, so we don't 
break old applications that need this. Besides, the speed map takes up 
4kb of memory that could be set free, recycled or donated to charity.

Thoughts?

Kristian




