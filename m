Message-ID: <26d2cb010701281650t2d5f69b4m54d2a3dba1e583f5@mail.gmail.com>
Date: Mon, 29 Jan 2007 10:50:30 +1000
From: "leon zadorin" <leonleon77@gmail.com>
Subject: Re: Bug report for libiec61883 (MacPro)
In-Reply-To: <45AF3D3B.6070208@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <26d2cb010701172035p170475bdube47f54c12268f75@mail.gmail.com>
	<45AF3D3B.6070208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

On 1/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> leon zadorin wrote:
> > On MacPro, kernel 2.6.18 (replicated also on kernel 2.6.19.2) and
> > libiec61883 (latest dowload from
> > http://www.linux1394.org/dl/libiec61883-1.1.0.tar.gz):
> > running "test-dv" and or "test-mpeg2" (from examples subdir) freezes
> > the whole machine.
>
> We need a log of the kernel panic. Switch away from X11 to a text
> console and start the test cases. With a bit of luck, enough kernel
> messages make it to the console.


Ok, a colleague of mine was able to reproduce the problem twice, each
time grabbing the kernel oops messages... here they go:

first oops:

ble to handle kernel paging request at ffff80ff0b725e90 RIP:
 [<ffffffff80349253>] sync_single+0x24/0xad
PGD 0
Oops: 0000 [1] SMP
last sysfs file: /class/ieee1394_protocol/dv1394-0/dev
CPU 0
Modules linked in: dv1394 raw1394 netconsole autofs4 hidp l2cap
bluetooth sunrpc ipv6 loop dm_multipath video sbs i2c_ec button
battery asus_acpi ac snd_hda_intel snd_hda_codec snd_seq_dummy
snd_seq_oss snd_seq_midi_event snd_seq sg snd_seq_device nvidia(P)(U)
snd_pcm_oss ohci1394 snd_mixer_oss ieee1394 ide_cd snd_pcm e1000
snd_timer snd i2c_i801 pcspkr soundcore snd_page_alloc shpchp cdrom
i2c_core dm_snapshot dm_zero dm_mirror dm_mod ata_piix libata sd_mod
scsi_mod ext3 jbd ehci_hcd ohci_hcd uhci_hcd
Pid: 0, comm: swapper Tainted: P      2.6.19-1.2895.fc6 #1
RIP: 0010:[<ffffffff80349253>]  [<ffffffff80349253>] sync_single+0x24/0xad
RSP: 0018:ffffffff80703e60  EFLAGS: 00010246
RAX: ffffffffe00047d2 RBX: ffffc2000338d000 RCX: 0000000000000002
RDX: ffff81000b702000 RSI: 0000000009acb000 RDI: ffff81017fe6e070
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000001000
R10: 0000000009acb000 R11: ffffffff8034a1b8 R12: 0000000000000002
R13: 0000000000000001 R14: ffff81017fe6e070 R15: ffff81017fb25cd8
FS:  0000000000000000(0000) GS:ffffffff8064d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0018 ES: 0018 CR0: 000000008005003b
CR2: ffff80ff0b725e90 CR3: 000000016018b000 CR4: 00000000000006e0
Process swapper (pid: 0, threadinfo ffffffff806a6000, task ffffffff80569640)
Stack:  ffffffff8823fbc2 ffffffff8034a286 ffff8101763bf2c0 00000000000001f0
 ffff81015bf80000 ffff81007db20000 0000000000000001 ffffffff881efe83
 0000000000000001 0000000000000010 0000000000000000 0000000000000000
Call Trace:
 [<ffffffff8034a286>] swiotlb_sync_sg_for_cpu+0xce/0xe6
 [<ffffffff881efe83>] :ohci1394:ohci_iso_recv_task+0x377/0x424
 [<ffffffff8028f111>] tasklet_action+0x5a/0xa4
 [<ffffffff80211ee5>] __do_softirq+0x55/0xc4
 [<ffffffff8025d24c>] call_softirq+0x1c/0x30
 [<ffffffff8026aa2f>] do_softirq+0x2c/0x97
 [<ffffffff8026abca>] do_IRQ+0x130/0x151
 [<ffffffff8025c641>] ret_from_intr+0x0/0xa
 [<ffffffff802690f2>] mwait_idle_with_hints+0x44/0x45
 [<ffffffff8025554d>] mwait_idle+0xc/0x20
 [<ffffffff802476bd>] cpu_idle+0x8b/0xae
 [<ffffffff806b0733>] start_kernel+0x22a/0x22f
 [<ffffffff806b015a>] _sinittext+0x15a/0x15e


Code: 48 8b 04 c2 74 07 41 ff c8 75 72 eb 37 83 f9 02 74 04 85 c9
RIP  [<ffffffff80349253>] sync_single+0x24/0xad
 RSP <ffffffff80703e60>
CR2: ffff80ff0b725e90
 <3>BUG: sleeping function called from invalid context at kernel/rwsem.c:20
in_atomic():1, irqs_disabled():1

Call Trace:
 [<ffffffff8026999a>] show_trace+0x34/0x47
 [<ffffffff802699bf>] dump_stack+0x12/0x17
 [<ffffffff8029e5fb>] down_read+0x15/0x23
 [<ffffffff8029661a>] blocking_notifier_call_chain+0x13/0x36
 [<ffffffff80215050>] do_exit+0x1f/0x8df
 [<ffffffff80264fe6>] do_page_fault+0x7a1/0x81c
 [<ffffffff8026307d>] error_exit+0x0/0x84
 [<ffffffff80349253>] sync_single+0x24/0xad
 [<ffffffff8034a286>] swiotlb_sync_sg_for_cpu+0xce/0xe6
 [<ffffffff881efe83>] :ohci1394:ohci_iso_recv_task+0x377/0x424
 [<ffffffff8028f111>] tasklet_action+0x5a/0xa4
 [<ffffffff80211ee5>] __do_softirq+0x55/0xc4
 [<ffffffff8025d24c>] call_softirq+0x1c/0x30
 [<ffffffff8026aa2f>] do_softirq+0x2c/0x97
 [<ffffffff8026abca>] do_IRQ+0x130/0x151
 [<ffffffff8025c641>] ret_from_intr+0x0/0xa
 [<ffffffff802690f2>] mwait_idle_with_hints+0x44/0x45
 [<ffffffff8025554d>] mwait_idle+0xc/0x20
 [<ffffffff802476bd>] cpu_idle+0x8b/0xae
 [<ffffffff806b0733>] start_kernel+0x22a/0x22f
 [<ffffffff806b015a>] _sinittext+0x15a/0x15e

Kernel panic - not syncing: Aiee, killing interrupt handler!


//-------------------------------------------------------------------------
second oops:


Unable to handle kernel paging request at ffff80ff0b7231c0 RIP:
 [<ffffffff80349253>] sync_single+0x24/0xad
PGD 0
Oops: 0000 [1] SMP
last sysfs file: /devices/pci0000:00/0000:00:00.0/irq
CPU 0
Modules linked in: netconsole autofs4 hidp l2cap bluetooth sunrpc ipv6
loop dm_multipath video sbs i2c_ec button battery asus_acpi ac dv1394
raw1394 sg snd_hda_intel snd_hda_codec snd_seq_dummy snd_seq_oss
snd_seq_midi_event snd_seq snd_seq_device snd_pcm_oss snd_mixer_oss
snd_pcm i2c_i801 e1000 nvidia(P)(U) snd_timer ohci1394 pcspkr i2c_core
ide_cd snd ieee1394 shpchp soundcore snd_page_alloc cdrom dm_snapshot
dm_zero dm_mirror dm_mod ata_piix libata sd_mod scsi_mod ext3 jbd
ehci_hcd ohci_hcd uhci_hcd
Pid: 0, comm: swapper Tainted: P      2.6.19-1.2895.fc6 #1
RIP: 0010:[<ffffffff80349253>]  [<ffffffff80349253>] sync_single+0x24/0xad
RSP: 0018:ffffffff80703e60  EFLAGS: 00010246
RAX: ffffffffe0004238 RBX: ffffc200002a4000 RCX: 0000000000000002
RDX: ffff81000b702000 RSI: 00000000097fe000 RDI: ffff81017fe76070
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000001000
R10: 00000000097fe000 R11: ffffffff8034a1b8 R12: 0000000000000002
R13: 0000000000000001 R14: ffff81017fe76070 R15: ffff81017af61cd8
FS:  0000000000000000(0000) GS:ffffffff8064d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0018 ES: 0018 CR0: 000000008005003b
CR2: ffff80ff0b7231c0 CR3: 000000017b56e000 CR4: 00000000000006e0
Process swapper (pid: 0, threadinfo ffffffff806a6000, task ffffffff80569640)
Stack:  ffffffff881e2bc2 ffffffff8034a286 ffff81017622e780 00000000000001f0
 ffff8101655dc000 ffff81007db40000 0000000000000001 ffffffff88197e83
 0000000000000001 0000000000000010 0000000000000000 0000000000000000
Call Trace:
 [<ffffffff8034a286>] swiotlb_sync_sg_for_cpu+0xce/0xe6
 [<ffffffff88197e83>] :ohci1394:ohci_iso_recv_task+0x377/0x424
 [<ffffffff8028f111>] tasklet_action+0x5a/0xa4
 [<ffffffff80211ee5>] __do_softirq+0x55/0xc4
 [<ffffffff8025d24c>] call_softirq+0x1c/0x30
 [<ffffffff8026aa2f>] do_softirq+0x2c/0x97
 [<ffffffff8026abca>] do_IRQ+0x130/0x151
 [<ffffffff8025c641>] ret_from_intr+0x0/0xa
 [<ffffffff802690f2>] mwait_idle_with_hints+0x44/0x45
 [<ffffffff8025554d>] mwait_idle+0xc/0x20
 [<ffffffff802476bd>] cpu_idle+0x8b/0xae
 [<ffffffff806b0733>] start_kernel+0x22a/0x22f
 [<ffffffff806b015a>] _sinittext+0x15a/0x15e


Code: 48 8b 04 c2 74 07 41 ff c8 75 72 eb 37 83 f9 02 74 04 85 c9
RIP  [<ffffffff80349253>] sync_single+0x24/0xad
 RSP <ffffffff80703e60>
CR2: ffff80ff0b7231c0
 <3>BUG: sleeping function called from invalid context at kernel/rwsem.c:20
in_atomic():1, irqs_disabled():1

Call Trace:
 [<ffffffff8026999a>] show_trace+0x34/0x47
 [<ffffffff802699bf>] dump_stack+0x12/0x17
 [<ffffffff8029e5fb>] down_read+0x15/0x23
 [<ffffffff8029661a>] blocking_notifier_call_chain+0x13/0x36
 [<ffffffff80215050>] do_exit+0x1f/0x8df
 [<ffffffff80264fe6>] do_page_fault+0x7a1/0x81c
 [<ffffffff8026307d>] error_exit+0x0/0x84
 [<ffffffff80349253>] sync_single+0x24/0xad
 [<ffffffff8034a286>] swiotlb_sync_sg_for_cpu+0xce/0xe6
 [<ffffffff88197e83>] :ohci1394:ohci_iso_recv_task+0x377/0x424
 [<ffffffff8028f111>] tasklet_action+0x5a/0xa4
 [<ffffffff80211ee5>] __do_softirq+0x55/0xc4
 [<ffffffff8025d24c>] call_softirq+0x1c/0x30
 [<ffffffff8026aa2f>] do_softirq+0x2c/0x97
 [<ffffffff8026abca>] do_IRQ+0x130/0x151
 [<ffffffff8025c641>] ret_from_intr+0x0/0xa
 [<ffffffff802690f2>] mwait_idle_with_hints+0x44/0x45
 [<ffffffff8025554d>] mwait_idle+0xc/0x20
 [<ffffffff802476bd>] cpu_idle+0x8b/0xae
 [<ffffffff806b0733>] start_kernel+0x22a/0x22f
 [<ffffffff806b015a>] _sinittext+0x15a/0x15e

Kernel panic - not syncing: Aiee, killing interrupt handler!

Regards,
Leon.



