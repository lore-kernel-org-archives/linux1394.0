Message-ID: <438A1D83.6030206@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Controlling power to IEEE1394 devices?
References: <4383962B.9040209@gentoo.org> <4384D800.7090505@s5r6.in-berlin.de> <4384E500.10605@gentoo.org> <438569D1.2050702@s5r6.in-berlin.de> <438A0ED5.2000809@gentoo.org>
In-Reply-To: <438A0ED5.2000809@gentoo.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 13:03:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Drake <dsd@gentoo.org>
Cc: linux1394-devel@lists.sourceforge.net

Daniel Drake wrote:
> Stefan Richter wrote:
[disable port command packet]
>> Again, it is unclear what effect this will have on the camera. At 
>> least the camera will loose (and regain) the connection to the bus, 
>> similar to as if you unplugged (and replugged) the cable.
> 
> The effects of a literal unplug/replug like that would be ideal, but 
> unfortunately the camera doesn't seem to respond to those packets at all.

I checked a hub and a 3.5" disk enclosure here, both quite new. They 
ignored suspend packets too. That part of the PHY layer spec seems not 
to be widely implemented...
-- 
Stefan Richter
-=====-=-=-= =-== ==-==
http://arcgraph.de/sr/



