Message-ID: <42E0D93A.9070907@oxsemi.com>
From: Duncan Beadnell <duncan.beadnell@oxsemi.com>
MIME-Version: 1.0
Subject: Re: IPover1394, possible modification?
References: <200507221040.j6MAeN4n007525@netlx050.vf.utwente.nl>
In-Reply-To: <200507221040.j6MAeN4n007525@netlx050.vf.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 04:34:56 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> Hi, Ben Collins, Niels, and others in the list,
> 
> this is following the topic I triggered sometime ago, which is about missing
> source MAC in Ether1394 header. Actually, I am porting Eth1394 to real-time
> context. See the roadmap of RTnet, an Real-Time Networking framework based
> on RTAI (http://www.rts.uni-hannover.de/rtnet/roadmap.html). So the idea is
> to use RTnet's current distributed media access control technique on
> eth1394, which needs the MAC address (both source and dest). But Ben Collins
> is right, this protocol is not usable in gateway-present networks. Anyway,
> most of the real-time network (say in industrial control process) are small
> scale network. 

RTnet sounds interesting but doesn't 1394 provide this functionality anyway?

You can encapsulate multicast and broadcast IP data within a 1394 stream 
and then use the MCAP protocol to describe which 1394 channel the data 
is encapsulated within.

The stream can be sent in two ways, asynchronous and isochronous. For 
real time data transfer you would reserve bus bandwidth and send the 
data isochronously. Whilst RFC2734 is written for asynchronous streams 
there is no reason not to use it for isochronous streams.

Lower priority data such as TCP/IP can be sent as asynchronous streams 
or block packets and would not interfere with the real time data.

Whilst this does not use the same techniques as RTnet it does provide 
the same real-time functionality and in a way that makes it compatible 
with the IP1394 nodes already in existence.

It is technically possible to send Unicast IP packets in an isoch stream 
as well but there is not any definition of how this would be announced 
over the network. Such an announcement would be trivial to devise and a 
good way would be as an extension to the MCAP protocol.

> 
> Now, another interesting topic arised: we are using 64 bits GUID for MAC of
> eth1394. Is it possible to use 16 bits node id instead? Ok, assume that we
> use static allocatation of 1394 address space to eth1394, i.e. on each node,
> the address space for eth1394 would be exactly the same. So, the 16 bits
> would be enough to represent the hardware address. That way, the mapping
> from IP address to hardware address would be more straightforward, since
> only direct looking up from IP address to FireWire node id or vice versa is
> needed. Will this change call any problem? Did you overlook something? 

In 1394 the node id is dynamic and may change after a bus reset whereas 
the 64 bit GUID is static and so provides a reliable mechanism for you 
to identify a node. I would recommend against using the node id in the 
manner you describe unless you are 100% sure that having a node id 
change is not a problem.


regards,

Duncan.


-- 
Duncan Beadnell                      Email: duncan.beadnell@oxsemi.com
Principal R&D Engineer         Direct Line:         +44 (0)1235 824907
______________________________________________________________________
Oxford Semiconductor Ltd,              Switchboard: +44 (0)1235 824900
25 Milton Park,                                Fax: +44 (0)1235 821141
Abingdon, Oxfordshire,                         Web:     www.oxsemi.com
OX14 4SH, UK.





