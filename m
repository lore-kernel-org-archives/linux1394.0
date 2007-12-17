Message-ID: <59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>
Date: Mon, 17 Dec 2007 17:41:15 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: fw-ohci: v2 Dynamically allocate buffers for
	DMA descriptors
In-Reply-To: <1197868123.4549.16.camel@pisces.mit.edu>
MIME-Version: 1.0
References: <1197868123.4549.16.camel@pisces.mit.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 17, 2007 12:08 AM, David Moore <dcm@mit.edu> wrote:
> This is the second version of my patch that replaces a fixed-length
> buffer for DMA descriptors with a dynamically allocated linked-list of
> buffers.

Thanks for looking into this David.  One issue that this doesn't
address is how do you limit the amount of space user space can
allocate?  With this, you can easily DoS the system by just queueing
up an unlimited number of packets.  Overall, the patch looks good.  I
typically avoid free lists and just use kalloc/kfree all the time as
it's simpler and the SL*B allocator is fast enough these days.
Looking at your patch, though, maintaining the free-lists looks simple
enough.  And more importantly, since both userspace and the tasklet
are touching the same linked list, you have to have locking, not using
the free list wouldn't eliminate that.

> I have fixed the whitespace issues and added a spinlock to protect the
> list pointers.  I chose not to use the ohci->lock for this purpose
> because that lock might already be held when constructing the DMA
> program.  Instead, I use a per-context lock whose sole purpose is to
> protect the buffer list.

One of the things that got out of hand with the old stack was the
locking.  Introducing more locks is going down that road and I really
want to keep things simple in juju.  Just use tasklet_disable() when
you build the programs to lock out the tasklet, and don't do anything
in the tasklet.

More comments below.

> Signed-off-by: David Moore <dcm@acm.org>
> ---
>  drivers/firewire/fw-ohci.c |  212 ++++++++++++++++++++++++++++----------------
>  1 files changed, 135 insertions(+), 77 deletions(-)
>
> diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
> index 2d49897..9441b81 100644
> --- a/drivers/firewire/fw-ohci.c
> +++ b/drivers/firewire/fw-ohci.c
> @@ -98,17 +98,42 @@ struct context;
>  typedef int (*descriptor_callback_t)(struct context *ctx,
>                                      struct descriptor *d,
>                                      struct descriptor *last);
> -struct context {
> -       struct fw_ohci *ohci;
> -       u32 regs;
>
> +/* A buffer that contains a block of DMA-able coherent memory used for
> + * storing a portion of a DMA descriptor program. */
> +struct descriptor_buffer {
> +       struct list_head list;
>         struct descriptor *buffer;
>         dma_addr_t buffer_bus;
>         size_t buffer_size;
> -       struct descriptor *head_descriptor;
> -       struct descriptor *tail_descriptor;
> -       struct descriptor *tail_descriptor_last;
> -       struct descriptor *prev_descriptor;
> +       size_t used;
> +};
> +
> +struct context {
> +       struct fw_ohci *ohci;
> +       u32 regs;
> +
> +       /* List of page-sized buffers for storing DMA descriptors.  Head of
> +        * list contains buffers in use and tail of list contains free
> +        * buffers. */
> +       struct list_head buffer_list;
> +       /* Lock to protect the integrity of the linked-list.  The head of the
> +        * list is only read or written in the tasklet so it is safe, but the
> +        * tail of the list by updated by either the tasklet or user-space,
> +        * thus requiring a lock. */
> +       spinlock_t list_lock;
> +
> +       /* Pointer to a buffer inside buffer_list that contains the tail
> +        * end of the current DMA program. */
> +       struct descriptor_buffer *buffer_tail;
> +
> +       /* The descriptor containing the branch address of the first
> +        * descriptor that has not yet been filled by the device. */
> +       struct descriptor *last;
> +
> +       /* The last descriptor in the DMA program.  It contains the branch
> +        * address that must be updated upon appending a new descriptor. */
> +       struct descriptor *prev;
>
>         descriptor_callback_t callback;
>
> @@ -197,8 +222,6 @@ static inline struct fw_ohci *fw_ohci(struct fw_card *card)
>  #define SELF_ID_BUF_SIZE               0x800
>  #define OHCI_TCODE_PHY_PACKET          0x0e
>  #define OHCI_VERSION_1_1               0x010010
> -#define ISO_BUFFER_SIZE                        (64 * 1024)
> -#define AT_BUFFER_SIZE                 4096
>
>  static char ohci_driver_name[] = KBUILD_MODNAME;
>
> @@ -455,71 +478,100 @@ find_branch_descriptor(struct descriptor *d, int z)
>  static void context_tasklet(unsigned long data)
>  {
>         struct context *ctx = (struct context *) data;
> -       struct fw_ohci *ohci = ctx->ohci;
>         struct descriptor *d, *last;
>         u32 address;
>         int z;
> +       struct descriptor_buffer *desc;
>
> -       dma_sync_single_for_cpu(ohci->card.device, ctx->buffer_bus,
> -                               ctx->buffer_size, DMA_TO_DEVICE);
> -
> -       d    = ctx->tail_descriptor;
> -       last = ctx->tail_descriptor_last;
> -
> +       desc = list_entry(ctx->buffer_list.next,
> +                       struct descriptor_buffer, list);
> +       last = ctx->last;
>         while (last->branch_address != 0) {
> +               struct descriptor_buffer *old_desc = desc;
>                 address = le32_to_cpu(last->branch_address);
>                 z = address & 0xf;
> -               d = ctx->buffer + (address - ctx->buffer_bus) / sizeof(*d);
> +               address &= ~0xf;

This isn't necessary, of course, but I guess it's a nice thing to do.

> +
> +               /* If the branch address points to a buffer outside of the
> +                * current buffer, advance to the next buffer. */
> +               if (address < desc->buffer_bus ||
> +                               address - desc->buffer_bus >= desc->used)

This would be more readable if it said address >= desc->buffer_bus +
desc->used, as we're checking to see if address is within the bounds.

> +                       desc = list_entry(desc->list.next,
> +                                       struct descriptor_buffer, list);
> +               d = desc->buffer + (address - desc->buffer_bus) / sizeof(*d);
>                 last = find_branch_descriptor(d, z);
>
>                 if (!ctx->callback(ctx, d, last))
>                         break;
>
> -               ctx->tail_descriptor      = d;
> -               ctx->tail_descriptor_last = last;
> +               if (old_desc != desc) {
> +                       /* If we've advanced to the next buffer, move the
> +                        * previous buffer to the free list. */
> +                       old_desc->used = 0;
> +                       spin_lock_bh(&ctx->list_lock);
> +                       list_del(&old_desc->list);
> +                       list_add_tail(&old_desc->list, &ctx->buffer_list);
> +                       spin_unlock_bh(&ctx->list_lock);

Drop the spin_lock and just use tasklet_disable() when queueing.
Also: list_move_tail().

> +               }
> +               ctx->last = last;

Oh, right, ctx->tail_descriptor was redundant, we only need last. Nice cleanup.

>         }
>  }
>
> +/* Allocate a new buffer and add it to the list of free buffers for this
> + * context. */
> +static int
> +context_add_buffer(struct context *ctx)
> +{
> +       struct descriptor_buffer *desc;
> +
> +       desc = kzalloc(sizeof *desc, GFP_ATOMIC);
> +       if (!desc)
> +               return -ENOMEM;

I would put the struct descriptor_buffer in the top of the page to
avoid the extra (GFP_ATOMIC) allocation and eliminate an error path.
Should be easy enough, just initialize used to sizeof *desc and
buffer_size to PAGE_SIZE - sizeof *desc.

> +       desc->buffer = dma_alloc_coherent(ctx->ohci->card.device, PAGE_SIZE,
> +                       &desc->buffer_bus, GFP_ATOMIC);
> +       if (!desc->buffer) {
> +               kfree(desc);
> +               return -ENOMEM;
> +       }
> +       desc->buffer_size = PAGE_SIZE;
> +
> +       spin_lock_bh(&ctx->list_lock);
> +       list_add_tail(&desc->list, &ctx->buffer_list);
> +       spin_unlock_bh(&ctx->list_lock);
> +       return 0;
> +}
> +
>  static int
>  context_init(struct context *ctx, struct fw_ohci *ohci,
> -            size_t buffer_size, u32 regs,
> -            descriptor_callback_t callback)
> +            u32 regs, descriptor_callback_t callback)
>  {
>         ctx->ohci = ohci;
>         ctx->regs = regs;
> -       ctx->buffer_size = buffer_size;
> -       ctx->buffer = kmalloc(buffer_size, GFP_KERNEL);
> -       if (ctx->buffer == NULL)
> -               return -ENOMEM;
>
> -       tasklet_init(&ctx->tasklet, context_tasklet, (unsigned long)ctx);
> -       ctx->callback = callback;
> +       spin_lock_init(&ctx->list_lock);
>
> -       ctx->buffer_bus =
> -               dma_map_single(ohci->card.device, ctx->buffer,
> -                              buffer_size, DMA_TO_DEVICE);
> -       if (dma_mapping_error(ctx->buffer_bus)) {
> -               kfree(ctx->buffer);
> +       INIT_LIST_HEAD(&ctx->buffer_list);
> +       if (context_add_buffer(ctx) < 0)
>                 return -ENOMEM;
> -       }
>
> -       ctx->head_descriptor      = ctx->buffer;
> -       ctx->prev_descriptor      = ctx->buffer;
> -       ctx->tail_descriptor      = ctx->buffer;
> -       ctx->tail_descriptor_last = ctx->buffer;
> +       ctx->buffer_tail = list_entry(ctx->buffer_list.next,
> +                       struct descriptor_buffer, list);
> +
> +       tasklet_init(&ctx->tasklet, context_tasklet, (unsigned long)ctx);
> +       ctx->callback = callback;
>
>         /*
>          * We put a dummy descriptor in the buffer that has a NULL
>          * branch address and looks like it's been sent.  That way we
> -        * have a descriptor to append DMA programs to.  Also, the
> -        * ring buffer invariant is that it always has at least one
> -        * element so that head == tail means buffer full.
> +        * have a descriptor to append DMA programs to.
>          */
> -
> -       memset(ctx->head_descriptor, 0, sizeof(*ctx->head_descriptor));
> -       ctx->head_descriptor->control = cpu_to_le16(DESCRIPTOR_OUTPUT_LAST);
> -       ctx->head_descriptor->transfer_status = cpu_to_le16(0x8011);
> -       ctx->head_descriptor++;
> +       memset(ctx->buffer_tail->buffer, 0, sizeof(*ctx->buffer_tail->buffer));
> +       ctx->buffer_tail->buffer->control = cpu_to_le16(DESCRIPTOR_OUTPUT_LAST);
> +       ctx->buffer_tail->buffer->transfer_status = cpu_to_le16(0x8011);
> +       ctx->buffer_tail->used += sizeof(*ctx->buffer_tail->buffer);
> +       ctx->last = ctx->buffer_tail->buffer;
> +       ctx->prev = ctx->buffer_tail->buffer;
>
>         return 0;
>  }
> @@ -528,35 +580,44 @@ static void
>  context_release(struct context *ctx)
>  {
>         struct fw_card *card = &ctx->ohci->card;
> +       struct descriptor_buffer *desc, *tmp;
>
> -       dma_unmap_single(card->device, ctx->buffer_bus,
> -                        ctx->buffer_size, DMA_TO_DEVICE);
> -       kfree(ctx->buffer);
> +       list_for_each_entry_safe(desc, tmp, &ctx->buffer_list, list) {
> +               dma_free_coherent(card->device, desc->buffer_size,
> +                               desc->buffer, desc->buffer_bus);
> +               kfree(desc);
> +       }
>  }
>
>  static struct descriptor *
>  context_get_descriptors(struct context *ctx, int z, dma_addr_t *d_bus)
>  {
> -       struct descriptor *d, *tail, *end;
> -
> -       d = ctx->head_descriptor;
> -       tail = ctx->tail_descriptor;
> -       end = ctx->buffer + ctx->buffer_size / sizeof(*d);
> -
> -       if (d + z <= tail) {
> -               goto has_space;
> -       } else if (d > tail && d + z <= end) {
> -               goto has_space;
> -       } else if (d > tail && ctx->buffer + z <= tail) {
> -               d = ctx->buffer;
> -               goto has_space;
> -       }
> +       struct descriptor *d;
> +       struct descriptor_buffer *desc = ctx->buffer_tail;
>
> -       return NULL;
> +       if (z * sizeof(*d) > desc->buffer_size)
> +               return NULL;
>
> - has_space:
> +       if (z * sizeof(*d) > desc->buffer_size - desc->used) {
> +               /* No room for the descriptor in this buffer, so advance to the
> +                * next one. */
> +
> +               if (desc->list.next == &ctx->buffer_list) {
> +                       /* If there is no free buffer next in the list,
> +                        * allocate one. */
> +                       if (context_add_buffer(ctx) < 0)
> +                               return NULL;
> +               }
> +               spin_lock_bh(&ctx->list_lock);
> +               desc = list_entry(desc->list.next,
> +                               struct descriptor_buffer, list);
> +               spin_unlock_bh(&ctx->list_lock);
> +               ctx->buffer_tail = desc;
> +       }
> +
> +       d = desc->buffer + desc->used / sizeof(*d);
>         memset(d, 0, z * sizeof(*d));
> -       *d_bus = ctx->buffer_bus + (d - ctx->buffer) * sizeof(*d);
> +       *d_bus = desc->buffer_bus + desc->used;
>
>         return d;
>  }
> @@ -566,7 +627,7 @@ static void context_run(struct context *ctx, u32 extra)
>         struct fw_ohci *ohci = ctx->ohci;
>
>         reg_write(ohci, COMMAND_PTR(ctx->regs),
> -                 le32_to_cpu(ctx->tail_descriptor_last->branch_address));
> +                 le32_to_cpu(ctx->last->branch_address));
>         reg_write(ohci, CONTROL_CLEAR(ctx->regs), ~0);
>         reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN | extra);
>         flush_writes(ohci);
> @@ -576,15 +637,13 @@ static void context_append(struct context *ctx,
>                            struct descriptor *d, int z, int extra)
>  {
>         dma_addr_t d_bus;
> +       struct descriptor_buffer *desc = ctx->buffer_tail;
>
> -       d_bus = ctx->buffer_bus + (d - ctx->buffer) * sizeof(*d);
> -
> -       ctx->head_descriptor = d + z + extra;
> -       ctx->prev_descriptor->branch_address = cpu_to_le32(d_bus | z);
> -       ctx->prev_descriptor = find_branch_descriptor(d, z);
> +       d_bus = desc->buffer_bus + (d - desc->buffer) * sizeof(*d);
>
> -       dma_sync_single_for_device(ctx->ohci->card.device, ctx->buffer_bus,
> -                                  ctx->buffer_size, DMA_TO_DEVICE);
> +       desc->used += (z + extra) * sizeof(*d);
> +       ctx->prev->branch_address = cpu_to_le32(d_bus | z);
> +       ctx->prev = find_branch_descriptor(d, z);
>
>         reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
>         flush_writes(ctx->ohci);
> @@ -1565,8 +1624,7 @@ ohci_allocate_iso_context(struct fw_card *card, int type, size_t header_size)
>         if (ctx->header == NULL)
>                 goto out;
>
> -       retval = context_init(&ctx->context, ohci, ISO_BUFFER_SIZE,
> -                             regs, callback);
> +       retval = context_init(&ctx->context, ohci, regs, callback);
>         if (retval < 0)
>                 goto out_with_header;
>
> @@ -2010,10 +2068,10 @@ pci_probe(struct pci_dev *dev, const struct pci_device_id *ent)
>         ar_context_init(&ohci->ar_response_ctx, ohci,
>                         OHCI1394_AsRspRcvContextControlSet);
>
> -       context_init(&ohci->at_request_ctx, ohci, AT_BUFFER_SIZE,
> +       context_init(&ohci->at_request_ctx, ohci,
>                      OHCI1394_AsReqTrContextControlSet, handle_at_packet);
>
> -       context_init(&ohci->at_response_ctx, ohci, AT_BUFFER_SIZE,
> +       context_init(&ohci->at_response_ctx, ohci,
>                      OHCI1394_AsRspTrContextControlSet, handle_at_packet);
>
>         reg_write(ohci, OHCI1394_IsoRecvIntMaskSet, ~0);
> --
> 1.5.3.3
>
>
>
>
> -------------------------------------------------------------------------
> SF.Net email is sponsored by:
> Check out the new SourceForge.net Marketplace.
> It's the best place to buy or sell services
> for just about anything Open Source.
> http://ad.doubleclick.net/clk;164216239;13503038;w?http://sf.net/marketplace
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



