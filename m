Message-ID: <438B9BE3.3070200@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <43879E4F.1040109@s5r6.in-berlin.de> <20051127052836.GD20781@conscoop.ottawa.on.ca> <4389B72A.2040804@s5r6.in-berlin.de> <20051128223003.GO20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051128223003.GO20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 16:10:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

Jody McIntyre wrote:
> On Sun, Nov 27, 2005 at 02:39:54PM +0100, Stefan Richter wrote:
>>Raw1394 and libraw1394 do support async streams AFAIU from the sources.
...
> Let's leave it in "iso" for now. 

What about naming it "streams" then?

...
>>>Do you know of any cases where read transactions are harmful?
>>
>>Read access to the physical address range of PCs with OHCI interface.
> 
> Sure, but as far as I know, non-root processes do not need any access to
> other PCs on the bus.

This means furthermore that only privileged users (e.g. root) should be 
allowed to add unit directories to the local configROM, or generally to 
manipulate the ROM.

OTOH the problem with phys DMA should rather be solved in the driver 
stack which enables phys DMA.

...
>>IEEE 1394 itself does not explicitly deal with security matters,
...
> Yes, therefore my proposal is not in violation of IEEE 1394, 1394a, or
> 1394b.

No, it isn't, and I never wanted to imply the contrary. I just assumed 
so far that IEEE 1394 makes it very difficult to combine security and 
functionality. But what you describe sounds feasible.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



