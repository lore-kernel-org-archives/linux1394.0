From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: kernel 2.6.4-rc2
Message-ID: <Pine.LNX.4.58.0403091036280.26532@wormwood.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 07:59:12 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I was just trying out the video1394 modules on kernel 2.6.4-rc2.  After
running my program and looking at the dmesg's.  I see lots of messages
like the ones beneath my signature below.

What causes this output?  Is it something going wrong or is it just
debugging information?  How do I turn it off?  When I compiled the kernel,
I didn't enable the kernel debugging nor did I enable the excessive
debbuging option in the ieee1394 subsystem.

Any help would be great.

Thanks,

-- Andrew


Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<c010be94>] common_interrupt+0x18/0x20
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c016eada>] poll_freewait+0x3a/0x50
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c027f232>] dma_pool_destroy+0x22/0x160
 [<f898eaf6>] free_dma_rcv_ctx+0x96/0x120 [ohci1394]
 [<f898c2f9>] ohci_devctl+0x529/0x5e0 [ohci1394]
 [<c011edca>] schedule+0x33a/0x5a0
 [<f89ed15b>] hpsb_unlisten_channel+0x3b/0x60 [ieee1394]
 [<f89abda6>] handle_iso_listen+0x136/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at mm/slab.c:1903
in_atomic():1, irqs_disabled():1
Call Trace:
 [<c01204cb>] __might_sleep+0xab/0xd0
 [<c01457a8>] __kmalloc+0x88/0x90
 [<f898ebde>] alloc_dma_rcv_ctx+0x5e/0x3e0 [ohci1394]
 [<c031fc49>] sock_aio_read+0xd9/0xe0
 [<f898c162>] ohci_devctl+0x392/0x5e0 [ohci1394]
 [<c0320319>] sock_poll+0x29/0x40
 [<f89ed0fd>] hpsb_listen_channel+0x3d/0x60 [ieee1394]
 [<f89abd28>] handle_iso_listen+0xb8/0x170 [raw1394]
 [<f89aee9e>] state_connected+0x11e/0x2c0 [raw1394]
 [<f89ab021>] __alloc_pending_request+0x21/0x50 [raw1394]
 [<f89af138>] raw1394_write+0xf8/0x150 [raw1394]
 [<c015afac>] vfs_write+0xbc/0x130
 [<c015b0d2>] sys_write+0x42/0x70
 [<c010b4d5>] sysenter_past_esp+0x52/0x71




