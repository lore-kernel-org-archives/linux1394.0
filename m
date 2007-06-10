Message-ID: <466C204F.4020503@s5r6.in-berlin.de>
Date: Sun, 10 Jun 2007 18:01:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: support S100B...S400B and link slower than PHY
References: <466BE813.6040207@s5r6.in-berlin.de>
	<tkrat.e9356d82428ee40f@s5r6.in-berlin.de>
	<466C1F84.3020608@s5r6.in-berlin.de>
In-Reply-To: <466C1F84.3020608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

> I wrote:
>> +	 * Determine the speed of
>> +	 *   - devices with link speed less than PHY speed,
>> +	 *   - devices with 1394b PHY (unless only connected to 1394a PHYs),
>> +	 *   - all devices if there are 1394b repeaters.
> 
> The latter could be optimized to only probe if there are 1394b repeaters
                                                           ^^^^^^^^^^^^^
(or more to the point, 1394b cable hops)

> sitting between the local node and the respective remote node.  But this
> tweak is probably not worth the code overhead.
-- 
Stefan Richter
-=====-=-=== -==- -=-=-
http://arcgraph.de/sr/



