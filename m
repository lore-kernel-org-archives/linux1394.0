Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <476463F9.2050902@s5r6.in-berlin.de>
References: <1197665906.27951.26.camel@aries.csail.mit.edu>
	<476463F9.2050902@s5r6.in-berlin.de>
Date: Sat, 15 Dec 2007 23:16:18 -0500
Message-Id: <1197778578.27414.63.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2007-12-16 at 00:32 +0100, Stefan Richter wrote:
> OK, I tested it now with coriander and with dvgrab.  I did not encounter
> any regression.  On the other hand, I also didn't encounter the issue of
> too large DMA programs yet.

You can force a large DMA program in coriander by increasing the value
of "DMA ring buffer size" to something on the order of 30-40.  It should
work with my patch, but the capture will probably get stuck after a few
frames with the old code.

> I haven't had a detailed look at the patch yet.  Did you watch out for
> pitfalls WRT ordering of memory accesses?  Potential concurrency issues
> during list accesses?
> 

Yes, I will look over it again for potential concurrency issues.

> Also, there are a few whitespace deviations from the canonical coding
> style.  You can catch those with linux/scripts/checkpatch.pl.  (This
> script is sometimes wrong.)  I have a habit of doing minor whitespace
> adjustments on my own though before I commit to linux1394-2.6.git.

Okay, if I need to resubmit for concurrency problems, I will fix these
while I am at it.

Thanks,

David




