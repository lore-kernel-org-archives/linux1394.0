Message-ID: <45CDA719.7050504@s5r6.in-berlin.de>
Date: Sat, 10 Feb 2007 12:06:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: sbp2: enforce 32bit DMA mapping
References: <tkrat.37326df2d568d12d@s5r6.in-berlin.de>	
	<1168802387.2780.1.camel@mulgrave.il.steeleye.com>	
	<tkrat.581ea0f6f3fe6292@s5r6.in-berlin.de>	
	<tkrat.e82713a8340840b3@s5r6.in-berlin.de>	
	<tkrat.61995f33104845d9@s5r6.in-berlin.de>
	<1170605197.26464.16.camel@PISCES.MIT.EDU>
In-Reply-To: <1170605197.26464.16.camel@PISCES.MIT.EDU>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

(dropped Cc: LSML)

David Moore wrote on 2007-02-04:
> Yes, I think you should use GFP_DMA32 instead of GFP_DMA.  GFP_DMA
> refers to just the first 16MB of memory.
> 
> I'd like to make a similar change in ieee1394/dma.c.  Right now, it
> allocates large DMA regions with vmalloc().  One reason why that is bad
> is because it often returns physical addresses larger than 32-bits,
> causing the hardware to use bounce buffers (and is thus slow, and also
> happened to expose a bug in swiotlb).

BTW, I came across this article about GFP_DMA32:
http://lwn.net/Articles/152462/

I have a feeling that GFP_DMA32 is used so scarcely throughout the
kernel not because it would be very costly but rather because drivers
which would benefit from it already use coherent DMA regions or/and
because people (like me) are not aware of GFP_DMA32 and its meaning.
-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/



