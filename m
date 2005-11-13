Message-ID: <4377C3DB.8020403@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de> <43767A69.6020304@ict.tuwien.ac.at> <4377888F.30502@s5r6.in-berlin.de>
In-Reply-To: <4377888F.30502@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 14:54:01 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter schrieb:
> The other speed map entries, i.e. [remote node A, remote node B] would
> require more effort to adjust. Then we would really have to read the bus
> info blocks of all 1394 nodes at S100 _and_ we would have to read PHY
> port registers of all 1394b nodes.

I only had a very short look at your patch, but if I understood it
correctly, it is even a bit worse: You try all possible speeds beginning
at S100. So for a S800 node you send a S100 read request, a S200 read
request, a S400 read request and a S800 read request. So just reading
the link speed from the bus info block at S100 would be for sure less
traffic and less delay.

The problem with reading the phy port registers is: For efficiency not
every node should send the requests to all beta nodes. If it gets the
response (which is always broadcast, not addressed to a specific node),
it should handle it and use that information in its internal data
structures. So the difficulty is find a good algorithm to make sure that
 all nodes are probed, but not too many requests are sent. Ideally one
node should send the requests to all beta nodes, and all nodes should
handle the responses. So which node is responsible to send the requests?
I did not find an answer to this question in the standard.

But anyway. Since I have no resources/time to implement or test anything
right now, I will be happy with whatever you implement ;-)

>> But I think, for sure it would be a good thing to have some function in
>> user space (libraw1394) which tell the maximum speed that could used for
>> communication with some node. So if the speed map does no more exist,
>> there should be a possibility to access the internal list.
> 
> 
> This would not be necessary (or even useful) for asynchronous
> communication since the ieee1394 core does not allow to override the
> core-internal speed for async transactions.

I had a short look into my old code and looked where I used the speed
map. And in fact the only real use was in establishing isochronous
connections.

> Isochronous communication is a different matter, especially if talkers
> _and_ listeners reside on remote nodes, or if 1394b phys != S800 reside
> between talker and listener. But in that case it should still be
> considered to implement the quite complex task to determine possible
> speeds outside of the kernel.

Hm. I would say, if we already have this information available in the
kernel, we should probably make it available in user space. But anyway
since I do not need this at the moment and do not use my old software
anymore, I would not fight for this.

> By the way, SPEED_MAP CSR entries >S400 were never standardized.
> Nevertheless Linux puts S800 entries in there at the moment.

I would say it in another way: Linux puts 3 in there and misinterprets
it as S800, although it really only tells that it is a beta node.

Manfred



