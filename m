Message-ID: <4A11B175.8080504@s5r6.in-berlin.de>
Date: Mon, 18 May 2009 21:05:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC patch] Update to firewire-ipv4
References: <20090518170806.GA32034@redhat.com>
In-Reply-To: <20090518170806.GA32034@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Note that this code does not yet conform to the kernel coding style.
> 
> Fixes:
[...]

Sounds good.  Thanks for the update.

I'm not sure about my time budget in the near future.  I dimly hope I 
can allocate some time to help getting it merged.  (Needs to be 
cross-posted to the netdev mailinglist after stylistic normalization and 
a good bit of runtime testing.)

> Known bugs:
> 
> We need to walk the topology map to determine the actual maximum speed
> we can transmit to a given remote node.  Otherwise, two S800 hosts
> connected by a S400 hub will attempt to talk to each other as S800.

Right, though we'll find useful speed data only in the fw_device 
instances (which we have to look up via the topology data), not directly 
in the topology data/ self ID data.

> We should keep track of the speed of all other IPv4-capable nodes on
> the bus, so we can transmit broadcast packets at the highest speed
> that all nodes support.  Currently we just use S100 for all
> broadcasts, which wastes bus bandwidth.

That would be a good optimization, but it doesn't seem a pressing issue 
since broadcast transmissions are rarely used for bandwidth intensive 
things.  Or are they?  (Networking virgin speaking here.)

> Needs more testing:
> 
> The fragment reassembly code has only been tested under best-case
> conditions.  It really needs a thorough pounding, including
> overlapping fragments, fragments larger than the datagram size, etc.
> I think eth1394 may have some dangerous bugs in this area.

Given that eth1394 has been limping along for years without anybody 
stepping up to get his hands dirty with stability and security checks 
and fixes, this really sounds like a long-term to-do item.

> Multicast has not been tested at all.

This would require some extent of Multicast Channel Allocation Protocol 
support (RFC 2734 chapter 9).  It was never implemented in eth1394 of 
course.  I'm not quite sure whether I saw a never-posted MCAP patch for 
eth1394 on some FTP site some time ago or whether my memory deceives me. 
The question is whether it's worth the effort; there seems quite a bit 
of allocation & advertisement routine and house-keeping involved for a 
presumably rarely needed feature.

> + * Based on the eth1394 module by Ben Collins (bcollins@debian.org),

Well, "...and others" might be fair to add.  AFAIR Steve Kinneberg did 
contribute considerable portions to eth1394; I am not sure about the 
degree of involvement of the others who are mentioned in the source.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



