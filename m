Subject: Out of memory on packet storm
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Message-Id: <1087303700.8716.11.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 15 05:49:11 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Hi,

just a question on the subsystem/ohci1394 driver.

If i do fake reads addressed to a ohci card (lets says read quadlet of
an high address) the packet is recieved and the subsystem is called to
process the read. In my case the address is not readable, i get an
address error, but thats not the point. After a while of reading the
system cant alloc more pages, because the skb's are not freed fast
enought or not freed at all (thats my guess). 

Does anybody has thinked about this problem, and, how can i prevent it.
For example, if the above guess is right, to priorize the
dma_trm_tasklet higher... ?

Any ideas?

The ohci1394 module print out "Waking dma ctx=0 ... processing is
probably to slow" so, the error is detected, it isnt a real bug. ;)

Here are a snippet from proc/slabinfo

size-512 573162 573167 524 7 1 : tunables 32 16 0 : slabdata 81881 81881
0 : globalstat 581610 573162 82148 40 0 4 39 : cpustat 3820519 214465
3329448 527

Here is the call trace i get (but they change from time to time)

pdflush: page allocation failure. order:0, mode:0x20
Call Trace:
[<c013ea1c>] __alloc_pages+0x321/0x323
[<c0116d49>] smp_local_timer_interrupt+0x13/0xa5
[<c013ea93>] __get_free_pages+0x22/0x3f
[<c0142480>] cache_alloc_refill+0x3f7/0x801
[<c0142a38>] __kmalloc+0x1ae/0x1c2
[<c02a0cbe>] alloc_skb+0xdf/0xe1
[<c02a0c27>] alloc_skb+0x48/0xe1
[<f0d03d44>] hpsb_alloc_packet+0x47/0xb2 [ieee1394]
[<f0d03dc6>] create_reply_packet+0x17/0x62 [ieee1394]
[<f0d04160>] hpsb_packet_received+0x34f/0x810 [ieee1394]
[<c010c7f1>] end_8259A_irq+0x2b/0x2d
[<c010a5f2>] do_IRQ+0xde/0x174
[<c01088d0>] common_interrupt+0x18/0x20
[<f0c1ec50>] dma_rcv_tasklet+0x349/0x557 [ohci1394]
[<c01088d0>] common_interrupt+0x18/0x20
[<c0214bca>] acpi_hw_low_level_read+0x5e/0xa1
[<c0214bca>] acpi_hw_low_level_read+0x5e/0xa1
[<f0c225ac>] ohci_irq_handler+0x6e1/0x8e6 [ohci1394]
[<c01225f7>] tasklet_action+0x3b/0x6a
[<c01228ce>] do_softirq+0x57/0xa1
[<c010a62d>] do_IRQ+0x119/0x174
[<c01088d0>] common_interrupt+0x18/0x20
[<c0138ed7>] page_waitqueue+0x27/0x2d
[<c0139871>] unlock_page+0xc/0x3a
[<c015a845>] __block_write_full_page+0x1f9/0x39a
[<c015d95c>] blkdev_get_block+0x0/0x4d
[<c015aa8d>] block_write_full_page+0xa7/0xaf
[<c015de0b>] blkdev_writepage+0x20/0x22
[<c015d95c>] blkdev_get_block+0x0/0x4d
[<c0173253>] mpage_writepages+0x1a7/0xadc
[<f0c225ac>] ohci_irq_handler+0x6e1/0x8e6 [ohci1394]
[<c0214bca>] acpi_hw_low_level_read+0x5e/0xa1
[<c015ddeb>] blkdev_writepage+0x0/0x22
[<f0c225ac>] ohci_irq_handler+0x6e1/0x8e6 [ohci1394]
[<c01225f7>] tasklet_action+0x3b/0x6a
[<c015ddce>] generic_writepages+0x20/0x22
[<c013f1ed>] do_writepages+0x1f/0x37
[<c017294e>] __writeback_single_inode+0xa1/0x218
[<c0172d78>] sync_sb_inodes+0x14c/0x238
[<c0172fa8>] writeback_inodes+0x2f/0x5c
[<c013f40e>] background_writeout+0x74/0xab
[<c013f914>] pdflush+0xa1/0x17d
[<c013f39a>] background_writeout+0x0/0xab
[<c012f4f2>] kthread+0xc3/0xeb
[<c013f873>] pdflush+0x0/0x17d
[<c012f42f>] kthread+0x0/0xeb
[<c0106005>] kernel_thread_helper+0x5/0xb

Bye...
Dan






