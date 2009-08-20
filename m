Message-ID: <4A8CFB21.4030201@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 09:28:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PCIe support
References: <DF8DB862-C8C3-4FBF-8EE3-1930E646C19E@mhlabs.com>
	<4A81EAB5.4050303@s5r6.in-berlin.de>
	<4A81EE75.9030904@s5r6.in-berlin.de>
	<AFEA3942-6CC1-4118-A4ED-DD8109248D7A@mhlabs.com>
	<4A8BE9A9.2050501@s5r6.in-berlin.de>
	<55D5AF73-87CD-4A6F-B626-5213B3D73DC4@mhlabs.com>
	<4A8C7815.1020208@s5r6.in-berlin.de>
	<A2CC56CB-63A8-4206-87A8-9EF1CAF53AAF@mhlabs.com>
	<4A8C9720.8060909@s5r6.in-berlin.de>
In-Reply-To: <4A8C9720.8060909@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> 2. 1394 write requests to the physical response unit of an OHCI-1394 
> controller are ack'ed immediately when received and put into a receive 
> FIFO.  I.e. the 1394-side transaction is already finished before the 
> PCI-side transaction from OHCI-1394 controller to host memory is even 
> started.  1394 read requests are harder to optimize:  If the SBP-2 
> target is not sophisticated enough to pile up several pending 
> transactions with overlap, latency of host memory access would reduce 
> throughput.  I have no idea how well current SBP-2 target chips optimize 
> for this.

PS:  Of course both transaction layers, that of the SBP-2 target and 
that of the OHCI physical response unit, would have to support 
overlapping split transactions.  And if they do, I imagine it would 
still be a non-trivial task for the OHCI to minimize effects from host 
bus latency on throughput.  (However, I have no idea how PCI and PCIe 
work and therefore what the challenges are.)
-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



