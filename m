Message-ID: <45C5A934.70706@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 10:36:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bug report for libiec61883 (MacPro)
References: <26d2cb010701172035p170475bdube47f54c12268f75@mail.gmail.com>	
	<45AF3D3B.6070208@s5r6.in-berlin.de>
	<26d2cb010701281650t2d5f69b4m54d2a3dba1e583f5@mail.gmail.com>
In-Reply-To: <26d2cb010701281650t2d5f69b4m54d2a3dba1e583f5@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: leon zadorin <leonleon77@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, David Moore <dcm@MIT.EDU>

leon zadorin wrote on 2007-01-29:
> first oops:
> 
> ble to handle kernel paging request at ffff80ff0b725e90 RIP:
> [<ffffffff80349253>] sync_single+0x24/0xad
> PGD 0
> Oops: 0000 [1] SMP
> last sysfs file: /class/ieee1394_protocol/dv1394-0/dev
> CPU 0
> Modules linked in: dv1394 raw1394 netconsole autofs4 hidp l2cap
> bluetooth sunrpc ipv6 loop dm_multipath video sbs i2c_ec button
> battery asus_acpi ac snd_hda_intel snd_hda_codec snd_seq_dummy
> snd_seq_oss snd_seq_midi_event snd_seq sg snd_seq_device nvidia(P)(U)
> snd_pcm_oss ohci1394 snd_mixer_oss ieee1394 ide_cd snd_pcm e1000
> snd_timer snd i2c_i801 pcspkr soundcore snd_page_alloc shpchp cdrom
> i2c_core dm_snapshot dm_zero dm_mirror dm_mod ata_piix libata sd_mod
> scsi_mod ext3 jbd ehci_hcd ohci_hcd uhci_hcd
> Pid: 0, comm: swapper Tainted: P      2.6.19-1.2895.fc6 #1
> RIP: 0010:[<ffffffff80349253>]  [<ffffffff80349253>] sync_single+0x24/0xad
> RSP: 0018:ffffffff80703e60  EFLAGS: 00010246
> RAX: ffffffffe00047d2 RBX: ffffc2000338d000 RCX: 0000000000000002
> RDX: ffff81000b702000 RSI: 0000000009acb000 RDI: ffff81017fe6e070
> RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000001000
> R10: 0000000009acb000 R11: ffffffff8034a1b8 R12: 0000000000000002
> R13: 0000000000000001 R14: ffff81017fe6e070 R15: ffff81017fb25cd8
> FS:  0000000000000000(0000) GS:ffffffff8064d000(0000)
> knlGS:0000000000000000
> CS:  0010 DS: 0018 ES: 0018 CR0: 000000008005003b
> CR2: ffff80ff0b725e90 CR3: 000000016018b000 CR4: 00000000000006e0
> Process swapper (pid: 0, threadinfo ffffffff806a6000, task
> ffffffff80569640)
> Stack:  ffffffff8823fbc2 ffffffff8034a286 ffff8101763bf2c0 00000000000001f0
> ffff81015bf80000 ffff81007db20000 0000000000000001 ffffffff881efe83
> 0000000000000001 0000000000000010 0000000000000000 0000000000000000
> Call Trace:
> [<ffffffff8034a286>] swiotlb_sync_sg_for_cpu+0xce/0xe6
> [<ffffffff881efe83>] :ohci1394:ohci_iso_recv_task+0x377/0x424
> [<ffffffff8028f111>] tasklet_action+0x5a/0xa4
> [<ffffffff80211ee5>] __do_softirq+0x55/0xc4
> [<ffffffff8025d24c>] call_softirq+0x1c/0x30
> [<ffffffff8026aa2f>] do_softirq+0x2c/0x97
> [<ffffffff8026abca>] do_IRQ+0x130/0x151
> [<ffffffff8025c641>] ret_from_intr+0x0/0xa
> [<ffffffff802690f2>] mwait_idle_with_hints+0x44/0x45
> [<ffffffff8025554d>] mwait_idle+0xc/0x20
> [<ffffffff802476bd>] cpu_idle+0x8b/0xae
> [<ffffffff806b0733>] start_kernel+0x22a/0x22f
> [<ffffffff806b015a>] _sinittext+0x15a/0x15e
> 
> 
> Code: 48 8b 04 c2 74 07 41 ff c8 75 72 eb 37 83 f9 02 74 04 85 c9
> RIP  [<ffffffff80349253>] sync_single+0x24/0xad
> RSP <ffffffff80703e60>
> CR2: ffff80ff0b725e90
[...]

This looks a lot like the bug which David discovered. Could you try his
patch?
http://thread.gmane.org/gmane.linux.kernel.firewire.user/2337/focus=2349
http://me.in-berlin.de/~s5r6/linux1394/work-in-progress/raw1394-recv-minimal-example---video1394-dma-fix.patch
-- 
Stefan Richter
-=====-=-=== --=- --=--
http://arcgraph.de/sr/



