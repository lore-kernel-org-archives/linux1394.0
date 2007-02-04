Subject: Re: raw1394 recv minimal example ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <45C619F9.2030309@s5r6.in-berlin.de>
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
	<1170573008.26464.11.camel@PISCES.MIT.EDU>
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
	<45C619F9.2030309@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 12:49:10 -0500
Message-Id: <1170611350.26464.32.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

On Sun, 2007-02-04 at 18:38 +0100, Stefan Richter wrote:
> > I'm also debating whether I should write a patch to get rid of vmalloc()
> > in dma.c and submit it together.  Doing so would make sure swiotlb is
> > never actually used by ieee1394 code.
> 
> Of course it's One Step At a Time when dealing with existing code. Are
> there more issues with vmalloc'ed ieee1394/dma buffers besides use of
> the "software IOMMU" on IOMMU-less 64bit machines?

One other thing has come up before:  vmalloc() has an artificial limit
on the space available to it and has been observed to run out from time
when large buffers are allocated with it:
http://www.mail-archive.com/linux-kernel@vger.kernel.org/msg111654.html

But your point is taken -- that ought to be a separate patch.

-David




