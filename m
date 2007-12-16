Message-ID: <47652316.1090905@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 14:07:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for	DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>	
	<476463F9.2050902@s5r6.in-berlin.de>
	<1197778578.27414.63.camel@pisces.mit.edu>
In-Reply-To: <1197778578.27414.63.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> You can force a large DMA program in coriander by increasing the value
> of "DMA ring buffer size" to something on the order of 30-40.  It should
> work with my patch, but the capture will probably get stuck after a few
> frames with the old code.

Yes, confirmed.

FWIW, the issue which your patch fixes is more sensitive to resolution
than to buffer size in my observation.  My lab rat is the Unibrain Fire-i.

And in case anyone wonders:  Of the 5 controllers which I currently have
in active duty (3 different OHCI 1.0 ones, 1 TI OHCI 1.1, 1 VIA OHCI
1.1), there is still only the TI controller working with coriander.
-- 
Stefan Richter
-=====-=-=== ==-- =----
http://arcgraph.de/sr/



