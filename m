Message-Id: <200507221048.j6MAmtEq010189@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: IPover1394, possible modification?
MIME-Version: 1.0
In-Reply-To: <200507221040.j6MAeN4n007525@netlx050.vf.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 03:50:42 2005
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Ben Collins' <bcollins@debian.org>, 'Niels' <noggin@mac.com>, linux1394-devel@lists.sourceforge.net

> Hi, Ben Collins, Niels, and others in the list,
> 
> this is following the topic I triggered sometime ago, which 
> is about missing source MAC in Ether1394 header. Actually, I 
> am porting Eth1394 to real-time context. See the roadmap of 
> RTnet, an Real-Time Networking framework based on RTAI 
> (http://www.rts.uni-hannover.de/rtnet/roadmap.html). So the 
> idea is to use RTnet's current distributed media access 
> control technique on eth1394, which needs the MAC address 
> (both source and dest). But Ben Collins is right, this 
> protocol is not usable in gateway-present networks. Anyway, 
> most of the real-time network (say in industrial control 
> process) are small scale network. 
> 
> 
> Now, another interesting topic arised: we are using 64 bits 
> GUID for MAC of eth1394. Is it possible to use 16 bits node 
> id instead? Ok, assume that we use static allocatation of 
> 1394 address space to eth1394, i.e. on each node, the address 
> space for eth1394 would be exactly the same. So, the 16 bits 
> would be enough to represent the hardware address. That way, 
> the mapping from IP address to hardware address would be more 
> straightforward, since only direct looking up from IP address 
> to FireWire node id or vice versa is needed. Will this change 
> call any problem? Did you overlook something? 
> 
Sorry for the typo, I mean "did I overlook something?"

> P.S. I already started a real-time FireWire stack project 
> based on RTAI, see 
> http://developer.berlios.de/projects/rtfirewire/. But still, 
> it is under development, so needs some time to reach the 
> first offical announcement. But I am really willing if you 
> are interested to take a look and give me some comments, even 
> better if you can join the development:) 
> 
> Best regards,
> Zhang Yuchen
> MSc Student
> Control Engineering Group
> University of Twente
> The Netherlands
>  
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration 
> Strategies from IBM. Find simple to follow Roadmaps, 
> straightforward articles, informative Webcasts and more! Get 
> everything you need to get up to speed, fast. 
> http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




