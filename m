Subject: oops report when unexpectedly disconnecting an SBP2 hard disk. 
From: Daniel Pittman <daniel@rimspace.net>
Message-ID: <87znkghq4p.fsf@enki.rimspace.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 17:16:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I managed to suddenly pull my SBP2 hard drive tonight, to my dismay, and
got these.  Kernel is:
Linux gavroche 2.5.64 #2 Fri Mar 7 20:11:43 EST 2003 i686 GNU/Linux

1394 is from the Linus tree of the time.  I don't care much about the
errors, but someone may find value...

        Daniel

------------[ cut here ]------------
kernel BUG at fs/fs-writeback.c:559!
invalid operand: 0000
CPU:    0
EIP:    0060:[<c0164bd5>]    Not tainted
EFLAGS: 00010246
EIP is at writeback_release+0x25/0x2f
eax: 00000000   ebx: c155410c   ecx: d4bcdf08   edx: d4bcc000
esi: ced56d88   edi: c155410c   ebp: decab800   esp: d4bcdea8
ds: 007b   es: 007b   ss: 0068
Process pdflush (pid: 5834, threadinfo=d4bcc000 task=d8e613e0)
Stack: c155410c ced56cfc c016478e c155410c d4bcdf08 decab878 decab870 d4bcc000 
       decab870 decab870 0aa61e00 decab800 d4bcdf08 d4bcdf08 00000000 c016483c 
       decab800 d4bcdf08 00000030 0aa623dc c0133fa8 d4bcdf08 0aa61ddc 0aa60a78 
Call Trace:
 [<c016478e>] sync_sb_inodes+0x19e/0x210
 [<c016483c>] writeback_inodes+0x3c/0x60
 [<c0133fa8>] wb_kupdate+0xd8/0x150
 [<c0134544>] __pdflush+0xb4/0x180
 [<c0134610>] pdflush+0x0/0x20
 [<c013461f>] pdflush+0xf/0x20
 [<c0133ed0>] wb_kupdate+0x0/0x150
 [<c0107318>] kernel_thread_helper+0x0/0x18
 [<c010731d>] kernel_thread_helper+0x5/0x18

Code: 0f 0b 2f 02 53 4a 41 c0 eb e8 51 52 e8 aa 00 13 00 5a 59 e9 
 <6>ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[01:1023]: Max speed [S400] - Max payload [2048]
  Vendor: Maxtor    Model: 5000XT            Rev: 0100
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 490232832 512-byte hdwr sectors (250999 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
Unable to handle kernel paging request at virtual address 49203af6
 printing eip:
c02e8ead
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0060:[<c02e8ead>]    Not tainted
EFLAGS: 00010286
EIP is at scsi_block_when_processing_errors+0xd/0x90
eax: 00000000   ebx: fffffffa   ecx: c15014f8   edx: 49203a6c
esi: dedcce00   edi: ded71560   ebp: dec84a60   esp: ded8fc60
ds: 007b   es: 007b   ss: 0068
Process knodemgrd (pid: 12, threadinfo=ded8e000 task=c151f280)
Stack: d46ad660 d46ad660 0000ffff c15575c0 c02c57bd c15576c8 c02c50ef c1557680 
       fffffffa dedcce00 ded71560 c02ee81d dedcce00 00000008 c15014e0 c02ee7c0 
       dec84a60 ded715e0 c014f725 dec84a60 ded8fd88 deee0cf8 c15575c0 ded45000 
Call Trace:
 [<c02c57bd>] get_disk+0x1d/0x30
 [<c02c50ef>] exact_lock+0xf/0x20
 [<c02ee81d>] sd_open+0x5d/0x100
 [<c02ee7c0>] sd_open+0x0/0x100
 [<c014f725>] do_open+0x2b5/0x2e0
 [<c014f7ce>] blkdev_get+0x7e/0xa0
 [<c01739bd>] register_disk+0xcd/0x160
 [<c02c4f8e>] blk_register_region+0x3e/0xe0
 [<c02c5150>] add_disk+0x50/0x60
 [<c02c50d0>] exact_match+0x0/0x10
 [<c02c50e0>] exact_lock+0x0/0x20
 [<c02efb16>] sd_attach+0x1c6/0x280
 [<c02ecc20>] scsi_probe_and_add_lun+0xc0/0x130
 [<c02e65e6>] scsi_attach_device+0x36/0x60
 [<c02ecded>] scsi_add_device+0x6d/0x80
 [<c030b385>] sbp2_start_device+0x255/0x380
 [<c030ae34>] sbp2_probe+0x24/0x30
 [<c02fdf87>] nodemgr_bind_drivers+0x37/0x60
 [<c02fd5d2>] nodemgr_create_node+0xa2/0x110
 [<c02fe4f9>] nodemgr_node_probe_one+0xf9/0x100
 [<c0122ed0>] process_timeout+0x0/0x10
 [<c02fe5fc>] nodemgr_node_probe+0xac/0xb0
 [<c02fe77d>] nodemgr_host_thread+0x7d/0xd0
 [<c02fe700>] nodemgr_host_thread+0x0/0xd0
 [<c010731d>] kernel_thread_helper+0x5/0x18

Code: f6 82 8a 00 00 00 01 75 0e 0f b6 46 75 83 c4 20 5b 83 e0 01 

-- 
I never watch television because it's an ugly piece of furniture, gives off a
hideous light, and, besides, I'm against free entertainment.
        -- John Waters



