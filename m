Date: Thu, 2 Jun 2011 14:28:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: remove superfluous posted write flushes
Message-ID: <20110602142814.70656678@stein>
In-Reply-To: <4DD0BFC2.1060601@ladisch.de>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de> <4DBE5E64.4060004@ladisch.de>
	<98F446A1-21F4-467F-BD7B-15C1E794C358@mhlabs.com>
	<4DD0BFC2.1060601@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 16 Clemens Ladisch wrote:
> The call to flush_writes() in context_stop() is superfluous because
> another register read is done immediately afterwards.
> 
> The call to flush_writes() in ar_context_run() does not need to be done
> individually for each AR context, so move it to ohci_enable().  This
> also makes ohci_enable() clearer because it no longer depends on a side
> effect of ar_context_run() to flush its own register writes.
> 
> Finally, the setting of a context's wake bit does not need to be flushed
> because neither the driver logic nor the API require the CPU to wait for
> this action.  This removes the last MMIO reads from the packet queueing
> code paths.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/ohci.c |   14 +++++---------
>  1 file changed, 5 insertions(+), 9 deletions(-)

Committed to linux1394-2.6.git master.

Side note on context_stop:

> @@ -1201,7 +1199,6 @@ static void context_stop(struct context
>  
>  	reg_write(ctx->ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
>  	ctx->running = false;
> -	flush_writes(ctx->ohci);
>  
>  	for (i = 0; i < 10; i++) {
>  		reg = reg_read(ctx->ohci, CONTROL_SET(ctx->regs));

I checked the behaviour of a few cards on my AMD RS780 based PC.  The two
AT context stops in bus_reset_tasklet basically always finish at i = 0
since these contexts were idle most of the time in my tests.  (I didn't set
up a busy AT test case.)

IR context stop also finishes at i = 0 with XIO2213A and FW643e, also
usually with TSB43AB22A except for a single occasion on the latter with i
= 1.  On JMB381, NEC Orangelink, VT6306, it takes i = 1.

The i = 1 cases remain also after this micro-optimization:

 	for (i = 0; i < 10; i++) {
 		reg = reg_read(ctx->ohci, CONTROL_SET(ctx->regs));
 		if ((reg & CONTEXT_ACTIVE) == 0)
 			return;
 
-		mdelay(1);
+		if (i)
+			mdelay(1);
 	}
 	fw_error("Error: DMA context still active (0x%08x)\n", reg);
 }

Does this matter?  I guess not.
-- 
Stefan Richter
-=====-==-== -==- ---=-
http://arcgraph.de/sr/



