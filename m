Date: Sun, 24 Jul 2011 00:02:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC] Moved bus_reset_tasklet into a workqueue. Doing so
	code in bus_reset_work may now sleep.
Message-ID: <20110724000239.62f4ac61@stein>
In-Reply-To: <4E2B33C5.2080001@gatzka.org>
References: <4E2B33C5.2080001@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jul 23 Stephan Gatzka wrote:
> --- a/drivers/firewire/core-topology.c
> +++ b/drivers/firewire/core-topology.c
> @@ -114,7 +114,7 @@ static struct fw_node *fw_node_create(u32 sid, int 
> port_count, int color)
>   	struct fw_node *node;
> 
>   	node = kzalloc(sizeof(*node) + port_count * sizeof(node->ports[0]),
> -		       GFP_ATOMIC);
> +		       GFP_KERNEL);
>   	if (node == NULL)
>   		return NULL;
> 

This is not possible yet.  fw_node_create is currently called from a
section that cannot sleep:

	fw_core_handle_bus_reset
		spin_lock_irqsave(&card->lock, flags);
		build_tree
			fw_node_create
		spin_unlock_irqrestore(&card->lock, flags);

So, leave core-topology.c unchanged for now.  Making use of non-atomic
calling context in fw_core_handle_bus_reset is going to be a nontrivial
effort with wide-spread changes in the driver stack.

(Besides, if this code can be changed at all to become able to sleep, I
think this gfp flag needs to become GP_NOIO, so that selfIDcomplete
handling and after it SBP-2 reconnection is able to make progress even if
the kernel decides to write dirty pages to an SBP-2 disk.)

> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
[...]
> @@ -856,7 +857,7 @@ static __le32 *handle_ar_packet(struct ar_context 
> *ctx, __le32 *buffer)
>   	 *
>   	 * Alas some chips sometimes emit bus reset packets with a
>   	 * wrong generation.  We set the correct generation for these
> -	 * at a slightly incorrect time (in bus_reset_tasklet).
> +	 * at a slightly incorrect time (in bus_reset_work).
>   	 */
>   	if (evt == OHCI1394_evt_bus_reset) {
>   		if (!(ohci->quirks & QUIRK_RESET_PACKET))

I'm wondering about that.  This quirk handling is subject to race
conditions as it is, and deferring it to a workqueue job is going to make
that worse.  However, I suppose it won't do too much harm to have the AR
generation updated yet another tiny bit later.

An alternative would be to have three-stage selfIDcomplete handling:
IRQ handler + tasklet + worklet.  But for now let's proceed with your
proposed conversion to IRQ handler + worklet and get it tested.

> @@ -3372,6 +3373,7 @@ static void pci_remove(struct pci_dev *dev)
>   	struct fw_ohci *ohci;
> 
>   	ohci = pci_get_drvdata(dev);
> +	cancel_work_sync(&ohci->bus_reset_work);
>   	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
>   	flush_writes(ohci);
>   	fw_core_remove_card(&ohci->card);
> 

This needs to go after the flush_writes.  Otherwise the irq_handler could
be called right after the cancel_work_sync and schedule the work again.

Otherwise, the patch looks good.  Haven't actually tested it yet though.
-- 
Stefan Richter
-=====-==-== -=== =-===
http://arcgraph.de/sr/



