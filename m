Message-ID: <47A38078.8010303@s5r6.in-berlin.de>
Date: Fri, 01 Feb 2008 21:26:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 9870] New: general protection fault loading and unloading
	modules
References: <bug-9870-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-9870-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to see.  If you want to comment on the bug, please add
bugme-daemon@bugzilla.kernel.org to the Cc list and keep the subject intact.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=9870
> 
>            Summary: general protection fault loading and unloading modules
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.24 + latest linux1394-git
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: jwilson@redhat.com
> 
> 
> Distribution: Fedora devel
> Hardware Environment: Athlon 64, Ti FireWire + Via VT6307 FireWire controllers
> Problem Description: general protection fault encountered loading and unloading
> modules.
> 
> Steps to reproduce:
> 
> [root@xantham ~]# while :
>> do
>> rmmod firewire-sbp2
>> rmmod firewire-ohci
>> modprobe firewire-ohci
>> rmmod firewire-sbp2
>> rmmod firewire-ohci
>> rmmod firewire-core
>> modprobe firewire-ohci
>> sleep 10
>> done
> 
> After a few loops, I got the following:
> 
> general protection fault: 0000 [1] SMP 
> CPU 0 
> Modules linked in: firewire_sbp2 firewire_ohci firewire_core radeon drm
> ipt_MASQUERADE iptable_nat nf_nat bridge rfcomm l2cap bluetooth autofs4 sunrpc
> nf_conntrack_ipv4 ipt_REJECT iptable_filter ip_tables nf_conntrack_ipv6
> xt_state nf_conntrack xt_tcpudp ip6t_ipv6header ip6t_REJECT ip6table_filter
> ip6_tables x_tables ipv6 cpufreq_ondemand dm_multipath parport_pc parport
> snd_intel8x0 snd_ac97_codec floppy ac97_bus snd_seq_dummy snd_seq_oss
> snd_seq_midi_event serio_raw snd_seq pcspkr snd_seq_device snd_pcm_oss
> crc_itu_t snd_mixer_oss k8temp hwmon snd_pcm snd_timer snd soundcore
> snd_page_alloc forcedeth i2c_nforce2 i2c_core button sr_mod sg cdrom pata_amd
> dm_snapshot dm_zero dm_mirror dm_mod shpchp sata_sil libata sd_mod scsi_mod
> ext3 jbd mbcache uhci_hcd ohci_hcd ehci_hcd
> Pid: 6, comm: events/0 Not tainted 2.6.24-9.fc9 #1
> RIP: 0010:[<ffffffff8818e2c0>]  [<ffffffff8818e2c0>]
> :firewire_core:fw_card_bm_work+0x1b9/0x292
> RSP: 0018:ffff81003fa1dd30  EFLAGS: 00010002
> RAX: 0000000000000001 RBX: ffff8100368e7518 RCX: 000000010009faa3
> RDX: 0000000000000001 RSI: 000000010009837e RDI: 0000000000020340
> RBP: ffff81003f9a7e18 R08: 0000000000000000 R09: 0000000000000001
> R10: ffffffff8818e132 R11: ffffffff8818f382 R12: ffff8100368e7000
> R13: ffff8100368e74a8 R14: 0000000000000286 R15: 6b6b6b6b6b6b6b6b
> FS:  00002aaaaaaca7b0(0000) GS:ffffffff813ee000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0018 ES: 0018 CR0: 000000008005003b
> CR2: 00002aaaaad5c000 CR3: 000000003a9b3000 CR4: 00000000000006a0
> DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
> DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
> Process events/0 (pid: 6, threadinfo ffff81003fa1c000, task ffff81003fa1a000)
> Stack:  ffffffff810a23bd ffff81003fa1a000 ffffffff81483cd8 0000000000000046
>  ffffffff81483cc0 ffffe200016cb240 ffff81003fa1a8b0 0000000100006b6b
>  0000000000000002 ffffffff81055985 ffffffff81483cc0 ffff81003fa1a000
> Call Trace:
>  [<ffffffff810a23bd>] add_partial_tail+0x12/0x34
>  [<ffffffff81055985>] mark_held_locks+0x49/0x67
>  [<ffffffff810a44a3>] kfree+0xe1/0xec
>  [<ffffffff81055b36>] trace_hardirqs_on+0x107/0x12a
>  [<ffffffff81053c99>] lock_release_holdtime+0x27/0x49
>  [<ffffffff8818e107>] :firewire_core:fw_card_bm_work+0x0/0x292
>  [<ffffffff8818e107>] :firewire_core:fw_card_bm_work+0x0/0x292
>  [<ffffffff81046cbe>] run_workqueue+0xdf/0x1df
>  [<ffffffff81047793>] worker_thread+0x0/0xe7
>  [<ffffffff81047870>] worker_thread+0xdd/0xe7
>  [<ffffffff8104ad0a>] autoremove_wake_function+0x0/0x2e
>  [<ffffffff8104abea>] kthread+0x47/0x75
>  [<ffffffff81275fb5>] trace_hardirqs_on_thunk+0x35/0x3a
>  [<ffffffff8100cde8>] child_rip+0xa/0x12
>  [<ffffffff8100c4ff>] restore_args+0x0/0x30
>  [<ffffffff8104aba3>] kthread+0x0/0x75
>  [<ffffffff8100cdde>] child_rip+0x0/0x12
> 
> 
> Code: 41 83 3f 01 75 72 49 8b 87 a0 03 00 00 8b 5c 24 38 f6 40 0b 
> RIP  [<ffffffff8818e2c0>] :firewire_core:fw_card_bm_work+0x1b9/0x292
>  RSP <ffff81003fa1dd30>
> ---[ end trace 4c9652622aa156e6 ]---
> 
> 
> A bit after that, a spinlock lockup warning:
> 
> BUG: spinlock lockup on CPU#0, events/0/6, ffff8100368e74a8 (Tainted: G      D)
> Pid: 6, comm: events/0 Tainted: G      D 2.6.24-9.fc9 #1
> 
> Call Trace:
>  <IRQ>  [<ffffffff8113213c>] _raw_spin_lock+0xd7/0xfe
>  [<ffffffff8818e08b>] :firewire_core:flush_timer_callback+0x0/0x5
>  [<ffffffff812769e8>] _spin_lock_irqsave+0x4e/0x5e
>  [<ffffffff8818f23e>] :firewire_core:fw_flush_transactions+0x23/0xb2
>  [<ffffffff8103fd6b>] run_timer_softirq+0x166/0x1da
>  [<ffffffff8103d23d>] __do_softirq+0x5e/0xe0
>  [<ffffffff8100d0cc>] call_softirq+0x1c/0x28
>  [<ffffffff8100e6ce>] do_softirq+0x31/0x86
>  [<ffffffff8103d19b>] irq_exit+0x4e/0x92
>  [<ffffffff8101d23b>] smp_apic_timer_interrupt+0x3f/0x54
>  [<ffffffff8103b239>] do_exit+0x208/0x7c8
>  [<ffffffff8100cc0b>] apic_timer_interrupt+0x6b/0x70
>  <EOI>  [<ffffffff810648b9>] acct_collect+0xa4/0x18f
>  [<ffffffff810648b9>] acct_collect+0xa4/0x18f
>  [<ffffffff8103b239>] do_exit+0x208/0x7c8
>  [<ffffffff812768ea>] _spin_unlock_irq+0x26/0x27
>  [<ffffffff8103b239>] do_exit+0x208/0x7c8
>  [<ffffffff8100d6e6>] kernel_math_error+0x0/0x71
>  [<ffffffff81276c1d>] error_exit+0x0/0xa9
>  [<ffffffff8818f382>] :firewire_core:transmit_complete_callback+0x0/0x56
>  [<ffffffff8818e132>] :firewire_core:fw_card_bm_work+0x2b/0x292
>  [<ffffffff8818e2c0>] :firewire_core:fw_card_bm_work+0x1b9/0x292
>  [<ffffffff810a23bd>] add_partial_tail+0x12/0x34
>  [<ffffffff81055985>] mark_held_locks+0x49/0x67
>  [<ffffffff810a44a3>] kfree+0xe1/0xec
>  [<ffffffff81055b36>] trace_hardirqs_on+0x107/0x12a
>  [<ffffffff81053c99>] lock_release_holdtime+0x27/0x49
>  [<ffffffff8818e107>] :firewire_core:fw_card_bm_work+0x0/0x292
>  [<ffffffff8818e107>] :firewire_core:fw_card_bm_work+0x0/0x292
>  [<ffffffff81046cbe>] run_workqueue+0xdf/0x1df
>  [<ffffffff81047793>] worker_thread+0x0/0xe7
>  [<ffffffff81047870>] worker_thread+0xdd/0xe7
>  [<ffffffff8104ad0a>] autoremove_wake_function+0x0/0x2e
>  [<ffffffff8104abea>] kthread+0x47/0x75
>  [<ffffffff81275fb5>] trace_hardirqs_on_thunk+0x35/0x3a
>  [<ffffffff8100cde8>] child_rip+0xa/0x12
>  [<ffffffff8100c4ff>] restore_args+0x0/0x30
>  [<ffffffff8104aba3>] kthread+0x0/0x75
>  [<ffffffff8100cdde>] child_rip+0x0/0x12
> 
> 


-- 
Stefan Richter
-=====-==--- --=- ----=
http://arcgraph.de/sr/



