In-Reply-To: <200507221211.j6MCBhm4007325@netlx050.vf.utwente.nl>
References: <200507221211.j6MCBhm4007325@netlx050.vf.utwente.nl>
Mime-Version: 1.0 (Apple Message framework v733)
Message-Id: <CE411164-0E67-45A7-BE1F-5BC61E86BD50@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: IPover1394, possible modification?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 11:15:47 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

Yuchen -

Would it be possible for you to provide an RTnet API to higher  
software, but then use a 1394-specific protocol of your own design at  
the lower level? RTnet looks like its trying to solve a problem with  
Ethernet, not 1394.

It almost sounds like it will be more work to get the IP-based  
protocol to work properly on 1394 than to implement a 1394-friendly  
protocol; I'm sure the 1394 protocol would be more efficient as well.

.niels

On Jul 22, 2005, at 5:11 AM, Zhang Yuchen wrote:

> Hi, Duncan,
>
>
>>> this is following the topic I triggered sometime ago, which
>>>
>> is about
>>
>>> missing source MAC in Ether1394 header. Actually, I am
>>>
>> porting Eth1394
>>
>>> to real-time context. See the roadmap of RTnet, an Real-Time
>>> Networking framework based on RTAI
>>> (http://www.rts.uni-hannover.de/rtnet/roadmap.html). So the
>>>
>> idea is to
>>
>>> use RTnet's current distributed media access control technique on
>>> eth1394, which needs the MAC address (both source and
>>>
>> dest). But Ben
>>
>>> Collins is right, this protocol is not usable in gateway-present
>>> networks. Anyway, most of the real-time network (say in
>>>
>> industrial control process) are small scale network.
>>
>> RTnet sounds interesting but doesn't 1394 provide this
>> functionality anyway?
>>
>> You can encapsulate multicast and broadcast IP data within a
>> 1394 stream and then use the MCAP protocol to describe which
>> 1394 channel the data is encapsulated within.
>>
>> The stream can be sent in two ways, asynchronous and
>> isochronous. For real time data transfer you would reserve
>> bus bandwidth and send the data isochronously. Whilst RFC2734
>> is written for asynchronous streams there is no reason not to
>> use it for isochronous streams.
>>
>> Lower priority data such as TCP/IP can be sent as
>> asynchronous streams or block packets and would not interfere
>> with the real time data.
>>
>> Whilst this does not use the same techniques as RTnet it does
>> provide the same real-time functionality and in a way that
>> makes it compatible with the IP1394 nodes already in existence.
>>
>>
> Then you mean all the real-time data should be transfered via  
> multicasting
> IP address.
> But the current eth1394 in Linux1394 only supports really limited
> multicasting address: 224.0.0.1 to 224.0.0.2.
>
>
>
>> It is technically possible to send Unicast IP packets in an
>> isoch stream as well but there is not any definition of how
>> this would be announced over the network. Such an
>> announcement would be trivial to devise and a good way would
>> be as an extension to the MCAP protocol.
>>
>>
> Do you have any idea about how to make the extension to current MCAP
> protocol?
>
> So, if we stick to asynchronous transmission for now, we see the media
> access rule between FireWire nodes is kind of round-robin. That  
> means even
> root node may get blocked by leaf node. Actually, this is already much
> better than Ethernet's CSMA, which can result in uncertain waitng  
> time when
> the collisoin in packets transaction happens. But  to make a fully  
> agreed
> media access protocol between nodes, RTnet's TDMA is a good  
> solution. Every
> node reserves a time slot before participating the traffic. This way,
> real-time node can get more bandwidth, say time slot in each cycle;  
> while
> non real-time node may only have one time slot in each 5 cycles.

This sounds similar to the 1394 isochronous model.

>
>
>>>
>>> Now, another interesting topic arised: we are using 64 bits
>>>
>> GUID for MAC of
>>
>>> eth1394. Is it possible to use 16 bits node id instead? Ok,
>>>
>> assume that we
>>
>>> use static allocatation of 1394 address space to eth1394,
>>>
>> i.e. on each node,
>>
>>> the address space for eth1394 would be exactly the same.
>>>
>> So, the 16 bits
>>
>>> would be enough to represent the hardware address. That
>>>
>> way, the mapping
>>
>>> from IP address to hardware address would be more
>>>
>> straightforward, since
>>
>>> only direct looking up from IP address to FireWire node id
>>>
>> or vice versa is
>>
>>> needed. Will this change call any problem? Did you overlook
>>>
>> something?
>>
I haven't used the 1394 stack (just lurking) but it sounds like a  
feature it should handle for you..
>> In 1394 the node id is dynamic and may change after a bus
>> reset whereas
>> the 64 bit GUID is static and so provides a reliable
>> mechanism for you
>> to identify a node. I would recommend against using the node
>> id in the
>> manner you describe unless you are 100% sure that having a node id
>> change is not a problem.
>>
>>
>>
> IMHO, as you said, node id is dynamic, so a new ARP process needs  
> to be
> carried out anyway after a bus reset. That means the "static" GUID  
> does not
> help in this sense.
>
> What's more, to use GUID means we need to do twice looking up from IP
> address to FireWire nodeid: IP -> GUID -> FireWire nodeid, which is  
> not
> considered optimal and efficient, especiall in real-time context.
>
> Best regards,
> Yuchen
>
>
>
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>





