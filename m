From: Andrew Morton <akpm@osdl.org>
Subject: Fw: 2.6.6-rc2 - debug/trace messages
Message-Id: <20040423021857.2377273c.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 23 02:20:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Robert Gadsdon <robert@rgadsdon2.giointernet.co.uk>

hpsb_listen_channel() holds spin_lock_irq(&host_info_lock) while
calling into ohci_devctl()

Could I urge the 1394 developers to enable CONFIG_PREEMPT and
CONFIG_DEBUG_SPINLOCK_SLEEP while testing their code?  It will
pick these things up in a jiffy and the 1394 code does seem
rather prone to repeating the same mistake...



Begin forwarded message:

Date: Fri, 23 Apr 2004 10:11:28 +0100
From: Robert Gadsdon <robert@rgadsdon2.giointernet.co.uk>
To: linux kernel <linux-kernel@vger.kernel.org>
Subject: 2.6.6-rc2 - debug/trace messages


The following 'debug' traces from 2.6.6-rc2:

-------------------------------------------------------------------
Debug: sleeping function called from invalid context at mm/slab.c:1954
in_atomic():1, irqs_disabled():1
Call Trace:
  [<c011bf87>] __might_sleep+0xb7/0xe0
  [<c014335f>] __kmalloc+0x9f/0xb0
  [<f890dc84>] alloc_dma_rcv_ctx+0x64/0x3f0 [ohci1394]
  [<c014b2a4>] do_no_page+0x204/0x3d0
  [<f890b1ec>] ohci_devctl+0x3cc/0x640 [ohci1394]
  [<c014b6a6>] handle_mm_fault+0x106/0x1b0
  [<f89e8399>] hpsb_listen_channel+0x49/0x70 [ieee1394]
  [<f8989dbf>] handle_iso_listen+0xcf/0x1a0 [raw1394]
  [<f898ca56>] state_connected+0x116/0x2b0 [raw1394]
  [<f898cc7d>] raw1394_write+0x8d/0xe0 [raw1394]
  [<c015a678>] vfs_write+0xb8/0x130
  [<c015a7a2>] sys_write+0x42/0x70
  [<c0105dd9>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at 
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
  [<c011bf87>] __might_sleep+0xb7/0xe0
  [<c0269cf4>] dma_pool_destroy+0x24/0x140
  [<f890dbcb>] free_dma_rcv_ctx+0xcb/0x120 [ohci1394]
  [<f890b39e>] ohci_devctl+0x57e/0x640 [ohci1394]
  [<c01336e7>] unqueue_me+0x67/0xd0
  [<f89e83fc>] hpsb_unlisten_channel+0x3c/0x60 [ieee1394]
  [<f8989e53>] handle_iso_listen+0x163/0x1a0 [raw1394]
  [<f898ca56>] state_connected+0x116/0x2b0 [raw1394]
  [<f898cc7d>] raw1394_write+0x8d/0xe0 [raw1394]
  [<c015a678>] vfs_write+0xb8/0x130
  [<c015a7a2>] sys_write+0x42/0x70
  [<c0105dd9>] sysenter_past_esp+0x52/0x71

Debug: sleeping function called from invalid context at 
include/asm/semaphore.h:119
in_atomic():1, irqs_disabled():1
Call Trace:
  [<c011bf87>] __might_sleep+0xb7/0xe0
  [<c0269cf4>] dma_pool_destroy+0x24/0x140
  [<f890dbcb>] free_dma_rcv_ctx+0xcb/0x120 [ohci1394]
  [<f890b39e>] ohci_devctl+0x57e/0x640 [ohci1394]
  [<c01336e7>] unqueue_me+0x67/0xd0
  [<f89e83fc>] hpsb_unlisten_channel+0x3c/0x60 [ieee1394]
  [<f8989e53>] handle_iso_listen+0x163/0x1a0 [raw1394]
  [<f898ca56>] state_connected+0x116/0x2b0 [raw1394]
  [<f898cc7d>] raw1394_write+0x8d/0xe0 [raw1394]
  [<c015a678>] vfs_write+0xb8/0x130
  [<c015a7a2>] sys_write+0x42/0x70
  [<c0105dd9>] sysenter_past_esp+0x52/0x71
--------------------------------------------------------

The recent usb_uhci patch had been applied (to make Clie/visor sync work)

Apart from these debug/trace messages (which have not - so far - been 
repeated), the system appears to be working fine...

.............................
Robert Gadsdon
.............................
-
To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
the body of a message to majordomo@vger.kernel.org
More majordomo info at  http://vger.kernel.org/majordomo-info.html
Please read the FAQ at  http://www.tux.org/lkml/



