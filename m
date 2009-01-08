Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.c425621dbf524825@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
Date: Thu, 08 Jan 2009 00:45:55 -0800
Message-Id: <1231404355.18613.68.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I got the kernel panic below after running a few iso channel/bandwidth
allocations using the new FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl.  My
testing was with a clean version of the "test" branch of linux1394.

I was doing two allocations in a row (each allocating a channel and some
bandwidth), and then terminating my program (without explicitly
deallocating).  I am not sure exactly what stage the crash happened,
although I successfully ran this program a few times.  Only after a few
tries did one of the invocations crash.

I will dig deeper into this tomorrow, but for now I figured the list
might appreciate seeing this.

-David


BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
IP: [<0000000000000000>] 0x0
PGD 531a6067 PUD 1b1d6067 PMD 24adc067 PTE 0
Oops: 0010 [1] SMP 
CPU 1 
Modules linked in: firewire_ohci firewire_core vfat fat fuse i915 drm sit tunnel4 sco bridge stp bnep l2cap bluetooth tun sunrpc ip6t_REJECT nf_conntrack_ipv6 ip6table_filter ip6_tables ipv6 cpufreq_ondemand acpi_cpufreq freq_table dm_multipath uinput or51132 cx88_dvb cx88_vp3054_i2c videobuf_dvb dvb_core tuner_simple tuner_types tda9887 tda8290 snd_hda_intel tuner snd_seq_dummy snd_seq_oss cx8802 cx8800 cx88xx snd_seq_midi_event snd_seq snd_seq_device compat_ioctl32 ir_common snd_pcm_oss videodev crc_itu_t i2c_algo_bit snd_mixer_oss v4l1_compat tveeprom v4l2_common btcx_risc snd_pcm videobuf_dma_sg videobuf_core i2c_i801 snd_timer serio_raw e1000e snd_page_alloc i2c_core snd_hwdep usb_storage snd pcspkr soundcore joydev [last unloaded: firewire_core]
Pid: 24868, comm: lt-grab_gray_im Tainted: G        W 2.6.27.7-134.dcm.fc10.x86_64 #1
RIP: 0010:[<0000000000000000>]  [<0000000000000000>] 0x0
RSP: 0018:ffff88001b18de00  EFLAGS: 00010292
RAX: ffff88002f503480 RBX: ffff88007170d6c0 RCX: 0000000000000000
RDX: ffff88007170d6c0 RSI: ffff88002f503480 RDI: ffff88007170d6c0
RBP: ffff88001b18de18 R08: 0000000000000000 R09: 0000000000000001
R10: 00007fff87f45f40 R11: 0000000000000246 R12: ffff88002f503480
R13: ffff88001b18de40 R14: 0000000000000001 R15: 0000000000000040
FS:  00007f1f7fd216f0(0000) GS:ffff88007b404880(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
CR2: 0000000000000000 CR3: 0000000024be7000 CR4: 00000000000006a0
DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Process lt-grab_gray_im (pid: 24868, threadinfo ffff88001b18c000, task ffff880036c89710)
Stack:  ffffffffa00499cc ffff88001b18de18 0000000000000000 ffff88001b18de98
 ffffffff81166e2b ffff88007170d6c0 ffffffffa00499b8 ffff88001a1364a8
 ffff88007170d3f8 ffff88001b18de68 ffffffff810b8e09 ffff88001b18de68
Call Trace:
 [<ffffffffa00499cc>] ? shutdown_resource+0x14/0x2d [firewire_core]
 [<ffffffff81166e2b>] idr_for_each+0x6f/0xb0
 [<ffffffffa00499b8>] ? shutdown_resource+0x0/0x2d [firewire_core]
 [<ffffffff810b8e09>] ? virt_to_head_page+0x31/0x41
 [<ffffffff81031023>] ? need_resched+0x1e/0x28
 [<ffffffffa004995e>] fw_device_op_release+0xb5/0x10f [firewire_core]
 [<ffffffff810c0fc7>] __fput+0xca/0x16d
 [<ffffffff810c107f>] fput+0x15/0x17
 [<ffffffff810be529>] filp_close+0x67/0x72
 [<ffffffff810be5e1>] sys_close+0xad/0xf0
 [<ffffffff8101024a>] system_call_fastpath+0x16/0x1b


Code:  Bad RIP value.
RIP  [<0000000000000000>] 0x0
 RSP <ffff88001b18de00>
CR2: 0000000000000000
---[ end trace 88ee5709a7129150 ]---





