Subject: kernel BUG at drivers/ieee1394/dma.c:173!
From: "Valery A. Bickov" <valery.bickov@gmail.com>
Content-Type: multipart/mixed; boundary="=-2Phw7YsYySZCHpzmAysF"
Date: Tue, 27 Jan 2009 13:46:51 +0300
Message-Id: <1233053211.5434.9.camel@monster.ev>
Mime-Version: 1.0
Reply-To: valery.bickov@gmail.com
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-2Phw7YsYySZCHpzmAysF
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello!

I'm using libdc1394 and found kernel bug when I'm trying to use some
modes with camera's FORMAT_7. Bug is always reproducible with this
modes.

I'm attaching two files with traces for different kernels:
2.6.27-gentoo-r8 and 2.6.28.2 from upstream (so-called "vanilla").
Sometimes my application produces segmentation fault, sometimes computer
freezes :(

I'm using amd64 architecture, but error is occurring in x86 too,
including kernels 2.6.25, 2.6.27 and 2.6.28.

If you need, I can give you all information about my system, kernel
config, packages version. I can make minimal test that produces bug, but
you need IEEE1394 compliant camera with FORMAT_7 support for it...

Best regards,
Valery

--=-2Phw7YsYySZCHpzmAysF
Content-Disposition: attachment; filename=gentoo-2.6.27-r8.txt
Content-Type: text/plain; name=gentoo-2.6.27-r8.txt; charset=UTF-8
Content-Transfer-Encoding: 7bit

ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001e8c000195f51b]
ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00b09d01007cfaac]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: raw1394: /dev/raw1394 device initialized
video1394: Installed video1394 module
------------[ cut here ]------------
kernel BUG at drivers/ieee1394/dma.c:173!
invalid opcode: 0000 [1] PREEMPT SMP 
CPU 3 
Modules linked in: video1394 raw1394 coretemp w83627ehf hwmon_vid hwmon vboxdrv tun nvidia(P) snd_hda_intel snd_pcm snd_timer i2c_i801 ohci1394 snd_page_alloc ieee1394 i2c_core
Pid: 4834, comm: EVosg_CameraIma Tainted: P          2.6.27-gentoo-r8 #1
RIP: 0010:[<ffffffffa000ea7e>]  [<ffffffffa000ea7e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
RSP: 0018:ffff88013b983d80  EFLAGS: 00010046
RAX: 0000000000000002 RBX: ffff8800af862020 RCX: 0000000000001000
RDX: ffffc200103d6020 RSI: 0000000000000000 RDI: 0000000000000002
RBP: 00007ffff4ff2aa0 R08: 0000000000000002 R09: ffffc200103d6000
R10: 0000000000000000 R11: 0000000000000246 R12: ffff88014ccf4c00
R13: 0000000040182312 R14: ffff88014ccf4c80 R15: ffffc200103d4000
FS:  00007f4becdf6750(0000) GS:ffff88014f809880(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
CR2: 00007f4bec3a240d CR3: 00000001485a9000 CR4: 00000000000006e0
DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff4ff0 DR7: 0000000000000400
Process EVosg_CameraIma (pid: 4834, threadinfo ffff88013b982000, task ffff88014cc16000)
Stack:  ffffffffa098d2d2 ffff88014ea41b00 ffffffffa098c3e2 ffff880149020180
 ffff88014ccf4d08 0000000000000000 ffff88014ccf4c80 00007ffff4ff2aa0
 ffff880148423a20 ffff88014cd0dd00 0000000000000001 ffff880149871550
Call Trace:
 [<ffffffffa098d2d2>] ? video1394_ioctl+0x542/0x1970 [video1394]
 [<ffffffffa098c3e2>] ? video1394_open+0x42/0xa0 [video1394]
 [<ffffffff802a5d4f>] ? vfs_ioctl+0x2f/0xa0
 [<ffffffff802a5e2f>] ? do_vfs_ioctl+0x6f/0x2c0
 [<ffffffff805a9104>] ? _spin_lock+0x14/0x20
 [<ffffffff802a60c9>] ? sys_ioctl+0x49/0x80
 [<ffffffff80296ac6>] ? do_sys_open+0xc6/0x100
 [<ffffffff8020baca>] ? system_call_fastpath+0x16/0x1b


Code: 8b 4a 38 48 83 c2 20 48 39 f1 77 0b ff c0 39 c7 41 89 c0 75 e8 31 f6 44 39 c7 76 0f 48 98 48 c1 e0 05 4a 03 74 08 10 48 89 f0 c3 <0f> 0b eb fe 66 66 66 66 66 2e 0f 1f 84 00 00 00 00 00 55 48 85 
RIP  [<ffffffffa000ea7e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
 RSP <ffff88013b983d80>
---[ end trace 0bd2c36e3a73adbf ]---
note: EVosg_CameraIma[4834] exited with preempt_count 1

--=-2Phw7YsYySZCHpzmAysF
Content-Disposition: attachment; filename=vanilla-2.6.28.2.txt
Content-Type: text/plain; name=vanilla-2.6.28.2.txt; charset=UTF-8
Content-Transfer-Encoding: 7bit

Jan 27 13:26:01 monster ieee1394: Host added: ID:BUS[0-00:1023]  GUID[001e8c000195f51b]
Jan 27 13:26:16 monster ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00b09d01007cfaac]
Jan 27 13:26:16 monster ieee1394: Node changed: 0-00:1023 -> 0-01:1023
Jan 27 13:26:16 monster ieee1394: raw1394: /dev/raw1394 device initialized
Jan 27 13:26:16 monster video1394: Installed video1394 module
Jan 27 13:28:41 monster ------------[ cut here ]------------
Jan 27 13:28:41 monster kernel BUG at drivers/ieee1394/dma.c:173!
Jan 27 13:28:41 monster invalid opcode: 0000 [#1] PREEMPT SMP 
Jan 27 13:28:41 monster last sysfs file: /sys/devices/platform/coretemp.3/temp1_input
Jan 27 13:28:41 monster CPU 0 
Jan 27 13:28:41 monster Modules linked in: video1394 raw1394 coretemp w83627ehf hwmon_vid hwmon vboxdrv tun nvidia(P) snd_hda_intel snd_pcm ohci1394 i2c_i801 ieee1394 i2c_core snd_timer snd_page_alloc
Jan 27 13:28:41 monster Pid: 5696, comm: EVosg_CameraIma Tainted: P           2.6.28.2 #1
Jan 27 13:28:41 monster RIP: 0010:[<ffffffffa002596e>]  [<ffffffffa002596e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
Jan 27 13:28:41 monster RSP: 0018:ffff880141147d40  EFLAGS: 00010046
Jan 27 13:28:41 monster RAX: 0000000000000002 RBX: ffff8800af84f020 RCX: 0000000000001000
Jan 27 13:28:41 monster RDX: ffffc200102b6020 RSI: 0000000000000000 RDI: 0000000000000002
Jan 27 13:28:41 monster RBP: 00007fff16047860 R08: 0000000000000002 R09: ffffc200102b6000
Jan 27 13:28:41 monster R10: 0000000000000000 R11: 0000000000000246 R12: ffff88014b1f4c00
Jan 27 13:28:41 monster R13: 0000000040182312 R14: ffff88014b1f4c80 R15: ffffc200102b3000
Jan 27 13:28:41 monster FS:  00007fb20de4b750(0000) GS:ffffffff8094a000(0000) knlGS:0000000000000000
Jan 27 13:28:41 monster CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
Jan 27 13:28:41 monster CR2: 00007fb20d3f740d CR3: 0000000141566000 CR4: 00000000000006e0
Jan 27 13:28:41 monster DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Jan 27 13:28:41 monster DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Jan 27 13:28:41 monster Process EVosg_CameraIma (pid: 5696, threadinfo ffff880141146000, task ffff88014c46b000)
Jan 27 13:28:41 monster Stack:
Jan 27 13:28:41 monster ffffffffa09ac2d2 ffffffffa09af5c0 ffffffff80299a72 ffff88014b43b000
Jan 27 13:28:41 monster ffff88014b1f4d08 ffff880141103540 ffff88014b1f4c80 00007fff16047860
Jan 27 13:28:41 monster ffff88014b1acce0 ffff88014dd7dde0 0000000000000001 ffff880141103540
Jan 27 13:28:41 monster Call Trace:
Jan 27 13:28:41 monster [<ffffffffa09ac2d2>] ? video1394_ioctl+0x542/0x1970 [video1394]
Jan 27 13:28:41 monster [<ffffffff80299a72>] ? kmem_cache_alloc+0xd2/0xe0
Jan 27 13:28:41 monster [<ffffffff802aa08c>] ? do_filp_open+0x28c/0x870
Jan 27 13:28:41 monster [<ffffffff802ab46f>] ? vfs_ioctl+0x2f/0xa0
Jan 27 13:28:41 monster [<ffffffff802ab55c>] ? do_vfs_ioctl+0x7c/0x480
Jan 27 13:28:41 monster [<ffffffff802ab9a9>] ? sys_ioctl+0x49/0x80
Jan 27 13:28:41 monster [<ffffffff8029c2a6>] ? do_sys_open+0xc6/0x100
Jan 27 13:28:41 monster [<ffffffff8020b89a>] ? system_call_fastpath+0x16/0x1b
Jan 27 13:28:41 monster Code: 8b 4a 38 48 83 c2 20 48 39 f1 77 0b ff c0 39 c7 41 89 c0 75 e8 31 f6 44 39 c7 76 0f 48 98 48 c1 e0 05 4a 03 74 08 10 48 89 f0 c3 <0f> 0b eb fe 66 66 66 66 66 2e 0f 1f 84 00 00 00 00 00 55 48 85 
Jan 27 13:28:41 monster RIP  [<ffffffffa002596e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
Jan 27 13:28:41 monster RSP <ffff880141147d40>
Jan 27 13:28:41 monster ---[ end trace 7bd4dad79ceb9651 ]---
Jan 27 13:28:41 monster note: EVosg_CameraIma[5696] exited with preempt_count 1

--=-2Phw7YsYySZCHpzmAysF--




