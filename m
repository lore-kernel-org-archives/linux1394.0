Subject: Re: raw1394 recv minimal example ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <45C5A5C2.3000703@s5r6.in-berlin.de>
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
	<1170573008.26464.11.camel@PISCES.MIT.EDU>
	<45C5A5C2.3000703@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 11:29:45 -0500
Message-Id: <1170606585.26464.24.camel@PISCES.MIT.EDU>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

On Sun, 2007-02-04 at 10:22 +0100, Stefan Richter wrote:
> I'm not familiar enough with video1394 but this part seems OK too. The
> current video1394 sources appear to never sync DMA areas anywhere. Could
> there be more of the same issue in there?

I think I found all the places that needed it (both transmit and
receive), but there's always the chance I missed something.

> If Nicolas can confirm this patch, could you split the patch into two
> (the swiotlb part and the video1394 part), add short descriptions and
> your Signed-off-by: and repost? The swiotlb part should certainly go to
> linux-kernel@vger.kernel.org, discuss@x86-64.org, Andrew Morton
> <akpm@linux-foundation.org>. (Also Cc: linux1394-devel to keep us up to
> date.)

Yes, I will do that.  Somebody actually submitted the swiotlb patch
about a month ago as part of a larger patch, but I haven't seen it
committed anywhere.  Perhaps it got overlooked.  Does etiquette say I
should just remind people about that previous patch, or should I just
resubmit this one-liner patch?

I'm also debating whether I should write a patch to get rid of vmalloc()
in dma.c and submit it together.  Doing so would make sure swiotlb is
never actually used by ieee1394 code.

-David




