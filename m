Date: Wed, 10 Aug 2011 16:45:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire-ohci: DMA-API: device driver tries to free an invalid DMA
	memory address
Message-ID: <20110810164515.78a8f06d@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know:
Mads Kiilerich wrote at
https://bugzilla.redhat.com/show_bug.cgi?id=728185 :

abrt version: 2.0.5
cmdline:        BOOT_IMAGE=/vmlinuz-3.0.0-3.fc16.i686.PAE
root=/dev/mapper/VolGroup-lv_root32 ro nomodeset
kernel:         undefined
kernel_tainted: 512
kernel_tainted_long: Taint on warning.
reason:         WARNING: at lib/dma-debug.c:800 check_unmap+0x9c/0x67f()
time:           Thu Aug  4 11:51:49 2011

backtrace:
:WARNING: at lib/dma-debug.c:800 check_unmap+0x9c/0x67f()
:firewire_ohci 0000:05:00.0: DMA-API: device driver tries to free an invalid DMA memory address
:Modules linked in: firewire_ohci(+) firewire_core crc_itu_t radeon ttm drm_kms_helper drm i2c_algo_bit i2c_core
:Pid: 211, comm: modprobe Not tainted 3.0.0-1.fc16.i686.PAE #1
:Call Trace:
: [<c04463d4>] warn_slowpath_common+0x7c/0x91
: [<c05fcc3a>] ? check_unmap+0x9c/0x67f
: [<c05fcc3a>] ? check_unmap+0x9c/0x67f
: [<c0446474>] warn_slowpath_fmt+0x33/0x35
: [<c05fcc3a>] check_unmap+0x9c/0x67f
: [<c05eeb64>] ? trace_hardirqs_on_thunk+0xc/0x10
: [<c05eeb74>] ? trace_hardirqs_off_thunk+0xc/0x10
: [<c084f37d>] ? restore_all+0xf/0xf
: [<c04400d8>] ? rt_mutex_setprio+0xb2/0xf6
: [<c04464a1>] ? arch_local_irq_restore+0x5/0xb
: [<c05fd279>] debug_dma_free_coherent+0x5c/0x64
: [<f7a755ee>] dma_free_coherent+0x6a/0x8f [firewire_ohci]
: [<f7a77c9e>] ohci_enable+0x3c2/0x439 [firewire_ohci]
: [<f7a4d7c4>] fw_card_add+0x45/0x71 [firewire_core]
: [<f7a78e8d>] pci_probe+0x377/0x4a1 [firewire_ohci]
: [<c084f0b5>] ? _raw_spin_unlock_irqrestore+0x44/0x48
: [<c0605d78>] pci_device_probe+0x62/0xab
: [<c06a834e>] driver_probe_device+0x129/0x208
: [<c084dc14>] ? mutex_lock_nested+0x43/0x49
: [<c06a847c>] __driver_attach+0x4f/0x6b
: [<c06a753f>] bus_for_each_dev+0x42/0x6b
: [<c06a7f81>] driver_attach+0x1f/0x23
: [<c06a842d>] ? driver_probe_device+0x208/0x208
: [<c06a7c07>] bus_add_driver+0xcd/0x214
: [<c06a88c2>] driver_register+0x84/0xe3
: [<c05f2deb>] ? __raw_spin_lock_init+0x2d/0x4e
: [<c06064f0>] __pci_register_driver+0x4f/0xab
: [<f7a39000>] ? 0xf7a38fff
: [<f7a39000>] ? 0xf7a38fff
: [<f7a39017>] fw_ohci_init+0x17/0x1000 [firewire_ohci]
: [<c04030a2>] do_one_initcall+0x8c/0x146
: [<c04296cf>] ? set_memory_nx+0x38/0x3a
: [<f7a39000>] ? 0xf7a38fff
: [<f7a39000>] ? 0xf7a38fff
: [<c047cea1>] sys_init_module+0x14b9/0x16dd
: [<c085521f>] sysenter_do_call+0x12/0x38

comment:
:Booting an iMac from 64 bit EFI to 32 bit kernel 3.0.0-3.fc16.i686.PAE
:
:This happens while booting.
:
:(Machine is working through ssh, graphic works with nomodeset and fbdev, USB is completely dead.)

-- 
Stefan Richter
-=====-==-== =--- -=-=-
http://arcgraph.de/sr/



