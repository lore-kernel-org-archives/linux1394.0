Subject: Re: Firewire-net failures
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4C8CA623.10606@s5r6.in-berlin.de>
References: <1284005037.3214.6.camel@maxim-laptop>
	<1284247744.15838.2.camel@maxim-laptop>
	<4C8C9A7B.5080909@s5r6.in-berlin.de>
	<1284284163.2928.5.camel@maxim-laptop>
	<4C8CA623.10606@s5r6.in-berlin.de>
Date: Wed, 15 Sep 2010 02:50:15 +0200
Message-ID: <1284511815.2808.4.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Just small note:
Now I have legacy stack on both systems.
I temporarly enabled new stack on my laptop, and connected the system is
the way I described so that connection is not affected by faulty
connector.

As usual I could ping the desktop, but as soon as I tried to use gnome's
stfp support, the laptop oopsed with meaningless backtrace:
Like you see below there are no errors from fw core.

<5>[  441.030331] firewire_ohci: Added fw-ohci device 0000:07:00.0, OHCI v1.10, 4 IR + 4 IT contexts, quirks 0x0
<5>[  441.539791] firewire_net: firewire0: IPv4 over FireWire on device b64057b700023f7c
<5>[  441.539848] firewire_core: created device fw0: GUID b64057b700023f7c, S400
<5>[  569.467827] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
<5>[  569.970218] firewire_core: created device fw1: GUID 0090270001e1743e, S400
<0>[  611.270682] general protection fault: 0000 [#1] PREEMPT SMP 
<0>[  611.270700] last sysfs file: /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq
<4>[  611.270715] CPU 1 
<4>[  611.270720] Modules linked in: eth1394 firewire_ohci nls_utf8 nvidia(P) firewire_net firewire_core af_packet nfsd exportfs nfs lockd nfs_acl auth_rpcgss dm_crypt iwl3945 sunrpc iwlcore mac80211 snd_hda_codec_realtek usb_storage usb_libusual ir_lirc_codec cpufreq_powersave uvcvideo videodev v4l2_compat_ioctl32 cpufreq_conservative snd_hda_intel lirc_dev uhci_hcd snd_hda_codec joydev cfg80211 cpufreq_userspace acpi_cpufreq mperf ehci_hcd iTCO_wdt ir_sony_decoder coretemp r852 snd_hwdep tg3 ir_jvc_decoder ir_rc6_decoder sm_common sbp2 ir_rc5_decoder usbcore snd_pcm ieee1394 ir_nec_decoder nand sdhci_pci sdhci ac mmc_core battery nand_ids psmouse nand_ecc libphy ene_ir r592 ir_core sg memstick mtd serio_raw snd_page_alloc evdev dm_mirror dm_region_hash dm_log dm_mod thermal video [last unloaded: ohci1394]
<4>[  611.270919] 
<4>[  611.270926] Pid: 10, comm: ksoftirqd/1 Tainted: P            2.6.36-rc4+ #154 Nettiling/Aspire 5720     
<4>[  611.270944] RIP: 0010:[<ffffffff8109c962>]  [<ffffffff8109c962>] __rcu_process_callbacks+0x102/0x320
<4>[  611.270969] RSP: 0018:ffff880002603ee8  EFLAGS: 00010202
<4>[  611.270980] RAX: ffff88004c143140 RBX: ffff8800027cf420 RCX: 000000000000000b
<4>[  611.270994] RDX: 0000000000000000 RSI: 0000000000000101 RDI: ffff88004c143140
<4>[  611.271008] RBP: ffff880002603f28 R08: 0000000000000000 R09: 0000000000000001
<4>[  611.271022] R10: ffffffff811e7878 R11: 0000000000000000 R12: ffffffff81570a80
<4>[  611.271036] R13: 90935ed4d9557fb1 R14: 0000000000000008 R15: ffff88004611c380
<4>[  611.271051] FS:  0000000000000000(0000) GS:ffff880002600000(0000) knlGS:0000000000000000
<4>[  611.271067] CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
<4>[  611.271079] CR2: 00007f1ab409d428 CR3: 000000006bcff000 CR4: 00000000000006e0
<4>[  611.271093] DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
<4>[  611.271107] DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
<4>[  611.271122] Process ksoftirqd/1 (pid: 10, threadinfo ffff88007faf0000, task ffff88007fb40000)
<0>[  611.271137] Stack:
<4>[  611.271142]  ffffffff810471e5 ffff8800027cf450 0000000102603f48 00000000001cf420
<4>[  611.271160] <0> 0000000000000001 ffff88007faf1fd8 0000000000000101 0000000000000009
<4>[  611.271178] <0> ffff880002603f48 ffffffff8109cbfb 0000000000000001 0000000000000048
<0>[  611.271198] Call Trace:
<0>[  611.271204]  <IRQ> 
<4>[  611.271214]  [<ffffffff810471e5>] ? __do_softirq+0xf5/0x140
<4>[  611.271228]  [<ffffffff8109cbfb>] rcu_process_callbacks+0x7b/0x90
<4>[  611.271242]  [<ffffffff810471a8>] __do_softirq+0xb8/0x140
<4>[  611.271256]  [<ffffffff81003c8c>] call_softirq+0x1c/0x30
<0>[  611.271267]  <EOI> 
<4>[  611.271274]  [<ffffffff81005cad>] ? do_softirq+0x4d/0x80
<4>[  611.271287]  [<ffffffff81046a6c>] run_ksoftirqd+0x9c/0x1f0
<4>[  611.271300]  [<ffffffff810469d0>] ? run_ksoftirqd+0x0/0x1f0
<4>[  611.271314]  [<ffffffff8105df36>] kthread+0xb6/0xc0
<4>[  611.271327]  [<ffffffff81003b94>] kernel_thread_helper+0x4/0x10
<4>[  611.271341]  [<ffffffff8105de80>] ? kthread+0x0/0xc0
<4>[  611.271353]  [<ffffffff81003b90>] ? kernel_thread_helper+0x0/0x10
<0>[  611.271365] Code: 31 f6 4c 89 e8 4d 85 ed 75 17 e9 e6 01 00 00 66 2e 0f 1f 84 00 00 00 00 00 4d 85 ed 74 1e 4c 89 e8 4d 8b 6d 00 48 89 c7 41 ff c6 <ff> 50 08 41 0f 18 4d 00 49 63 c6 48 3b 43 70 7c dd 9c 59 fa 48 
<1>[  611.271456] RIP  [<ffffffff8109c962>] __rcu_process_callbacks+0x102/0x320
<4>[  611.271472]  RSP <ffff880002603ee8>
<4>[  611.271483] ---[ end trace e18babf92be1b19f ]---
<0>[  611.271494] Kernel panic - not syncing: Fatal exception in interrupt
<4>[  611.271507] Pid: 10, comm: ksoftirqd/1 Tainted: P      D     2.6.36-rc4+ #154
<4>[  611.271521] Call Trace:
<4>[  611.271527]  <IRQ>  [<ffffffff813a51d5>] panic+0x96/0x1a3
<4>[  611.271545]  [<ffffffff810419e5>] ? kmsg_dump+0x125/0x140
<4>[  611.271558]  [<ffffffff8100736a>] oops_end+0xda/0xe0
<4>[  611.271570]  [<ffffffff81007566>] die+0x56/0x90
<4>[  611.271581]  [<ffffffff81004b22>] do_general_protection+0x152/0x160
<4>[  611.271595]  [<ffffffff813aa02f>] general_protection+0x1f/0x30
<4>[  611.271610]  [<ffffffff811e7878>] ? debug_check_no_obj_freed+0x88/0x200
<4>[  611.271625]  [<ffffffff8109c962>] ? __rcu_process_callbacks+0x102/0x320
<4>[  611.271640]  [<ffffffff8109c965>] ? __rcu_process_callbacks+0x105/0x320
<4>[  611.271655]  [<ffffffff810471e5>] ? __do_softirq+0xf5/0x140
<4>[  611.271668]  [<ffffffff8109cbfb>] rcu_process_callbacks+0x7b/0x90
<4>[  611.271682]  [<ffffffff810471a8>] __do_softirq+0xb8/0x140
<4>[  611.271695]  [<ffffffff81003c8c>] call_softirq+0x1c/0x30
<4>[  611.271705]  <EOI>  [<ffffffff81005cad>] ? do_softirq+0x4d/0x80
<4>[  611.271722]  [<ffffffff81046a6c>] run_ksoftirqd+0x9c/0x1f0
<4>[  611.271734]  [<ffffffff810469d0>] ? run_ksoftirqd+0x0/0x1f0
<4>[  611.271747]  [<ffffffff8105df36>] kthread+0xb6/0xc0
<4>[  611.271760]  [<ffffffff81003b94>] kernel_thread_helper+0x4/0x10
<4>[  611.271774]  [<ffffffff8105de80>] ? kthread+0x0/0xc0
<4>[  611.271786]  [<ffffffff81003b90>] ? kernel_thread_helper+0x0/0x10
<0>[  611.271810] Rebooting in 10 seconds..

So this must be ether use after free or dma in not owned memory.

Best regards,
	Maxim Levitsky




