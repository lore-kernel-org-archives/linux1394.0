Subject: Re: more ieee1394 strangeness
From: Ben Konrath <ben@bagu.org>
In-Reply-To: <1087441907.21204.33.camel@localhost>
References: <1087441907.21204.33.camel@localhost>
Message-Id: <1087501275.13841.6.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 12:42:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Sorry to reply to my own thread and commit a "mailing list foux pas",
but it has to bed done.

On Wed, 2004-06-16 at 23:11, Ben Konrath wrote:
> I'm going to switch harddrive cases and check if I get the same
> problems. I'll report back what I find. If you want any other info,
> please ask.

I did this, and the same thing happened - that is, it bus lost it's
connection. I turned off the drive and turned it on again and I got an
oops. Here it is:

Kernel version: 2.6.7-rc3 from kernel.org

------------[ cut here ]------------
kernel BUG at mm/slab.c:1392!
invalid operand: 0000 [#1]
PREEMPT
Modules linked in: usbhid snd_intel8x0m vfat fat sbp2 sd_mod ide_scsi
scsi_mod
CPU:    0
EIP:    0060:[<c0151132>]    Not tainted
EFLAGS: 00010202   (2.6.7-rc3)
EIP is at kmem_cache_create+0x400/0x59e
eax: 00000032   ebx: dfd23180   ecx: c0540200   edx: c042da58
esi: e08d48c3   edi: e08d48c3   ebp: dfd23308   esp: dfd79e0c
ds: 007b   es: 007b   ss: 0068
Process knodemgrd_0 (pid: 140, threadinfo=dfd78000 task=c152ed10)
Stack: c03bf500 e08d48b4 00000080 00002000 dfd79e30 dfd231bc 0000000a
ffffffff
       ffffff80 00000080 debfdc00 e08df4c0 debfdc24 e08df500 e08c89c4
e08d48b4
       00000170 00000080 00002000 00000000 00000000 00000234 debfdc00
debfde34
Call Trace:
 [<e08c89c4>] scsi_setup_command_freelist+0xb2/0x13a [scsi_mod]
 [<e08ca2c3>] scsi_host_alloc+0x305/0x415 [scsi_mod]
 [<e08e2199>] sbp2_alloc_device+0x159/0x24f [sbp2]
 [<c02ae8b5>] complete_packet+0x0/0x9
 [<e08e1f48>] sbp2_probe+0x20/0x5e [sbp2]
 [<c027d399>] bus_match+0x3f/0x6a
 [<c027d405>] device_attach+0x41/0x91
 [<c027d854>] bus_rescan_devices_helper+0x28/0x31
 [<c027d208>] bus_for_each_dev+0x88/0xcd
 [<c027d88c>] bus_rescan_devices+0x2f/0x37
 [<c027d82c>] bus_rescan_devices_helper+0x0/0x31
 [<c02b6954>] nodemgr_host_thread+0x16f/0x1a1
 [<c02b67e5>] nodemgr_host_thread+0x0/0x1a1
 [<c010325d>] kernel_thread_helper+0x5/0xb

Code: 0f 0b 70 05 11 ed 3b c0 8b 4d 00 e9 5c ff ff ff 8b 47 34 c7





