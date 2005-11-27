Message-ID: <4389B7AF.2040201@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de> <20051107204226.GR14318@conscoop.ottawa.on.ca> <437790FA.5000802@s5r6.in-berlin.de>
In-Reply-To: <437790FA.5000802@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 05:45:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>

I wrote on 2005-11-13:
> Jody McIntyre wrote:
>> I'm fine with this.  Applications should be getting speeds from the bus
>> info block..
> 
> ...and from Negotiated_speed in PHY register map page 0 (IEEE 1394b 
> clause 15.1.1; also defined in IEEE 1394a clause 5B.1 although only 
> really necessary for 1394b compliant PHYs).

How do we deal with it in light of the ongoing discussion about Linux' 
1394 security?

The speed of 1394b bus segments which are not directly connected to the 
local node cannot be entirely determined without PHY packets 
(transmission of remote access packets and reception of remote reply 
packets).

Do we deny non-root transmission of PHY packets with the exception of 
remote access packets? This type of packet only allows PHY register 
reads, so it should be harmless.

How do we forward remote reply packets to userspace? This is not 
implemented yet, and it would be tricky because remote access packets 
and remote reply packets do not form transactions.

It looks more like we should bite in the sour apple and implement an 
1394b aware equivalent of the 1394-1995 SPEED_MAP in the kernel.

Alternatively, we could let the kernel read port speeds but instead of 
computing a speed map from it, only export the port speeds e.g. as sysfs 
attributes. However the step from fetching port speeds to computing a 
SPEED_MAP seems rather small. And an 1394b aware SPEED_MAP has the added 
bonus that the change to the kernel<->userspace interface is minimal: It 
stays the same as it is now except that the contents of SPEED_MAP gets a 
subtly different meaning. Of course 1394a warns that future addenda 
might reuse the SPEED_MAP's address range for different purposes but I 
do not expect this happening anytime soon.
-- 
Stefan Richter
-=====-=-=-= =-== ==-==
http://arcgraph.de/sr/



