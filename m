Subject: Re: Firewire-net failures
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <1284005037.3214.6.camel@maxim-laptop>
References: <1284005037.3214.6.camel@maxim-laptop>
Date: Sun, 12 Sep 2010 01:29:04 +0200
Message-ID: <1284247744.15838.2.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Thu, 2010-09-09 at 07:03 +0300, Maxim Levitsky wrote: 
> Hi,
> 
> I recently enabled new firewire stack, and I am lucky enough to have two
> systems with firewire ports.
> 
> However, the firwire-net randomly oopses the system with random memory
> corruption
> 
> Like that:
> 
> 3>[  215.660034] firewire_net: fwnet_write_complete: failed: 11
> <3>[  217.750035] firewire_net: fwnet_write_complete: failed: 11
> <3>[  223.870805] BUG: using smp_processor_id() in preemptible [00000000] code: gconfd-2/2341
> <4>[  223.870839] caller is arch_trigger_all_cpu_backtrace_handler+0x1f/0xa0
> <4>[  223.870862] Pid: 2341, comm: gconfd-2 Tainted: P            2.6.36-rc3+ #149
> <4>[  223.870884] Call Trace:
> <4>[  223.870901]  [<ffffffff811e5862>] debug_smp_processor_id+0xd2/0xf0
> <4>[  223.870925]  [<ffffffff8101e93f>] arch_trigger_all_cpu_backtrace_handler+0x1f/0xa0
> <4>[  223.870950]  [<ffffffff81063887>] notifier_call_chain+0x47/0x90
> <4>[  223.870971]  [<ffffffff81063f2c>] __atomic_notifier_call_chain+0x6c/0xb0
> <4>[  223.870995]  [<ffffffff81063ec0>] ? __atomic_notifier_call_chain+0x0/0xb0
> <4>[  223.871019]  [<ffffffff81063f81>] atomic_notifier_call_chain+0x11/0x20
> <4>[  223.871041]  [<ffffffff81063fbe>] notify_die+0x2e/0x30
> <4>[  223.871061]  [<ffffffff81004b55>] do_general_protection+0x135/0x160
> <4>[  223.871085]  [<ffffffff813a7eaf>] general_protection+0x1f/0x30
> <4>[  223.871107]  [<ffffffff811745a8>] ? ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.871130]  [<ffffffff813a5b27>] ? down_read+0x47/0xa0
> <4>[  223.871150]  [<ffffffff813a5b27>] ? down_read+0x47/0xa0
> <4>[  223.871169]  [<ffffffff811745a8>] ? ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.871189]  [<ffffffff811745a8>] ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.871212]  [<ffffffff8116f4d9>] ? __ext4_journal_get_write_access+0x39/0x80
> <4>[  223.871236]  [<ffffffff81174b8f>] ext4_free_blocks+0x2ff/0xa60
> <4>[  223.871261]  [<ffffffff81395409>] ? kmemleak_alloc+0x59/0xd0
> <4>[  223.871282]  [<ffffffff8116ae27>] ? ext4_ext_truncate+0x157/0xa00
> <4>[  223.871304]  [<ffffffff8116b531>] ext4_ext_truncate+0x861/0xa00
> <4>[  223.871326]  [<ffffffff8117f75f>] ? do_get_write_access+0x49f/0x6a0
> <4>[  223.871350]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.871372]  [<ffffffff81157e78>] ext4_truncate+0x4b8/0x660
> <4>[  223.871394]  [<ffffffff811527a2>] ? ext4_mark_iloc_dirty+0x342/0x5d0
> <4>[  223.871417]  [<ffffffff8115338c>] ? ext4_mark_inode_dirty+0x8c/0x1f0
> <4>[  223.871440]  [<ffffffff81166d40>] ? ext4_journal_start_sb+0xf0/0x130
> <4>[  223.871462]  [<ffffffff81159418>] ext4_evict_inode+0x2c8/0x2f0
> <4>[  223.871484]  [<ffffffff810f50b2>] evict+0x22/0xb0
> <4>[  223.871501]  [<ffffffff810f5d15>] iput+0x1a5/0x2a0
> <4>[  223.871519]  [<ffffffff810f1608>] dentry_iput+0x98/0xf0
> <4>[  223.871537]  [<ffffffff810f16b9>] d_kill+0x59/0x80
> <4>[  223.871554]  [<ffffffff810f207e>] dput+0xae/0x1b0
> <4>[  223.871573]  [<ffffffff810ebbf2>] sys_renameat+0x202/0x270
> <4>[  223.871594]  [<ffffffff810362f1>] ? get_parent_ip+0x11/0x50
> <4>[  223.871614]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.871635]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.871657]  [<ffffffff810dd998>] ? sys_fchmodat+0x78/0x100
> <4>[  223.871676]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.871698]  [<ffffffff810ebc76>] sys_rename+0x16/0x20
> <4>[  223.871718]  [<ffffffff81002e2b>] system_call_fastpath+0x16/0x1b
> <0>[  223.871739] general protection fault: 0000 [#1] PREEMPT SMP 
> <0>[  223.871763] last sysfs file: /sys/devices/platform/coretemp.0/temp1_input
> <4>[  223.871783] CPU 1 
> <4>[  223.871790] Modules linked in: nvidia(P) nfsd exportfs nfs lockd nfs_acl auth_rpcgss dm_crypt sunrpc iwl3945 usb_storage ir_lirc_codec usb_libusual uvcvideo videodev iwlcore snd_hda_codec_realtek lirc_dev v4l2_compat_ioctl32 cpufreq_powersave ir_sony_decoder firewire_net cpufreq_conservative ir_jvc_decoder uhci_hcd mac80211 snd_hda_intel ehci_hcd snd_hda_codec cpufreq_userspace ir_rc6_decoder acpi_cpufreq joydev usbcore r852 ir_rc5_decoder sm_common snd_hwdep battery mperf ac iTCO_wdt coretemp firewire_ohci firewire_sbp2 ir_nec_decoder sdhci_pci nand snd_pcm cfg80211 nand_ids firewire_core sdhci mmc_core psmouse tg3 ene_ir r592 nand_ecc ir_core mtd memstick evdev snd_page_alloc libphy serio_raw sg dm_mirror dm_region_hash dm_log dm_mod thermal video
> <4>[  223.872079] 
> <4>[  223.872088] Pid: 2341, comm: gconfd-2 Tainted: P            2.6.36-rc3+ #149 Nettiling/Aspire 5720     
> <4>[  223.872114] RIP: 0010:[<ffffffff813a5b27>]  [<ffffffff813a5b27>] down_read+0x47/0xa0
> <4>[  223.872143] RSP: 0018:ffff8800781bb968  EFLAGS: 00010286
> <4>[  223.872162] RAX: 0000000000000000 RBX: 071e2ee7e0a508cc RCX: 0000000000000001
> <4>[  223.872186] RDX: 0000000000000000 RSI: 0000000000000000 RDI: 071e2ee7e0a50924
> <4>[  223.872209] RBP: ffff8800781bb988 R08: 0000000000000001 R09: 0000000000000000
> <4>[  223.872232] R10: ffffffff811745a8 R11: 0000000000000000 R12: 071e2ee7e0a50924
> <4>[  223.872255] R13: 000000000000019e R14: ffff88007d5d3880 R15: 0000000000001000
> <4>[  223.872279] FS:  00007ffbdda71700(0000) GS:ffff880002600000(0000) knlGS:0000000000000000
> <4>[  223.872305] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> <4>[  223.872325] CR2: 00007ffbdda8e000 CR3: 00000000781b1000 CR4: 00000000000006e0
> <4>[  223.872348] DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
> <4>[  223.872371] DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
> <4>[  223.872395] Process gconfd-2 (pid: 2341, threadinfo ffff8800781ba000, task ffff88007dea8000)
> <0>[  223.872418] Stack:
> <4>[  223.872426]  ffffffff811745a8 ffff88007f726d20 ffff8800781bba78 ffff8800377b7000
> <4>[  223.872453] <0> ffff8800781bb9e8 ffffffff811745a8 00000000000011fa 071e2ee7e0a5089c
> <4>[  223.872482] <0> ffff8800781bb9e8 ffffffff8116f4d9 ffff880056612468 ffff8800377b7000
> <0>[  223.872513] Call Trace:
> <4>[  223.872526]  [<ffffffff811745a8>] ? ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.872547]  [<ffffffff811745a8>] ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.872568]  [<ffffffff8116f4d9>] ? __ext4_journal_get_write_access+0x39/0x80
> <4>[  223.872592]  [<ffffffff81174b8f>] ext4_free_blocks+0x2ff/0xa60
> <4>[  223.872614]  [<ffffffff81395409>] ? kmemleak_alloc+0x59/0xd0
> <4>[  223.872634]  [<ffffffff8116ae27>] ? ext4_ext_truncate+0x157/0xa00
> <4>[  223.872656]  [<ffffffff8116b531>] ext4_ext_truncate+0x861/0xa00
> <4>[  223.872676]  [<ffffffff8117f75f>] ? do_get_write_access+0x49f/0x6a0
> <4>[  223.872699]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.872720]  [<ffffffff81157e78>] ext4_truncate+0x4b8/0x660
> <4>[  223.872741]  [<ffffffff811527a2>] ? ext4_mark_iloc_dirty+0x342/0x5d0
> <4>[  223.872764]  [<ffffffff8115338c>] ? ext4_mark_inode_dirty+0x8c/0x1f0
> <4>[  223.872786]  [<ffffffff81166d40>] ? ext4_journal_start_sb+0xf0/0x130
> <4>[  223.872807]  [<ffffffff81159418>] ext4_evict_inode+0x2c8/0x2f0
> <4>[  223.872827]  [<ffffffff810f50b2>] evict+0x22/0xb0
> <4>[  223.872845]  [<ffffffff810f5d15>] iput+0x1a5/0x2a0
> <4>[  223.872862]  [<ffffffff810f1608>] dentry_iput+0x98/0xf0
> <4>[  223.872880]  [<ffffffff810f16b9>] d_kill+0x59/0x80
> <4>[  223.872897]  [<ffffffff810f207e>] dput+0xae/0x1b0
> <4>[  223.872915]  [<ffffffff810ebbf2>] sys_renameat+0x202/0x270
> <4>[  223.872935]  [<ffffffff810362f1>] ? get_parent_ip+0x11/0x50
> <4>[  223.872955]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.872976]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.872998]  [<ffffffff810dd998>] ? sys_fchmodat+0x78/0x100
> <4>[  223.873017]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.873038]  [<ffffffff810ebc76>] sys_rename+0x16/0x20
> <4>[  223.873058]  [<ffffffff81002e2b>] system_call_fastpath+0x16/0x1b
> <0>[  223.873076] Code: 4c 8d 63 58 e8 6b f1 c8 ff 48 8b 45 08 45 31 c9 48 89 04 24 41 b8 01 00 00 00 b9 01 00 00 00 31 d2 31 f6 4c 89 e7 e8 b9 b6 cc ff <48> 8b 03 48 89 c2 48 83 c2 01 7e 07 f0 48 0f b1 13 75 f0 48 85 
> <1>[  223.873229] RIP  [<ffffffff813a5b27>] down_read+0x47/0xa0
> <4>[  223.873251]  RSP <ffff8800781bb968>
> <4>[  223.873269] ---[ end trace c5c1c29b04e288a6 ]---
> <0>[  223.873285] Kernel panic - not syncing: Fatal exception
> <4>[  223.873302] Pid: 2341, comm: gconfd-2 Tainted: P      D     2.6.36-rc3+ #149
> <4>[  223.873324] Call Trace:
> <4>[  223.873338]  [<ffffffff813a309b>] panic+0x96/0x1a3
> <4>[  223.873356]  [<ffffffff81041925>] ? kmsg_dump+0x125/0x140
> <4>[  223.873376]  [<ffffffff810073cc>] oops_end+0xcc/0xe0
> <4>[  223.873394]  [<ffffffff810075d6>] die+0x56/0x90
> <4>[  223.873412]  [<ffffffff81004b72>] do_general_protection+0x152/0x160
> <4>[  223.873433]  [<ffffffff813a7eaf>] general_protection+0x1f/0x30
> <4>[  223.873453]  [<ffffffff811745a8>] ? ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.873475]  [<ffffffff813a5b27>] ? down_read+0x47/0xa0
> <4>[  223.873494]  [<ffffffff813a5b27>] ? down_read+0x47/0xa0
> <4>[  223.873512]  [<ffffffff811745a8>] ? ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.873532]  [<ffffffff811745a8>] ext4_mb_load_buddy+0xb8/0x3a0
> <4>[  223.873554]  [<ffffffff8116f4d9>] ? __ext4_journal_get_write_access+0x39/0x80
> <4>[  223.873577]  [<ffffffff81174b8f>] ext4_free_blocks+0x2ff/0xa60
> <4>[  223.873598]  [<ffffffff81395409>] ? kmemleak_alloc+0x59/0xd0
> <4>[  223.873618]  [<ffffffff8116ae27>] ? ext4_ext_truncate+0x157/0xa00
> <4>[  223.873639]  [<ffffffff8116b531>] ext4_ext_truncate+0x861/0xa00
> <4>[  223.873659]  [<ffffffff8117f75f>] ? do_get_write_access+0x49f/0x6a0
> <4>[  223.873681]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.873702]  [<ffffffff81157e78>] ext4_truncate+0x4b8/0x660
> <4>[  223.873723]  [<ffffffff811527a2>] ? ext4_mark_iloc_dirty+0x342/0x5d0
> <4>[  223.873745]  [<ffffffff8115338c>] ? ext4_mark_inode_dirty+0x8c/0x1f0
> <4>[  223.873767]  [<ffffffff81166d40>] ? ext4_journal_start_sb+0xf0/0x130
> <4>[  223.873789]  [<ffffffff81159418>] ext4_evict_inode+0x2c8/0x2f0
> <4>[  223.873808]  [<ffffffff810f50b2>] evict+0x22/0xb0
> <4>[  223.873825]  [<ffffffff810f5d15>] iput+0x1a5/0x2a0
> <4>[  223.873842]  [<ffffffff810f1608>] dentry_iput+0x98/0xf0
> <4>[  223.873860]  [<ffffffff810f16b9>] d_kill+0x59/0x80
> <4>[  223.873877]  [<ffffffff810f207e>] dput+0xae/0x1b0
> <4>[  223.873895]  [<ffffffff810ebbf2>] sys_renameat+0x202/0x270
> <4>[  223.873915]  [<ffffffff810362f1>] ? get_parent_ip+0x11/0x50
> <4>[  223.873935]  [<ffffffff8103871d>] ? sub_preempt_count+0x9d/0xd0
> <4>[  223.873955]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.873976]  [<ffffffff810dd998>] ? sys_fchmodat+0x78/0x100
> <4>[  223.873995]  [<ffffffff813a7930>] ? _raw_spin_unlock+0x30/0x60
> <4>[  223.874016]  [<ffffffff810ebc76>] sys_rename+0x16/0x20
> <4>[  223.874035]  [<ffffffff81002e2b>] system_call_fastpath+0x16/0x1b
> <0>[  223.874077] Rebooting in 10 seconds..
> 
> The crashed system uses 2.6.36-rc3, and the other system uses 2.6.36-rc1
> 
> Best regards,
> 	Maxim Levitsky
> 
Any pointers?

Best regards,
Maxim Levitsky




