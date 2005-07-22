Message-ID: <42E0EFEC.4050608@oxsemi.com>
From: Duncan Beadnell <duncan.beadnell@oxsemi.com>
MIME-Version: 1.0
Subject: Re: IPover1394, possible modification?
References: <200507221211.j6MCBhm4007325@netlx050.vf.utwente.nl>
In-Reply-To: <200507221211.j6MCBhm4007325@netlx050.vf.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 06:14:23 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

Hi Yuchen,


> Then you mean all the real-time data should be transfered via multicasting
> IP address. 

Yes, multicast the real-time data on an isochronous channel if you can.


> But the current eth1394 in Linux1394 only supports really limited
> multicasting address: 224.0.0.1 to 224.0.0.2. 

How much effort is required to improve upon this situation?


> Do you have any idea about how to make the extension to current MCAP
> protocol?

Yes, but I think this would be best done by the 1394 Trade Association.



> So, if we stick to asynchronous transmission for now, we see the media
> access rule between FireWire nodes is kind of round-robin. That means even
> root node may get blocked by leaf node. Actually, this is already much
> better than Ethernet's CSMA, which can result in uncertain waitng time when
> the collisoin in packets transaction happens. But  to make a fully agreed
> media access protocol between nodes, RTnet's TDMA is a good solution. Every
> node reserves a time slot before participating the traffic. This way,
> real-time node can get more bandwidth, say time slot in each cycle; while
> non real-time node may only have one time slot in each 5 cycles.  

Fair enough, if you stick to async 1394 transmission then RTnet may well 
provide you with a solution but I still think that isoch 1394 
transmission would be better.


> IMHO, as you said, node id is dynamic, so a new ARP process needs to be
> carried out anyway after a bus reset. That means the "static" GUID does not
> help in this sense. 

The 1394ARP packets contain the node id, the GUID and the IP address of 
the node in question. Perhaps this is more information than your devices 
require but it is already specified and implemented so why not use it?


> What's more, to use GUID means we need to do twice looking up from IP
> address to FireWire nodeid: IP -> GUID -> FireWire nodeid, which is not
> considered optimal and efficient, especiall in real-time context. 

Bear in mind that the GUID does not appear in the IP packets in 1394 so 
you don't have to do the look up on every packet.

Remember that the GUID can be used to uniquely identify each device and 
it is particularly useful if the whole system has been power cycled, I 
would not discard it lightly.

Ultimately the design decisions are yours to take, I hope your work is 
successful.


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





