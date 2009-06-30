Message-ID: <001a01c9f9ab$59c16460$9c03b988@ampex.com>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <4A34D635.5010500@gmail.com>	<27dd34e60906182317x44d9c20t53500249ae055802@mail.gmail.com>	<20090619104753.32478.qmail@stuge.se><27dd34e60906291944o35fef860y5cd853127ad62b5f@mail.gmail.com>
	<4A4A437C.5070404@s5r6.in-berlin.de>
Subject: Any patch for "kernel BUG at
	drivers/ieee1394/ieee1394_transactions.c:202!"?
Date: Tue, 30 Jun 2009 10:51:09 -0700
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"; format=flowed;
 reply-type=original
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Hi,

    I got a panic as the following when my application
    sent 128K byte buffer via  raw1394_start_write().
    The problem does not occur when i send 2k a time,
    but i don't know if size is related to this problem.
    Is this a known problem? Is there patch for it if known.
    Thanks.

    Li-Juen


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
root@mRMM-1 debug # ./rcrdrapp
./rcrdrapp 00.00.00 (debug)
------------[ cut here ]------------
kernel BUG at drivers/ieee1394/ieee1394_transactions.c:202!
Oops: Exception in kernel mode, sig: 5 [#1]
PREEMPT Xilinx Virtex440
Modules linked in: pifdma(P) windrvr6(P)
NIP: c019224c LR: c019c130 CTR: c019c06c
REGS: c7927ec0 TRAP: 0700   Tainted: P            (2.6.28-rc6)
MSR: 00021000 <ME>  CR: 24004088  XER: 00000000
TASK =3D c788b140[693] 'khpsbpkt' THREAD: c7926000
GPR00: 00000040 c7927f70 c788b140 c646a000 c784a8a0 00000001 00029000=20
00000000
GPR08: c7184398 00000001 00000040 00000002 00002668 ffff830c 07ffb400=20
03fcb000
GPR16: cffb5ff5 b7fcbfef ffff9bff 00000001 00000000 c0300000 c0300000=20
c0040000
GPR24: 00000000 00000001 c03061b0 c0315720 c0310000 c7927fa8 c7926000=20
c70a27a0
NIP [c019224c] hpsb_free_tlabel+0x90/0xe4
LR [c019c130] queue_complete_cb+0xc4/0xe4
Call Trace:
[c7927f70] [c0300000] 0xc0300000 (unreliable)
[c7927f80] [c019c130] queue_complete_cb+0xc4/0xe4
[c7927fa0] [c0191e6c] hpsbpkt_thread+0xd0/0x18c
[c7927fd0] [c00472e0] kthread+0x78/0xb4
[c7927ff0] [c000d634] kernel_thread+0x4c/0x68
Instruction dump:
7d290194 38000001 5527103a 55292834 7d47402e 7d695850 7c005830 7d490039
7d400078 7c07412e 7d200026 55291ffe <0f090000> 7cc00106 542b0024 812b000c
---[ end trace 09713443cead1550 ]---
note: khpsbpkt[693] exited with preempt_count 1
pl=EF=BF=BD

=20




