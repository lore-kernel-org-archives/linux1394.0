Message-ID: <4455CAE1.6060303@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/7 take_2] sbp2: automatically handle absence of physical
 dma
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de> <tkrat.ef33717d71fc154f@s5r6.in-berlin.de> <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de> <tkrat.2aeb5521500e946a@s5r6.in-berlin.de> <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de> <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de> <20060423130313.GA6888@suse.de>
In-Reply-To: <20060423130313.GA6888@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  1 01:50:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Olaf Hering <olh@suse.de>

Olaf Hering wrote on 2006-04-23:
>  On Sun, Apr 23, Stefan Richter wrote:
>> 	memcpy(bus_to_virt((u32) addr), data, length);
> 
> Documentation/DMA-mapping.txt:651:It is planned to completely remove
> virt_to_bus() and bus_to_virt() as
> 
> This will likely break compile on powerpc. I see both nowhere defined,

On a related note, sbp2 currently "depends on IEEE1394 && SCSI && (PCI 
|| BROKEN)" in Kconfig. Besides the need to fix sbp2's (non-)phys DMA 
handlers, sbp2 needs to be converted from the pci_ DMA mapping API to 
the generic DMA mapping API (Documentation/DMA-API.txt) in order to get 
rid of #include <linux/pci.h> and of the dependence on PCI || BROKEN. 
This conversion should actually be /much/ more simple than to get rid of 
bus_to_virt().
-- 
Stefan Richter
-=====-=-==- -=-= ----=
http://arcgraph.de/sr/



