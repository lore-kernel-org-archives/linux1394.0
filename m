From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: Kernel Panic when accessing Firewire
Date: Mon, 7 Mar 2011 19:25:44 -0500
Message-Id: <75780A35-ECFA-4EEF-AC26-2592667423B6@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1082)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to bring up a PCIe OHCI card on a TI 816x/389x EVM. This is an A=
RM Cortex A8 board running Linux 2.6.34.

I have rebuilt the kernel and marked the new stack with SB2 drivers to be b=
uilt into the kernel.=20

I am using a TI XIO2213B eval board as the PCIe board.=20

What I am finding is that the PCIe board is recognized and the OHCI driver =
is bound to the OHCI part.

The HDD that I have plugged into one of the FW ports is also recognized and=
 the the /dev/sda* device nodes are created.

I have a FAT filesystem on /dev/sda1 and that is automatically mounted by t=
he OS at /media/sda1

If I do=20

$ ls /media/sda1/

I get a kernel panic:

Unhandled fault: Precise External Abort on non-linefetch (0x1008) at 0xca87=
a080
Internal error: : 1008 [#1]
last sysfs file: /sys/kernel/uevent_seqnum
Modules linked in: bufferclass_ti omaplfb pvrsrvkm TI81xx_hdmi(P) ti81xxfb =
vpss syslink ipv6

Backtrace:=20
[<c0200688>] (at_context_transmit+0x0/0x510) from [<c0200bcc>] (ohci_send_r=
equest+0x18/0x1c)
 r9:0000ffc0 r8:00000023 r7:00000000 r6:00000000 r5:00000001
 r4:c6ad1000
[<c0200bb4>] (ohci_send_request+0x0/0x1c) from [<c01fecf4>] (fw_send_reques=
t+0x284/0x29c)
[<c01fea70>] (fw_send_request+0x0/0x29c) from [<c0201b98>] (sbp2_send_orb+0=
xc0/0xcc)
[<c0201ad8>] (sbp2_send_orb+0x0/0xcc) from [<c0202684>] (sbp2_scsi_queuecom=
mand+0x2a4/0x2d0)
 r8:c6a68640 r7:0000ffff r6:f0100008 r5:00000000 r4:00000000
[<c02023e0>] (sbp2_scsi_queuecommand+0x0/0x2d0) from [<c01c0260>] (scsi_dis=
patch_cmd+0x17c/0x1c4)
[<c01c00e4>] (scsi_dispatch_cmd+0x0/0x1c4) from [<c01c52f4>] (scsi_request_=
fn+0x380/0x3b0)
 r7:c718f6c0 r6:c7282c24 r5:c7282800 r4:c7282c00
[<c01c4f74>] (scsi_request_fn+0x0/0x3b0) from [<c0161be8>] (__generic_unplu=
g_device+0x40/0x44)
[<c0161ba8>] (__generic_unplug_device+0x0/0x44) from [<c0161c0c>] (generic_=
unplug_device+0x20/0x28)
 r5:c0598680 r4:c6bb5c1c
[<c0161bec>] (generic_unplug_device+0x0/0x28) from [<c015fe34>] (blk_unplug=
+0x1c/0x20)
[<c015fe18>] (blk_unplug+0x0/0x20) from [<c015fe4c>] (blk_backing_dev_unplu=
g+0x14/0x18)
[<c015fe38>] (blk_backing_dev_unplug+0x0/0x18) from [<c00c4454>] (sync_buff=
er+0x48/0x54)
[<c00c440c>] (sync_buffer+0x0/0x54) from [<c02f01d0>] (__wait_on_bit_lock+0=
x60/0xa8)
[<c02f0170>] (__wait_on_bit_lock+0x0/0xa8) from [<c02f0298>] (out_of_line_w=
ait_on_bit_lock+0x80/0x8c)
[<c02f0218>] (out_of_line_wait_on_bit_lock+0x0/0x8c) from [<c00c49a8>] (__l=
ock_buffer+0x3c/0x44)
[<c00c496c>] (__lock_buffer+0x0/0x44) from [<c00c6e7c>] (__bread+0x48/0xcc)
[<c00c6e34>] (__bread+0x0/0xcc) from [<c010b250>] (fat__get_entry+0x13c/0x1=
d4)
 r5:c616ee00 r4:00000000
[<c010b114>] (fat__get_entry+0x0/0x1d4) from [<c010b39c>] (fat_get_short_en=
try+0xb4/0xc4)
[<c010b2e8>] (fat_get_short_entry+0x0/0xc4) from [<c010cae4>] (fat_subdirs+=
0x54/0x78)
[<c010ca90>] (fat_subdirs+0x0/0x78) from [<c01118dc>] (fat_build_inode+0x15=
8/0x3c4)
 r5:00000000 r4:00000002
[<c0111784>] (fat_build_inode+0x0/0x3c4) from [<c01139d8>] (vfat_lookup+0x5=
c/0x170)
[<c011397c>] (vfat_lookup+0x0/0x170) from [<c00ab418>] (do_lookup+0xf8/0x1c=
0)
 r7:c6bb5e88 r6:c6ccc190 r5:c6d38000 r4:00000000
[<c00ab320>] (do_lookup+0x0/0x1c0) from [<c00ad118>] (link_path_walk+0x5f8/=
0xa4c)
[<c00acb20>] (link_path_walk+0x0/0xa4c) from [<c00ad654>] (path_walk+0x50/0=
xa4)
[<c00ad604>] (path_walk+0x0/0xa4) from [<c00ad744>] (do_path_lookup+0x2c/0x=
54)
[<c00ad718>] (do_path_lookup+0x0/0x54) from [<c00ae138>] (user_path_at+0x60=
/0x94)
 r7:ffffff9c r6:c6bb5e88 r5:c6a85000 r4:00000000
[<c00ae0d8>] (user_path_at+0x0/0x94) from [<c00a6b54>] (vfs_fstatat+0x34/0x=
64)
 r8:c0031b08 r7:000000c4 r6:c6bb5f08 r5:c6bb5f40 r4:becb9b88
[<c00a6b20>] (vfs_fstatat+0x0/0x64) from [<c00a6be0>] (vfs_lstat+0x20/0x24)
 r6:becb9b88 r5:c6bb5f40 r4:becb9b88
[<c00a6bc0>] (vfs_lstat+0x0/0x24) from [<c00a6c04>] (sys_lstat64+0x20/0x3c)
[<c00a6be4>] (sys_lstat64+0x0/0x3c) from [<c0031960>] (ret_fast_syscall+0x0=
/0x30)
 r5:000b5138 r4:00000000

This seems like a problem at the PCIe level, but I am still getting my head=
 around all of this.=20

Does this suggest anything to anyone?

Is the linux1394-devel list the right place to be looking at this sort of t=
hing, or is there a better place help track down the source of this problem?

Best regards,
B.J. Buchalter





