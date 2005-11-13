Message-ID: <4377E7B1.2030202@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de> <43767A69.6020304@ict.tuwien.ac.at> <4377888F.30502@s5r6.in-berlin.de> <4377C3DB.8020403@ict.tuwien.ac.at>
In-Reply-To: <4377C3DB.8020403@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 17:29:27 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>

Manfred Weihs wrote:
> Stefan Richter schrieb:
>>The other speed map entries, i.e. [remote node A, remote node B] would
>>require more effort to adjust. Then we would really have to read the bus
>>info blocks of all 1394 nodes at S100 _and_ we would have to read PHY
>>port registers of all 1394b nodes.
> 
> I only had a very short look at your patch, but if I understood it
> correctly, it is even a bit worse: You try all possible speeds beginning
> at S100. So for a S800 node you send a S100 read request, a S200 read
> request, a S400 read request and a S800 read request.

No, this is only done if the initial guess was wrong. I still assume at 
first (in ieee1394_core, interrupt context), that 0x3 in a selfID means 
S800. (If support for S1600 or S3200 should be desired, S1600 or S3200 
has to be assumed for 0x3 in selfID.) So nodemgr treats S800 nodes from 
the beginning as S800 nodes.

> So just reading
> the link speed from the bus info block at S100 would be for sure less
> traffic and less delay.
> 
> The problem with reading the phy port registers is: For efficiency not
> every node should send the requests to all beta nodes. If it gets the
> response (which is always broadcast, not addressed to a specific node),
> it should handle it and use that information in its internal data
> structures.

In order to read the bus info block at S100, we would need to either 
temporarily overwrite the according speed map entry with S100, or to add 
extra functions in parallel to hpsb_read/ hpsb_send_packet.

And in order to receive remote access packets (i.e. in order to read phy 
port registers), we would need to pass such packets up to the ieee1394 core.

All of this is not extremely complicated, but it adds up to a fair 
amount of additional code --- for quite rare hardware. That is what I 
find ugly about that approach.

> So the difficulty is find a good algorithm to make sure that
>  all nodes are probed, but not too many requests are sent.

For all hops between any two 1394b nodes, one of the involved two phy 
ports has to be inquired. Ideally the port which is nearer to the local 
node.

And of course the bus info block of all nodes with active link has to be 
read.

> Ideally one
> node should send the requests to all beta nodes, and all nodes should
> handle the responses. So which node is responsible to send the requests?
> I did not find an answer to this question in the standard.

I wonder why they didn't move the SPEED_MAP CSRs on into 1394a and 
1394b, adding provosions for those two classes of hardware there. If 
they had kept the SPEED_MAP as to be implemented mandatorily in bus 
manager capable nodes, some of the questions would have been answered. 
(Remaining questions: How long after a bus reset becomes such a speed 
map valid --- could take a while ---, and what if there is no bus 
manager...)

> But anyway. Since I have no resources/time to implement or test anything
> right now, I will be happy with whatever you implement ;-)

Once we have gap count optimization implemented (it's about time), my 
few extra quadlet reads for speed probing don't hurt at all anymore.

The only remaining drawbacks of my probing approach would be:
  - no information about possible speeds between two _remote_ nodes won,
  - depends on nodemgr.

[...]
>>By the way, SPEED_MAP CSR entries >S400 were never standardized.
>>Nevertheless Linux puts S800 entries in there at the moment.
> 
> I would say it in another way: Linux puts 3 in there and misinterprets
> it as S800, although it really only tells that it is a beta node.

Not 100% exact. There are really no other values for SPEED_MAP entries 
standardized besides S100, S200, S400.

0x3, if occurring in SPEED_MAP, is a reserved value without any 
standardized meaning.

0x3, if occurring in a self ID packet, means "1394b compliant PHY" and 
"speed capabilities reported in PHY registers".
-- 
Stefan Richter
-=====-=-=-= =-== -===-
http://arcgraph.de/sr/



