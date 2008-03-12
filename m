Message-ID: <47D7C35D.3030408@s5r6.in-berlin.de>
Date: Wed, 12 Mar 2008 12:49:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: fw-ohci DMA mapping (was Re: Race between fw_send_request and
	fw_flush_transactions?)
References: <200803080239.20048.jwilson@redhat.com>	<200803112311.36172.jwilson@redhat.com>	<1205292781.12500.7.camel@pisces.mit.edu>
	<200803120038.00488.jwilson@redhat.com>
In-Reply-To: <200803120038.00488.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> On Tuesday 11 March 2008 11:33:01 pm David Moore wrote:
>> If I'm not mistaken, it looks like ar_context_tasklet() is missing a
>> call to dma_sync_single_for_cpu().
...
>> It might be worth converting that memory to use coherent DMA anyway,
>> which would eliminate the need for the syncs.  Probably a waste for a
>> single page.

The AR DMA's INPUT_MORE descriptor is concurrently read and written by
the CPU and the PCI device.  The first 3x32 bits are written by the CPU,
the last 2x16 bits are written by the PCI device.

This could be implemented with dma_map_single() and
dma_sync_single_for_XXX() but it would be a waste.

> ...punted and went with dma_alloc_coherent(), which worked perfectly the
> first try.

A coherent allocation is IMO the way to go, at least for the context
program.  Maybe the AR buffers could be split off and mapped with
dma_map_single(..., DMA_FROM_DEVICE) but I don't know if this brings any
benefits.

> Thanks much for the pointer! Been digging around all over the place the
> past few days trying to figure out why I was having such issues...

Here I have to apologize.  I noticed the very same bug long ago in
fw-sbp2 (CPU accessing DMA buffers after they were mapped for the PCI
device/ before they were synced for the CPU) and fixed it there.  Also I
became aware of this AR DMA bug in fw-ohci when David submitted his
patch "Dynamically allocate buffers for DMA descriptors" for isochronous
contexts (which also touched the AT contexts).  I should have attempted
to fix the AR DMA bug right away, or I should have at least opened a
bugzilla entry, like I often do for bugs which I suspect won't be fixed
right away.

So, if I had made a note of this bug and if I had known that your
non-working laptop is EM64T, I might have been able to save you a lot of
time.  :-(

Also, since David fixed a similar problem in video1394 more than a year
ago we knew that we can't afford sloppy programming in this regard
anymore even on commodity hardware.

> I'll probably submit this as a formal patch tomorrow, if it passes
> initial muster and testing.
> 
> Here's the current diff:

Thanks for working on this.
-- 
Stefan Richter
-=====-==--- --== -==--
http://arcgraph.de/sr/



