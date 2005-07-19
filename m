Message-ID: <42DD6F8F.8090806@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D83EFF.7040700@s5r6.in-berlin.de> <20050718102616.GD26787@kalle.ardoe.net> <42DC3F3C.70406@s5r6.in-berlin.de> <20050719112446.GC26516@kalle.ardoe.net>
In-Reply-To: <20050719112446.GC26516@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 14:28:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>

Hakan Ardo wrote:
> now I recieve the phy responce packets! But if I read the bits right
> (the selfid printout is in reverse byte order?) my host adapter has phyid 1

Well, the respective debug macro lacks a byte order conversion.
Maybe we should add it; reading all the hexdumps is already
tiresome enough in correct byte order.

> and the cameras has phyid 0 and port 0 on the host adapter is connected to
> port 3 on the camera, and both sides of the connection reports the
> negotiation_speed to be 3, eg 800 MBit/s. So I'm afraid reading the phy regs
> won't solve my porblem :(
> 
> From 1394commander:
> 
>   new generation number: 6, 2 nodes on the bus, local ID: 1
>   Command: p 0x00141100

That's port 2, isn't it?

>   Command: p 0x01140100

Correct.

> From the log:
> 
>   ieee1394: Including SelfID 0x58c47f80
>   ieee1394: Including SelfID 0xd6cc7f81
>   fw-host1: Got phy packet ctx=0 0x001c1160 ... discarded
>   fw-host1: Got phy packet ctx=0 0x011c0160 ... discarded 

Yes, node 0 port 2 has negotiated_speed = S800, as has node 1
port 0. So either they lie, or they are indeed S800 capable and
only the link is limited to S400.
-- 
Stefan Richter
-=====-=-=-= -=== =--==
http://arcgraph.de/sr/



