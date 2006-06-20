Message-ID: <44985070.4080307@s5r6.in-berlin.de>
Date: Tue, 20 Jun 2006 21:45:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: network problems with eth1394
References: <20060615173145.GA5927@kaminsky>
In-Reply-To: <20060615173145.GA5927@kaminsky>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Moshe Kaminsky <kaminsky@math.huji.ac.il>
Cc: linux1394-devel@lists.sourceforge.net

Moshe Kaminsky wrote on 2006-06-15:
> I'm trying to connect my laptop to my desktop using eth1394. It works 
> fine for a while, and then breaks. When it breaks, I see the following 
> kind of messages in the syslog:
> 
> Jun 15 19:41:09 kaminsky ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> Jun 15 19:41:09 kaminsky ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> Jun 15 19:41:10 kaminsky ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> Jun 15 19:41:10 kaminsky ohci1394: fw-host0: AT dma reset ctx=1, aborting transmission
> Jun 15 19:41:10 kaminsky ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> Jun 15 19:41:10 kaminsky ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[633f0200fa45407e]
> Jun 15 19:41:12 kaminsky ieee1394: Error parsing configrom for node 0-00:1023
> Jun 15 19:41:12 kaminsky ieee1394: Error parsing configrom for node 0-01:1023
[...]
> Similar messages appear on both machines. On one of the machines, I also see 
> many lines saying:
> 
> Jun 15 16:48:33 kaminsky eth1394: No more tlabels left while sending to node 0-00:1023
> 
> But this happens from the moment the interface goes up.
[...]
> On the desktop eth1394 is compiled into the kernel, on the laptop as a 
> module. Both machines are running gentoo linux, on the desktop the 
> kernel version is 2.6.16-ck11, 2.6.16-gentoo-r9.
[...]

Could you set up both machines without eth1394 and connect them?
I wonder if these resets would still occur then. If the resets vanish or 
are reduced to at most one reset, please also test if one machine can 
"see" the other via gscanbus. (Gscanbus is listed at packages.gentoo.org 
with 'testing' status.)
-- 
Stefan Richter
-=====-=-==- -==- =-=--
http://arcgraph.de/sr/



