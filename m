From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [PATCH] ohci1394.c - Correct kmalloc usage in interrupt
Message-ID: <20041206205205.GD18486@phunnypharm.org>
References: <20041206140010.3d19aeef.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20041206140010.3d19aeef.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 14:10:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, Parag Warudkar <kernel-stuff@comcast.net>

By all means.

On Mon, Dec 06, 2004 at 02:00:10PM -0800, Andrew Morton wrote:
> 
> I'm inclined to merge this into 2.6.10, unless told otherwise...
> 
> (Parag, your email client converts tabs to spaces - please fix that next
> time).
> 
> 
> Begin forwarded message:
> 
> Date: Sun, 5 Dec 2004 13:42:53 -0500
> From: Parag Warudkar <kernel-stuff@comcast.net>
> To: bcollins@debian.org
> Cc: linux-kernel@vger.kernel.org
> Subject: [PATCH] ohci1394.c - Correct kmalloc usage in interrupt
> 
> 
> alloc_dma_rcv_ctx is called in interrupt and Kernel Spinlock debugging code cribs about it via "Debug: sleeping function called in interrupt context". See sample stack traces below.
> The patch below corrects ohci1394.c to use GFP_ATOMIC instead of GFP_KERNEL. Tested to work fine with 2 different Camcorder devices for fairly long periods and connect/disconnects.
> 
> Parag
> 
> ===================================================
> DMESG
> 
>  ----------------------------
>  ieee1394: raw1394: /dev/raw1394 device initialized
>  ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
>  ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0800460102e81a7c]
>  ieee1394: Node changed: 0-00:1023 -> 0-01:1023
>  Debug: sleeping function called from invalid context at mm/slab.c:2063
>  in_atomic():0[expected: 0], irqs_disabled():1
>   [<0211cbcb>] __might_sleep+0x7d/0x8a
>   [<0214bf9f>] __kmalloc+0x42/0x7d
>   [<32b9abf2>] alloc_dma_rcv_ctx+0x5f/0x3a3 [ohci1394]
>   [<32b980ad>] ohci_devctl+0x1dc/0x799 [ohci1394]
>   [<0215222e>] follow_page_pte+0xec/0xfd
>   [<32bec615>] hpsb_listen_channel+0x3f/0x46 [ieee1394]
>   [<32ddd2ac>] handle_iso_listen+0x11c/0x268 [raw1394]
>   [<32de0c47>] state_connected+0xf1/0x1c7 [raw1394]
>   [<32de0d9b>] raw1394_write+0x7e/0x92 [raw1394]
>   [<02165c82>] vfs_write+0xb6/0xe2
>   [<02165d4c>] sys_write+0x3c/0x62
> ===================================================
> 
> PATCH
> ===================================================
> Signed-off-by: Parag Warudkar <kernel-stuff@comcast.net>
> 
> --- linux-mod/drivers/ieee1394/ohci1394.c.orig  2004-12-05 13:21:27.419193936 -0500
> +++ linux-mod/drivers/ieee1394/ohci1394.c       2004-12-05 13:28:36.011038072 -0500
> @@ -2933,8 +2933,8 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci,
>         d->ctrlClear = 0;
>         d->cmdPtr = 0;
> 
> -       d->buf_cpu = kmalloc(d->num_desc * sizeof(quadlet_t*), GFP_KERNEL);
> -       d->buf_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_KERNEL);
> +       d->buf_cpu = kmalloc(d->num_desc * sizeof(quadlet_t*), GFP_ATOMIC);
> +       d->buf_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_ATOMIC);
> 
>         if (d->buf_cpu == NULL || d->buf_bus == NULL) {
>                 PRINT(KERN_ERR, "Failed to allocate dma buffer");
> @@ -2945,8 +2945,8 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci,
>         memset(d->buf_bus, 0, d->num_desc * sizeof(dma_addr_t));
> 
>         d->prg_cpu = kmalloc(d->num_desc * sizeof(struct dma_cmd*),
> -                            GFP_KERNEL);
> -       d->prg_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_KERNEL);
> +                            GFP_ATOMIC);
> +       d->prg_bus = kmalloc(d->num_desc * sizeof(dma_addr_t), GFP_ATOMIC);
> 
>         if (d->prg_cpu == NULL || d->prg_bus == NULL) {
>                 PRINT(KERN_ERR, "Failed to allocate dma prg");
> @@ -2956,7 +2956,7 @@ alloc_dma_rcv_ctx(struct ti_ohci *ohci,
>         memset(d->prg_cpu, 0, d->num_desc * sizeof(struct dma_cmd*));
>         memset(d->prg_bus, 0, d->num_desc * sizeof(dma_addr_t));
> 
> -       d->spb = kmalloc(d->split_buf_size, GFP_KERNEL);
> +       d->spb = kmalloc(d->split_buf_size, GFP_ATOMIC);
> 
>         if (d->spb == NULL) {
>                 PRINT(KERN_ERR, "Failed to allocate split buffer");
> 



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



