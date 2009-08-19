Message-Id: <55D5AF73-87CD-4A6F-B626-5213B3D73DC4@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A8BE9A9.2050501@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: PCIe support
Date: Wed, 19 Aug 2009 15:58:30 -0400
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
	<AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
	<4A8BE9A9.2050501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 19, 2009, at 8:01 AM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> One thing that I am seeing with the PCIe card is that the SPB-2  
>> Write performance is terrible (roughly 1/12 of what I am seeing  
>> with the PCI card that uses the same OHCI).
>
> So, both cards are 1394b/S800 and TI TSB82AA2 based?

Yes.

> Is the SBP-2 target a 1394a or 1394b device?

I have done it both ways.

> One other point:  Is all of your physical memory available to PCI  
> DMA? (Which among else means that it must be less than 4 GB or being  
> DMA-mapped by IOMMU hardware.  Otherwise it might happen that the  
> CPU needs to copy to and from bounce buffers.)

Yes -- this is a small machine; it has 256MB of ram and the DMA  
buffers are directly available to the PCI/PCIe DMA.

> (I for one have a 1394b PCIe card from Sunix, based on TSB82AA2 and  
> a TI 3-port 1394b PHY and a TI XIO2??? PCI--PCIe bridge, and this  
> card performed fine with an Intel 945GT based mainboard and an AMD  
> 780G based mainboard.)

What does "performed fine" mean in this context? The same as PCI, or  
just not noticably bad.

So, I determined that the PCIe -> PCI bridge (the TI XIO2100) was not  
really configured properly, and it was the source of the really  
terrible performance. It is interesting that the same board performs  
reasonably in your system. Perhaps it is a difference in the way that  
the BIOS configures the PCIe bridge as compared to the bootloader that  
I am using on this PPC board.

I figured out how to tune the PCIe bridge settings via pci_quirk  
mechanism in the platform linux boot code for my board and that made a  
substantial difference to the SBP-2 performance, but I am still seeing  
the PCIe performance at a lower level than the PCI performance. I am  
wondering if this is consistent with what you see on the Intel based  
machines (and that the XIO2100 bridge just limits OHCI performance) or  
if the Intel based machines manage to optimize the performance further.

Here are the results that I get from IOZone:

Results of IOZone benchmark. Results in kB (so 33717 = 33.9 MB/s)

PCI TSB82AA2 FW400
------------------
               KB  reclen   write rewrite    read    reread
           262144      64   33717   34305    38302    38013
           262144     128   34158   34441    38238    37964
           262144     256   34212   34373    38211    38171
           262144     512   34312   34236    38133    37895

PCI TSB82AA2 FW800
------------------
               KB  reclen   write rewrite    read    reread
           262144      64   50290   51601    55980    55980
           262144     128   51093   51231    55296    55786
           262144     256   50408   51434    55892    55793
           262144     512   51215   51124    56004    56004


PCIe TSB82AA2 FW400
-------------------
               KB  reclen   write rewrite    read    reread
           262144      64   23517   23671    38186    38158
           262144     128   23631   23691    38143    38202
           262144     256   23601   23679    38134    38161
           262144     512   23759   23746    38209    38190


PCIe TSB82AA2 FW800
-------------------
               KB  reclen   write rewrite    read    reread
           262144      64   30399   30817    55538    55636
           262144     128   30597   30894    55838    55348
           262144     256   30762   30896    55845    55257
           262144     512   30746   30800    55660    55758

So:

FW400 Write Performance
-----------------------
PCI: 	33.5 MB/s
PCe:	23.2 MB/s		(69 %)

FW800 Write Performance
-----------------------
PCI: 	50 MB/s
PCe:	30 MB/s			(60 %)


According to TI, the performance of the PCIe OHCIs should be much  
better due to optimizations in the PCIe communication, and I would  
expect that the same is true for the Agere/LSI parts. I am working on  
getting some Native PCIe-based OHCI boards to test this out.

Best regards,
B.J. Buchalter





