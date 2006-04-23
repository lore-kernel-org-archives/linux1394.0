Message-ID: <444B991B.4030908@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/7 take_2] sbp2: automatically handle absence of physical
 dma
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de> <tkrat.ef33717d71fc154f@s5r6.in-berlin.de> <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de> <tkrat.2aeb5521500e946a@s5r6.in-berlin.de> <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de> <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de> <20060423130313.GA6888@suse.de>
In-Reply-To: <20060423130313.GA6888@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 08:13:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>

Olaf Hering wrote:
>  On Sun, Apr 23, Stefan Richter wrote:
> 
>> 	memcpy(bus_to_virt((u32) addr), data, length);
> 
> Documentation/DMA-mapping.txt:651:It is planned to completely remove
> virt_to_bus() and bus_to_virt() as
> 
> This will likely break compile on powerpc.

Thanks for the quick review. I will follow up with a patch update which 
includes a port to dynamic DMA mapping circa next weekend... if nobody 
else does.

> I see both nowhere defined,
> but virt_to_bus used in a pmac specific network driver (mace.ko).

What about include/asm-ppc/io.h?

IIRC, it must have been defined for ppc at least in the past and/or for 
some subarchitectures, since earlier Macs had Texas Instruments PCILynx 
controllers which do not support physical DMA. (Unless our pcilynx 
driver actually implements what amounts to physical DMA. Or nobody ever 
used sbp2 on those Macs...)
-- 
Stefan Richter
-=====-=-==- -=-- =-===
http://arcgraph.de/sr/



