Message-ID: <4454DFE4.2070403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/5 take_3] ieee1394, ohci1394, sbp2: properties of address
 ranges
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de> <4454D820.3030108@s5r6.in-berlin.de>
In-Reply-To: <4454D820.3030108@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 30 09:07:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> [5/5] sbp2: fix S800 transfers if phys_dma is off
> ex 7/7, as posted on April 15 and April 23
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=114579637111582

This patch is actually not directly related to the "properties of 
address ranges" 1394 low-level API extension. I only included it in the 
set because the (now dropped) patch for automatic phys DMA detection 
made this bugfix more urgent. Please apply this S800 bugfix regardless 
of potentially remaining objections about the rest of the patches.
-- 
Stefan Richter
-=====-=-==- -=-- ====-
http://arcgraph.de/sr/



