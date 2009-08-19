Message-ID: <4A8BEAE0.4010905@s5r6.in-berlin.de>
Date: Wed, 19 Aug 2009 14:06:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
	<AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
	<4A8BE9A9.2050501@s5r6.in-berlin.de>
In-Reply-To: <4A8BE9A9.2050501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

> B.J. Buchalter wrote:
>> One thing that I am seeing with the PCIe card is that the SPB-2 Write 
>> performance is terrible (roughly 1/12 of what I am seeing with the PCI 
>> card that uses the same OHCI).
> 
> So, both cards are 1394b/S800 and TI TSB82AA2 based?
> Is the SBP-2 target a 1394a or 1394b device?
> 
> If the target is a 1394b device too, add a 1394a node to the bus.  If 
> you then get same performance from either card, then the cause of bad 
> performance in pure 1394b mode is likely a bug of the PHY chip on the 
> 1394b card.

One other point:  Is all of your physical memory available to PCI DMA? 
(Which among else means that it must be less than 4 GB or being 
DMA-mapped by IOMMU hardware.  Otherwise it might happen that the CPU 
needs to copy to and from bounce buffers.)
-- 
Stefan Richter
-=====-==--= =--- =--==
http://arcgraph.de/sr/



