Message-ID: <45C619F9.2030309@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 18:38:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 recv minimal example ?
References: <20070202183848640.00000003564@rodal>	
	<1170490150.19711.3.camel@PISCES.MIT.EDU>	
	<1170573008.26464.11.camel@PISCES.MIT.EDU>	
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
In-Reply-To: <1170606585.26464.24.camel@PISCES.MIT.EDU>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

David Moore wrote:
> Somebody actually submitted the swiotlb patch
> about a month ago as part of a larger patch, but I haven't seen it
> committed anywhere.  Perhaps it got overlooked.  Does etiquette say I
> should just remind people about that previous patch, or should I just
> resubmit this one-liner patch?

Aha, akpm got hold of it.
http://kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.20-rc6/2.6.20-rc6-mm3/broken-out/ia64-swiotlb-bug-fixes.patch
by Jan Beulich:
...
| - missing phys-to-virt translation in swiotlb_sync_sg()
...

It appears he is not going to push it to Linus before 2.6.20:
http://lkml.org/lkml/2007/2/2/278

Maybe you should post your one-liner nevertheless since it is IMO a
really obvious bug (once found) and the fix could be acceptable for
inclusion even this close to release. If you decide to do so, add a note
that this fixes actual kernel panics. You probably should note a
reference to Jan's patch and Cc Jan too, so everybody is informed.

> I'm also debating whether I should write a patch to get rid of vmalloc()
> in dma.c and submit it together.  Doing so would make sure swiotlb is
> never actually used by ieee1394 code.

Of course it's One Step At a Time when dealing with existing code. Are
there more issues with vmalloc'ed ieee1394/dma buffers besides use of
the "software IOMMU" on IOMMU-less 64bit machines?
-- 
Stefan Richter
-=====-=-=== --=- --=--
http://arcgraph.de/sr/



