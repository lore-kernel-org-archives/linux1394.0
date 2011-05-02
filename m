Subject: Re: Bug in recent ohci_set_config_rom implementations
Mime-Version: 1.0 (Apple Message framework v1084)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <20110502085827.10496976@stein>
Date: Mon, 2 May 2011 13:15:51 -0400
Message-Id: <C976CA6D-08D2-4177-A098-15EA64E67C78@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
	<33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
	<20110501234328.6699f111@stein>
	<4D4C5F77-AF9B-4C35-B2D4-ADB8BED3502F@mhlabs.com>
	<20110502085827.10496976@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On May 2, 2011, at 2:58 AM, Stefan Richter wrote:

> On May 01 B.J. Buchalter wrote:
>> Do you see anything wrong with my analysis? I don't think there
>> is ever any more inconsistency than the original approach ever had.
> 
> I am talking about this unlikely but not impossible sequence:
> 
> 	ohci_set_config_rom()
> 	bus reset
> 	bus_reset_tasklet()
> 	# all fine at this point
> 	bus reset
> 	ohci_set_config_rom()
> 	bus_reset_tasklet()
> 	# inconsistency from here on

Ah. I see. In that case, the two header words for the next config rom are 
inserted by the bus_reset_tasklet(), but the OHCI DMA source still points to 
the previous DMA buffer. Actually, in that case the DMA is coming from 
a DMA buffer that has been freed by the bus_reset_tasklet() until the next 
bus reset happens.

> Would you resubmit your patch with a changelog and signed off?

Of course. I'll send it right out.

Best regards,

B.J. Buchalter
Metric Halo 
http://www.mhlabs.com
	





