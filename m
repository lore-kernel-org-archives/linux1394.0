From: Jim Radford <radford@indigita.com>
Subject: sbp2: scsi_id corrupt in sbp2scsi_queuecommand
Message-ID: <20030417015328.GA12802@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 18:54:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

While the sbp2 module was initializing I got the following oops in
sbp2scsi_queuecommand (latest svn, linux-2.4.20) where

   scsi_id = hi->scsi_id[SCpnt->target];

yields 0x153622c0 which doesn't look like a kernel address.

-Jim

Unable to handle kernel paging request at virtual address 15362368
 printing eip:
e091d52b
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<e091d52b>]    Not tainted
EFLAGS: 00013093
eax: 153622c0   ebx: dc12aa00   ecx: dc12aa00   edx: d9b57b64
esi: dcdd3f48   edi: 153622c0   ebp: dcdd3f10   esp: dcdd3ef8
ds: 0018   es: 0018   ss: 0018
Process scsi_eh_0 (pid: 5239, stackpage=dcdd3000)
Stack: 00003292 dcdd3f48 dcdd3f5c dcdd3f48 153622c0 d9b57b64 dcdd3f5c e0908550
       dc12aa00 e0907fb0 dc12aa00 dc12aa58 dc12ab50 dcdd3f48 d9b57e94 00000000
       00000000 00000000 dcdd3f54 dcdd3f54 00000000 00000000 00000000 dcdd3f54
Call Trace:    [<e0908550>] [<e0907fb0>] [<e0908368>] [<e090912d>] [<e0909688>]
  [<c0107358>]

Code: 8b 87 a8 00 00 00 8b 50 10 8b 52 0c 39 50 20 74 1c 68 e0 e6
Unable to handle kernel paging request at virtual address 15362368
e091d52b
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<e091d52b>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00013093
eax: 153622c0   ebx: dc12aa00   ecx: dc12aa00   edx: d9b57b64
esi: dcdd3f48   edi: 153622c0   ebp: dcdd3f10   esp: dcdd3ef8
ds: 0018   es: 0018   ss: 0018
Process scsi_eh_0 (pid: 5239, stackpage=dcdd3000)
Stack: 00003292 dcdd3f48 dcdd3f5c dcdd3f48 153622c0 d9b57b64 dcdd3f5c e0908550
       dc12aa00 e0907fb0 dc12aa00 dc12aa58 dc12ab50 dcdd3f48 d9b57e94 00000000
       00000000 00000000 dcdd3f54 dcdd3f54 00000000 00000000 00000000 dcdd3f54
Call Trace:    [<e0908550>] [<e0907fb0>] [<e0908368>] [<e090912d>] [<e0909688>]
  [<c0107358>]
Code: 8b 87 a8 00 00 00 8b 50 10 8b 52 0c 39 50 20 74 1c 68 e0 e6


>>EIP; e091d52b <[sbp2]sbp2scsi_queuecommand+eb/160>   <=====

>>ebx; dc12aa00 <_end+1be8d7d0/2056fe30>
>>ecx; dc12aa00 <_end+1be8d7d0/2056fe30>
>>edx; d9b57b64 <_end+198ba934/2056fe30>
>>esi; dcdd3f48 <_end+1cb36d18/2056fe30>
>>ebp; dcdd3f10 <_end+1cb36ce0/2056fe30>
>>esp; dcdd3ef8 <_end+1cb36cc8/2056fe30>

Trace; e0908550 <[scsi_mod]scsi_send_eh_cmnd+a0/1d0>
Trace; e0907fb0 <[scsi_mod]scsi_eh_done+0/70>
Trace; e0908368 <[scsi_mod]scsi_test_unit_ready+88/110>
Trace; e090912d <[scsi_mod]scsi_unjam_host+5bd/9e0>
Trace; e0909688 <[scsi_mod]scsi_error_handler+138/1a0>
Trace; c0107358 <arch_kernel_thread+28/40>

Code;  e091d52b <[sbp2]sbp2scsi_queuecommand+eb/160>
00000000 <_EIP>:
Code;  e091d52b <[sbp2]sbp2scsi_queuecommand+eb/160>   <=====
   0:   8b 87 a8 00 00 00         mov    0xa8(%edi),%eax   <=====
Code;  e091d531 <[sbp2]sbp2scsi_queuecommand+f1/160>
   6:   8b 50 10                  mov    0x10(%eax),%edx
Code;  e091d534 <[sbp2]sbp2scsi_queuecommand+f4/160>
   9:   8b 52 0c                  mov    0xc(%edx),%edx
Code;  e091d537 <[sbp2]sbp2scsi_queuecommand+f7/160>
   c:   39 50 20                  cmp    %edx,0x20(%eax)
Code;  e091d53a <[sbp2]sbp2scsi_queuecommand+fa/160>
   f:   74 1c                     je     2d <_EIP+0x2d>
Code;  e091d53c <[sbp2]sbp2scsi_queuecommand+fc/160>
  11:   68 e0 e6 00 00            push   $0xe6e0



