Message-ID: <XFMail.20030501170456.balazs.konya@quark.lu.se>
MIME-Version: 1.0
From: Balazs Konya <balazs.konya@quark.lu.se>
Subject: cat /proc/bus/ieee1394/devices crashes the kernel
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 08:06:51 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: jamesq@uroam.com

Hello,

I have accidentally bumped into this serious system crash with ieee1394:

Having the firewire modules loaded (ohci1394,ieee1394,sbp2)
and running a raid on a couple of external disks via fireware the simple user
command 

cat /proc/bus/ieee1394/devices

causes a system crash.  

The details:


cat displayes a fraction of the devices files and then the system got
frozen:
----
[test@tathi test]$ cat  /proc/bus/ieee1394/devices
Node[00:1023]  GUID[0010b92000897828]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[01:1023]  GUID[00e0180000112638]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [01:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : no
    Cycle Master    : no
    IRM             : yes
    Bus Manager     : no
Node[02:1023]  GUID[0010b920003de23c]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[00:1023]  GUID[0010b920007a3527]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[01:1023]  GUID[0010b920007a2c46]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[02:1023]  GUID[0010b920007a2bf6]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[03:1023]  GUID[0010b920001f3939]:
  Vendor ID: `Maxtor' [0x0010b9]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(2)
    LSPD(2) MAX_REC(64) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: Maxtor [0010b9] / 1394 Storage Front Panel* [005000]
    Software Specifier ID: 0010b9
    Software Version: ceb001
    Length (in quads): 5
  Unit Directory 1:
    Vendor/Model ID: Maxtor [0010b9] / 5000XT  v1.00.00 [005000]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 11
Node[04:1023]  GUID[00004c010700081c]:
  Vendor ID: `Linux OHCI-1394' [0x00004c]
  Capabilitie
-----

(the "Capabilitie" was the last string being printed)

the kernel log:

---------
May  1 16:19:04 hathi kernel: md: updating md2 RAID superblock on device
May  1 16:19:04 hathi kernel: md: scsi/host1/bus0/target1/lun0/part1 [events:
00000003]<6>(write) scsi/host1/bus0/target1/lun0/part1's sb offset: 245103552
May  1 16:19:04 hathi kernel: md: syncing RAID array md2
May  1 16:19:04 hathi kernel: md: minimum _guaranteed_ reconstruction speed:
100 KB/sec/disc.
May  1 16:19:04 hathi kernel: md: using maximum available idle IO bandwith (but
not more
than 100000 KB/sec) for reconstruction.
May  1 16:19:04 hathi kernel: md: using 124k window, over a total of 245103552
blocks.
May  1 16:19:04 hathi kernel: md: scsi/host1/bus0/target0/lun0/part1 [events:
00000003]<6>(write) scsi/host1/bus0/target0/lun0/part1's sb offset: 245103552
May  1 16:19:04 hathi kernel: Unable to handle kernel NULL pointer dereference
at virtual address 00000073
May  1 16:19:04 hathi kernel:  printing eip:
May  1 16:19:04 hathi kernel: e0803131
May  1 16:19:04 hathi kernel: *pde = 00000000
May  1 16:19:04 hathi kernel: Oops: 0002
May  1 16:19:04 hathi kernel: sbp2 ohci1394 ieee1394 sr_mod cdrom sd_mod
scsimon scsi_mod nfsd af_packet sis900 supermount rtc ext3 jbd raid5 xor
May  1 16:19:04 hathi kernel: CPU:    0
May  1 16:19:04 hathi kernel: EIP:   
0010:[af_packet:__insmod_af_packet_O/lib/modules/2.4.21-ieee/kernel/net/pac+-454
351/96]    Not tainted
May  1 16:19:04 hathi kernel: EIP:    0010:[<e0803131>]    Not tainted
May  1 16:19:04 hathi kernel: EFLAGS: 00010202
May  1 16:19:04 hathi kernel: EIP is at E xor_block_R89170d11+0x11/0x440 [xor]
May  1 16:19:04 hathi kernel: eax: dfd0fe9c   ebx: e0806052   ecx: 00000005  
edx: dde10c00
May  1 16:19:04 hathi kernel: esi: 00000000   edi: 00000000   ebp: 00000005  
esp: dfd0fe1c
May  1 16:19:04 hathi kernel: ds: 0018   es: 0018   ss: 0018
May  1 16:19:04 hathi kernel: Process raid5d (pid: 11338, stackpage=dfd0f000)
May  1 16:19:04 hathi kernel: Stack: dfd0fe9c 00000005 00000006 00000005
00000000 00000000 00000000 00000000
May  1 16:19:04 hathi kernel:        00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000
May  1 16:19:04 hathi kernel:        00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000
May  1 16:19:04 hathi kernel: Call Trace:
May  1 16:19:04 hathi kernel: 
[af_packet:__insmod_af_packet_O/lib/modules/2.4.21-ieee/kernel/net/pac+-439014/9
6] E xor_block_R89170d11+0x3bfa/0x440 [xor]
May  1 16:19:04 hathi kernel:  [<e0806d1a>] E xor_block_R89170d11+0x3bfa/0x440
[xor]
May  1 16:19:04 hathi kernel: 
[af_packet:__insmod_af_packet_O/lib/modules/2.4.21-ieee/kernel/net/pac+-437174/9
6] E device_bsize+0x18a/0x1f50 [raid5]
May  1 16:19:04 hathi kernel:  [<e080744a>] E device_bsize+0x18a/0x1f50 [raid5]
May  1 16:19:04 hathi kernel:  [md_thread+219/320] md_thread+0xdb/0x140 [kernel]
May  1 16:19:04 hathi kernel:  [<c01fe85b>] md_thread+0xdb/0x140 [kernel]
May  1 16:19:04 hathi kernel:  [arch_kernel_thread+38/64]
arch_kernel_thread+0x26/0x40 [kernel]
May  1 16:19:04 hathi kernel:  [<c0107526>] arch_kernel_thread+0x26/0x40
[kernel]
May  1 16:19:04 hathi kernel:  [md_thread+0/320] md_thread+0x0/0x140 [kernel]
May  1 16:19:04 hathi kernel:  [<c01fe780>] md_thread+0x0/0x140 [kernel]
May  1 16:19:04 hathi kernel:
May  1 16:19:04 hathi kernel: Code: 20 49 6e 20 42 75 73 20 52 65 73 65 74 20
20 20 20 3a 20 6e
May  1 16:19:04 hathi kernel:  <6>md: scsi/host0/bus0/target3/lun0/part1
[events: 00000003]<6>(write) scsi/host0/bus0/target3/lun0/part1's sb offset:
245103552
May  1 16:19:04 hathi kernel: md: scsi/host0/bus0/target2/lun0/part1 [events:
00000003]<6>(write) scsi/host0/bus0/target2/lun0/part1's sb offset: 245103552
May  1 16:19:04 hathi kernel: md: scsi/host0/bus0/target0/lun0/part1 [events:
00000003]<6>(write) scsi/host0/bus0/target0/lun0/part1's sb offset: 245103552
May  1 16:19:04 hathi kernel: md: scsi/host0/bus0/target1/lun0/part1 [events:
00000003]<6>(write) scsi/host0/bus0/target1/lun0/part1's sb offset: 245103552
May  1 16:19:04 hathi kernel: md: ... autorun DONE.
May  1 16:19:27 hathi kernel: Unable to handle kernel paging request at virtual
address 47202930
May  1 16:19:27 hathi kernel:  printing eip:
May  1 16:19:27 hathi kernel: c0119d43
May  1 16:19:27 hathi kernel: *pde = 00000000
------

I could have the system crashed with cat the /proc/bus/ieee1394/devices
even without the raid running (only having the ieee modules loaded),
here is the log of another crash:

---
May  1 16:44:08 hathi kernel: Unable to handle kernel paging request at virtual
address ed87e1dc
May  1 16:44:08 hathi kernel:  printing eip:
May  1 16:44:08 hathi kernel: c0138210
May  1 16:44:08 hathi kernel: *pde = 00000000
May  1 16:44:08 hathi kernel: Oops: 0000
May  1 16:44:08 hathi kernel: scsimon sbp2 scsi_mod ohci1394 ieee1394 nfsd
af_packet sis900 supermount rtc ext3 jbd raid5 xor
May  1 16:44:08 hathi kernel: CPU:    0
May  1 16:44:08 hathi kernel: EIP:    0010:[__kmem_cache_alloc+64/224]    Not
tainted
May  1 16:44:08 hathi kernel: EIP:    0010:[<c0138210>]    Not tainted
May  1 16:44:08 hathi kernel: EFLAGS: 00010006
May  1 16:44:08 hathi kernel: EIP is at __kmem_cache_alloc+0x40/0xe0 [kernel]
May  1 16:44:08 hathi kernel: eax: 44207469   ebx: 44207469   ecx: dd061020  
edx: 00000520
May  1 16:44:08 hathi kernel: esi: c1587bb8   edi: 00000246   ebp: dcfcbf64  
esp: dcfcbf58
May  1 16:44:08 hathi kernel: ds: 0018   es: 0018   ss: 0018
May  1 16:44:08 hathi kernel: Process bash (pid: 1432, stackpage=dcfcb000)
May  1 16:44:08 hathi kernel: Stack: dcf72000 c1587bb8 fffffff4 dcfcbfa4
c011bad8 c1587bb8 000001f0 de8b96c0
May  1 16:44:08 hathi kernel:        dcffc3e0 dd1de3e0 fffffff2 00000000
bffff7e0 dcfcbfbc c0125e50 bffff7e0
May  1 16:44:08 hathi kernel:        dcfca000 bffff7e0 00000000 dcfcbfbc
c0107974 00000011 bffff7b0 dcfcbfc4
May  1 16:44:08 hathi kernel: Call Trace:
May  1 16:44:08 hathi kernel:  [do_fork+1560/1856] do_fork+0x618/0x740 [kernel]
May  1 16:44:08 hathi kernel:  [<c011bad8>] do_fork+0x618/0x740 [kernel]
May  1 16:44:08 hathi kernel:  [sys_rt_sigprocmask+240/352]
sys_rt_sigprocmask+0xf0/0x160 [kernel]
May  1 16:44:08 hathi kernel:  [<c0125e50>] sys_rt_sigprocmask+0xf0/0x160
[kernel]
May  1 16:44:08 hathi kernel:  [sys_fork+20/32] sys_fork+0x14/0x20 [kernel]
May  1 16:44:08 hathi kernel:  [<c0107974>] sys_fork+0x14/0x20 [kernel]
May  1 16:44:08 hathi kernel:  [system_call+51/64] system_call+0x33/0x40
[kernel]
May  1 16:44:08 hathi kernel:  [<c0109093>] system_call+0x33/0x40 [kernel]
May  1 16:44:08 hathi kernel:
May  1 16:44:08 hathi kernel: Code: 8b 44 81 18 0f af da 8b 51 0c 89 41 14 01
d3 40 74 0c 57 9d
---

I am using 2.4.21 kernel with the ieee driver's 28th April CVS snapshot.


regards,
Balazs Konya




