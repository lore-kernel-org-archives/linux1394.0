Subject: Re: Race between fw_send_request and fw_flush_transactions?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <200803112311.36172.jwilson@redhat.com>
References: <200803080239.20048.jwilson@redhat.com>
	<200803112311.36172.jwilson@redhat.com>
Date: Tue, 11 Mar 2008 23:33:01 -0400
Message-Id: <1205292781.12500.7.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2008-03-11 at 23:11 -0400, Jarod Wilson wrote:
> So as it turns out, its not actually a race between fw_send_request() and 
> fw_flush_transactions(). The latter is doing just the right thing, as my 
> laptop is actually falling down in ar_context_tasklet(), because its been 
> handed a descriptor with a res_count that hasn't been updated at all... 
> Exactly *why* that is happening is still to be determined.
> 

If I'm not mistaken, it looks like ar_context_tasklet() is missing a
call to dma_sync_single_for_cpu().  The descriptor is probably ending up
in a bounce buffer with your 4GB of RAM, and that's why GRP_DMA also
solves it.

It might be worth converting that memory to use coherent DMA anyway,
which would eliminate the need for the syncs.  Probably a waste for a
single page.

-David




