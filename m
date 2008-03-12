From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Race between fw_send_request and fw_flush_transactions?
Date: Wed, 12 Mar 2008 00:38:00 -0400
References: <200803080239.20048.jwilson@redhat.com>
	<200803112311.36172.jwilson@redhat.com>
	<1205292781.12500.7.camel@pisces.mit.edu>
In-Reply-To: <1205292781.12500.7.camel@pisces.mit.edu>
MIME-Version: 1.0
Message-Id: <200803120038.00488.jwilson@redhat.com>
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 11 March 2008 11:33:01 pm David Moore wrote:
> On Tue, 2008-03-11 at 23:11 -0400, Jarod Wilson wrote:
> > So as it turns out, its not actually a race between fw_send_request() and
> > fw_flush_transactions(). The latter is doing just the right thing, as my
> > laptop is actually falling down in ar_context_tasklet(), because its been
> > handed a descriptor with a res_count that hasn't been updated at all...
> > Exactly *why* that is happening is still to be determined.
>
> If I'm not mistaken, it looks like ar_context_tasklet() is missing a
> call to dma_sync_single_for_cpu().  The descriptor is probably ending up
> in a bounce buffer with your 4GB of RAM, and that's why GRP_DMA also
> solves it.

Ah, interesting... Just did a bit of reading on DMA_BIDIRECTIONAL, definitely would seem a 
dma_sync_single_for_cpu() call is missing. Briefly tried implementing it, failed (I 
probably screwed something up somewhere), then...

> It might be worth converting that memory to use coherent DMA anyway,
> which would eliminate the need for the syncs.  Probably a waste for a
> single page.

...punted and went with dma_alloc_coherent(), which worked perfectly the first try. Thanks 
much for the pointer! Been digging around all over the place the past few days trying to 
figure out why I was having such issues... I'll probably submit this as a formal patch 
tomorrow, if it passes initial muster and testing.

Here's the current diff:

 drivers/firewire/fw-ohci.c |   12 ++----------
 1 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index 28ea78c..7ef1ed7 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -284,16 +284,10 @@ static int ar_context_add_page(struct ar_context *ctx)
 	dma_addr_t ab_bus;
 	size_t offset;
 
-	ab = (struct ar_buffer *) __get_free_page(GFP_ATOMIC);
-	if (ab == NULL)
+	ab = dma_alloc_coherent(dev, PAGE_SIZE, &ab_bus, GFP_ATOMIC);
+	if (!ab)
 		return -ENOMEM;
 
-	ab_bus = dma_map_single(dev, ab, PAGE_SIZE, DMA_BIDIRECTIONAL);
-	if (dma_mapping_error(ab_bus)) {
-		free_page((unsigned long) ab);
-		return -ENOMEM;
-	}
-
 	memset(&ab->descriptor, 0, sizeof(ab->descriptor));
 	ab->descriptor.control        = cpu_to_le16(DESCRIPTOR_INPUT_MORE |
 						    DESCRIPTOR_STATUS |
@@ -304,8 +298,6 @@ static int ar_context_add_page(struct ar_context *ctx)
 	ab->descriptor.res_count      = cpu_to_le16(PAGE_SIZE - offset);
 	ab->descriptor.branch_address = 0;
 
-	dma_sync_single_for_device(dev, ab_bus, PAGE_SIZE, DMA_BIDIRECTIONAL);
-
 	ctx->last_buffer->descriptor.branch_address = cpu_to_le32(ab_bus | 1);
 	ctx->last_buffer->next = ab;
 	ctx->last_buffer = ab;


-- 
Jarod Wilson
jwilson@redhat.com



