Message-ID: <40586520.8010700@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: sbp2, physical dma
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 06:49:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Today I played a bit around with sbp2 and I have two remarks:

1) The option "Enable Phys DMA support for SBP2 (Debug)" is very 
misleading. It took me quite some time browsing in the sbp2 code to find 
out, that I have to _enable_ this option, if I do _not_ want to use 
physical DMA. Therefore I would suppose to rename the option to "Disable 
Phys DMA support for SBP2" and CONFIG_IEEE1394_SBP2_PHYS_DMA to 
CONFIG_IEEE1394_SBP2_NO_PHYS_DMA.
Furthermore this option should automatically be enabled, if the pcilynx 
driver is also selected.

2) One step further would be to completely remove this option. On Linux 
2.4 I would always compile the three fragments within #ifdef 
CONFIG_IEEE1394_SBP2_PHYS_DMA. This would make sure that sbp2 always 
works, even with pcilynx or ohci with phys_dma=0. I think, there would 
be no penalty, because if physical dma is enabled in the ohci driver, 
the callbacks sbp2_handle_physdma_* will not be called, since the 
requests will be handled by physical dma.
On trunk (i.e. Linux 2.6) we could -- since we can perform per host 
address range mapping -- only register the address range for those 
hosts, which do not support physical dmn. For that purpose we would have 
to add a function or a flag to the hpsb_host struct to tell, whether 
physical dma is enabled. I think, that the current implementation will 
not work cleanly, if I connect two sbp-2 devices (unfortunately I cannot 
test this, because I only have one sbp2 drive), because it seems that 
sbp2_alloc_device will try to map the address range a second time for 
the second device, which will not work (although this should not be a 
problem, because the address range is already registered for this driver).

Manfred




