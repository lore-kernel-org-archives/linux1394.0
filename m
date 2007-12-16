Message-ID: <47658F22.7060307@s5r6.in-berlin.de>
Date: Sun, 16 Dec 2007 21:48:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate	buffers	for	DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>	
	<476463F9.2050902@s5r6.in-berlin.de>	
	<1197778578.27414.63.camel@pisces.mit.edu>	
	<47652316.1090905@s5r6.in-berlin.de>	
	<1197825693.27414.71.camel@pisces.mit.edu>	
	<47656CAA.4020804@s5r6.in-berlin.de>
	<1197835464.27414.100.camel@pisces.mit.edu>
In-Reply-To: <1197835464.27414.100.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> I do have a patch for this -- however, it's not pretty.  It requires us
> to parse the headers of every packet that goes by to get its length, and
> then predict where these "middle" descriptors are and selectively ignore
> the value of firstResCount and secondResCount there.
> 
> This is one reason why I was hoping to

Or

-	if (version >= 1.10)
+	if (version >= 1.10 && chip_is_whitelisted)
		dual_buffer;
	else
		packet_per_buffer;

But then we could as well:

> eliminate dual-buffer support.

-- 
Stefan Richter
-=====-=-=== ==-- =----
http://arcgraph.de/sr/



