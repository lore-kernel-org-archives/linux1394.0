Message-ID: <403E50AD.4090506@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: problem with 1394b nodes
References: <403E2045.2050507@ict.tuwien.ac.at>
In-Reply-To: <403E2045.2050507@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 12:12:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hi Manfred,

Manfred Weihs wrote:

> I did some experiments with 1394b nodes offering one S200 and two 
> S400 ports. As demanded by 1394b these nodes report 3 as speed code 
> (phy speed) in their self id packets. According to 1394b this means: 
> "Speed capabilities reported in PHY port registers".
> 
> The Linux 1394 driver, especially build_speed_map in ieee_1394_core 
> handles this like any other speed code: higher speed code means 
> higher phy speed. This interpretation is only true, if the node 
> reporting 3 as speed code supports S800.

Yup, thats the current state of 1394b support: S800 works 'by chance',
b-nodes supporting only S400 and below can not be used with the current
Linux drivers.

> Therefore if I send for instance a read request from one S400 node to
>  another and I have the S200 port of that 1394b node between them, my
>  node will (according to its local speed map) send and S400 packet to
>  the other node, which will never arrive.
> 
> I am not sure, what a really clean solution to this problem in a 
> 1394b network would be. The speed map (as part of CSR) is oboleted 
> since 1394a, but anyway, even if the speed map is not provided to 
> other nodes, each node will have to create an equivalent data 
> structure to find out, how fast it could communicate with each other 
> node. In 1394-1995 and 1394a-2000 it was possible to get this 
> information from the selfid packets *). I searched 1394b for a proper
>  solution, but the only way I found to find out the speed of a link, 
> was to read the corresponding phy registers. Therefore I see only two
> solutions to this problem:
> 
> 1) We could treat all nodes reporting 3 as phy speed in the selfid 
> packets as S100 nodes (worst case). This means replacing the line 
> speedcap[n] = sid->speed; in ieee1394_core.c (in function 
> build_speed_map) with speedcap[n] = ((sid->speed == 3)?0:sid->speed);
>  The major drawback of this solution is, that all 1394b devices would
>  be treated as S100 nodes. Therefore higher capabilities as S200, 
> S400, S800... would not be used. So this is no good solution, but a 
> quick hack, which would Linux1394 make work in a network with 1394b 
> nodes (slower than S800).

Sure, as a short term solution this could work, but I dont think a short
term solution is worthwhile, considering that most 1394b devices
available today are S800.  I know about the 1394b UTP-5 and GOF medias
that 1394b introduces, but those PHYs aren't widely available now, so
there's no rush to make it work.

> 2) We could read the corresponding phy registers. For that purpose we
>  have to send remote access phy packets (actually it would be 
> sufficient, if only one node on the bus sends those packets) and the 
> nodes will send remote reply phy packets reporting the content of the
> queried register. This information must then be used when generating
> the speed map. We would also need a small adaptation in the lowlevel
> drivers to make them report phy packet to the higher layers (this can
> easily be implemented in the ohci1394 driver, I am not yet sure about
> the pcilynx driver). The major drawback of this solution is, that it
> will generate additional traffic after each bus reset.

Alternatively you could send packets and lower the speed until you get
an ACK.  This too is an ugly solution, and reading the remote PHY
registers is also the right solution in my view.

> If someone knows a better solution, please let me know.

I'm working on the incr-bus-scan branch (not currently, though) in svn,
which allows us to track bus topology across bus resets.  This can be
used to discover changes in node IDs after bus resets so we don't need
to read bus info blocks from all devices after bus resets.  Likewise, we
can keep info about port speeds so we dont need to read this on every
bus resets.  Only when a new node is plugged in do we read the bus info
block, config rom and PHY port registers.  I was planning to do this
after getting the basic topology code integrated, but this has lingered
for a while now :-/

> I have another solution, which unfortunately only works for sending 
> response packets. When sending a response packet, we could (instead 
> of consulting the local speed map) use the same speed, which was used
>  in the request packet. Maybe this would be cleaner anyway. However, 
> this would also require a small adaptation of the lowlevel drivers. 
> They would have to report the speed code to hpsb_packet_received. But
> this could very easily be implemented in both lowlevl drivers.

Yes this is an elegant, simple solution, but as you say it's only good
for responding.  It is a suitable strategy for a simple device, such as
an IIDC camera, where the PC is expected to initiate all traffic.  For a
PC stack, however it's not good enough.

> BTW one last comment about the speed map: Since the speed map was 
> obsoleted in 1394a, we should consider eventually removing it from 
> csr.c (accessing it should result in an address error). However, in 
> that case we would have to provide an interface to raw1394 to provide
>  the equivalent information to user space programs in some other way.

Yes, the SPEED_MAP should go and raw1394 should provide to the kernel
internal speed map.  Within the kernel we dont need a 63x63 table
anymore, we just need something like

     hpsb_get_max_speed(host, node_id, generation)

which looks it up in an array indexed by node ID.  Then raw1394 should
expose that functionality to userspace.

> comments please!
> 
> Manfred
> 
> *) This is not completely true. According to 1394a the link_spd field
>  of the bus info block should be examined to find out the link speed 
> of the node (which might be less then the phy speed). When accessing 
> a node at most the link speed might be used; if the node is only used
> as repeater, then the phy speed matters.

Right, we don't support that either ;)

Kristian





