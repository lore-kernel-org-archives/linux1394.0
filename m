Date: Mon, 9 Apr 2012 18:26:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire-cdev: DMA synchronization mismatch
Message-ID: <20120409182623.2e3f5646@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

fw_device_op_mmap()'s decision for a DMA direction can go wrong.  I just got
this after a libdc1394 update on a PC with DMA mapping API debugging turned on:

Apr  9 17:56:14 mini WARNING: at lib/dma-debug.c:989 check_sync+0x2e4/0x508()
Apr  9 17:56:14 mini Hardware name: Macmini1,1
Apr  9 17:56:14 mini firewire_ohci 0000:03:03.0: DMA-API: device driver syncs DMA memory with different direction [device address=0x00000000316e3000] [size=4096 bytes] [mapped with DMA_TO_DEVICE] [synced with DMA_FROM_DEVICE]
Apr  9 17:56:14 mini Modules linked in: firewire_ohci firewire_core netconsole nfs lockd sunrpc rtc sr_mod cdrom sg applesmc snd_hda_codec_idt input_polldev coretemp i2c_i801 snd_hda_intel snd_hda_codec snd_pcm snd_timer sky2 snd snd_page_alloc
Apr  9 17:56:14 mini Pid: 12837, comm: coriander Not tainted 3.4.0-rc2 #3
Apr  9 17:56:14 mini Call Trace:
Apr  9 17:56:14 mini [<c10219e4>] warn_slowpath_common+0x65/0x7a
Apr  9 17:56:14 mini [<c1111b32>] ? check_sync+0x2e4/0x508
Apr  9 17:56:14 mini [<c1021a5d>] warn_slowpath_fmt+0x26/0x2a
Apr  9 17:56:14 mini [<c1111b32>] check_sync+0x2e4/0x508
Apr  9 17:56:14 mini [<c1286c83>] ? _raw_spin_lock_irqsave+0x35/0x3e
Apr  9 17:56:14 mini [<c1111d9d>] debug_dma_sync_single_range_for_device+0x47/0x49
Apr  9 17:56:14 mini [<c1286c83>] ? _raw_spin_lock_irqsave+0x35/0x3e
Apr  9 17:56:14 mini [<f8aa83c9>] ohci_queue_iso+0x3af/0x59c [firewire_ohci]
Apr  9 17:56:14 mini [<c1006b28>] ? text_poke_smp_batch+0x37/0x37
Apr  9 17:56:14 mini [<f82f0089>] fw_iso_context_queue+0xe/0x13 [firewire_core]
Apr  9 17:56:14 mini [<f82ede19>] ioctl_queue_iso+0x269/0x2ef
Apr  9 17:56:14 mini [<c10549df>] ? lock_release_non_nested+0x88/0x245
Apr  9 17:56:14 mini [<c107faf6>] ? might_fault+0x42/0x7c
Apr  9 17:56:14 mini [<c107faf6>] ? might_fault+0x42/0x7c
Apr  9 17:56:14 mini [<c110703e>] ? _copy_from_user+0x39/0x4d
Apr  9 17:56:14 mini [<f82ee6d5>] fw_device_op_ioctl+0xa1/0xcc [firewire_core]
Apr  9 17:56:14 mini [<f82ee634>] ? ioctl_get_info+0x186/0x186 [firewire_core]
Apr  9 17:56:14 mini [<c109f025>] do_vfs_ioctl+0x47d/0x4b3
Apr  9 17:56:14 mini [<c10939fc>] ? fget_light+0x4c/0xd0
Apr  9 17:56:14 mini [<c109f089>] sys_ioctl+0x2e/0x49
Apr  9 17:56:14 mini [<c1287b90>] sysenter_do_call+0x12/0x36
Apr  9 17:56:14 mini ---[ end trace 09babbb7695bf21b ]---
Apr  9 17:56:14 mini Mapped at:
Apr  9 17:56:14 mini [<c11127cb>] debug_dma_map_page+0x4e/0x106
Apr  9 17:56:14 mini [<f82f050b>] fw_iso_buffer_init+0xbf/0x1e8 [firewire_core]
Apr  9 17:56:14 mini [<f82ed0d2>] fw_device_op_mmap+0x80/0xaf [firewire_core]
Apr  9 17:56:14 mini [<c1085201>] mmap_region+0x1c9/0x37b
Apr  9 17:56:14 mini [<c10855e7>] do_mmap_pgoff+0x234/0x27a

This code in fw_device_op_mmap...

	if (vma->vm_flags & VM_WRITE)
		direction = DMA_TO_DEVICE;
	else
		direction = DMA_FROM_DEVICE;

...is of course bogus.  Looks like we need to split fw_iso_buffer_init
into an allocation part (to be called in fw_device_op_mmap) and a DMA
mapping part (to be called in fw_device_op_mmap or in
ioctl_create_iso_context, whichever of the two is called last, so
that it is known whether the buffer is going to be used for reception
or transmission).
-- 
Stefan Richter
-=====-===-- -=-- -=--=
http://arcgraph.de/sr/



