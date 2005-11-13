Message-ID: <437790FA.5000802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: RFC: remove speed map?
References: <436FB21F.5000009@s5r6.in-berlin.de> <20051107204226.GR14318@conscoop.ottawa.on.ca>
In-Reply-To: <20051107204226.GR14318@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 11:20:11 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>

Jody McIntyre wrote:
> On Mon, Nov 07, 2005 at 08:59:27PM +0100, Stefan Richter wrote:
> 
>>C) ieee1394 core uses an internal list of working speeds. The SPEED_MAP
>>   CSRs are not provided anymore. The new speed list is not accessible
>>   from outside the core either.
> 
> 
> I'm fine with this.  Applications should be getting speeds from the bus
> info block..

...and from Negotiated_speed in PHY register map page 0 (IEEE 1394b 
clause 15.1.1; also defined in IEEE 1394a clause 5B.1 although only 
really necessary for 1394b compliant PHYs).

> I also don't think it needs to be a feature removal.

Well, in case the overall opinion here is to remove it, then we could 
actually schedule it to happen in a few months. As I said in the other 
post, our existing SPEED_MAP is standards compliant as long as we don't 
have bus manager contention implemented. This will not happen extremely 
soon (although hopefully before this year is over), and we certainly can 
allow some lag between this event and SPEED_MAP removal.
-- 
Stefan Richter
-=====-=-=-= =-== -==-=
http://arcgraph.de/sr/



