From: Jim Radford <radford@indigita.com>
Subject: Re: sbp2: scsi_id corrupt in sbp2scsi_queuecommand
Message-ID: <20030417051248.GA19608@indigita.com>
References: <20030417015328.GA12802@indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030417015328.GA12802@indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 22:14:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, Apr 16, 2003 at 06:53:34PM -0700, Jim Radford wrote:
> While the sbp2 module was initializing I got the following oops in
> sbp2scsi_queuecommand (latest svn, linux-2.4.20) where

>    scsi_id = hi->scsi_id[SCpnt->target];

> yields 0x153622c0 which doesn't look like a kernel address.

Here a similar crash with debugging turned on plus a few printks for
extra info.  The executive summary is:

  sbp2_disconnect
  sbp2_remove_device
  sbp2_complete_all_commands
     free orbs
     scsi_id[target] = NULL;
  reset requested
  sbp2scsi_queuecommand
     scsi_id[target]->ne; /* Bang! */

This is very repeatable.  I just do the following in a loop.

  rmmod sbp2 && rmmod ide-scsi && rmmod scsi_mod && rmmod raw1394 && rmmod ohci1394 && rmmod ieee1394
  insmod ./ieee1394.o && insmod ./ohci1394.o && insmod ./sbp2.o && insmod ./raw1394.o

-Jim

SBP-2 module load options:
- Max speed supported: S400
- Max sectors per I/O supported: 255
- Max outstanding commands supported: 64
- Max outstanding commands per lun supported: 1
- Serialized I/O (debug): no
- Exclusive login: yes
ieee1394: sbp2: sbp2scsi_queuecommand
Yo, Yo, Yo. Target target=0 SCpnt=dd18be00 hi=db6e5bec
Yo, Yo, Yo. scsi_id=dd9b2ce4
Yo, Yo, Yo. ne=db6e5adc
ieee1394: sbp2: sbp2_send_command
[scsi command]
   Inquiry 00 00 00 ff 00
ieee1394: sbp2: SCSI transfer size = 100
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No scatter/gather
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: sbp2: aborting sbp2 command
Inquiry 00 00 00 ff 00
ieee1394: sbp2: Found command to abort
ieee1394: sbp2: sbp2_agent_reset
ieee1394: sbp2: sbp2_complete_all_commands
ieee1394: sbp2: sbp2scsi_queuecommand
Yo, Yo, Yo. Target target=0 SCpnt=dd18be00 hi=db6e5bec
Yo, Yo, Yo. scsi_id=dd9b2ce4
Yo, Yo, Yo. ne=db6e5adc
ieee1394: sbp2: sbp2_send_command
[scsi command]
   Test Unit Ready 00 00 00 00 00
ieee1394: sbp2: SCSI transfer size = 0
ieee1394: sbp2: SCSI s/g elements = 0
ieee1394: sbp2: No data transfer
ieee1394: sbp2: sbp2_check_sbp2_command
ieee1394: Device removed: Node[05:1023]  GUID[0030dd005000209f]  []
ieee1394: sbp2: sbp2_disconnect
ieee1394: sbp2: sbp2_logout_device
ieee1394: sbp2: Logged out of SBP-2 device
ieee1394: sbp2: sbp2_remove_device
ieee1394: sbp2: sbp2_complete_all_commands
ieee1394: sbp2: Found pending command to complete
ieee1394: sbp2: SBP-2 device removed, SCSI ID = 0
ieee1394: sbp2: reset requested
ieee1394: sbp2: sbp2scsi_queuecommand
Yo, Yo, Yo. Target target=0 SCpnt=dd18be00 hi=db6e5bec
Yo, Yo, Yo. scsi_id=00000000
Unable to handle kernel NULL pointer dereference at virtual address 000000a8
 printing eip:
e091d7c0
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<e091d7c0>]    Not tainted
EFLAGS: 00010086
eax: 00000023   ebx: dd18be00   ecx: ddaf4000   edx: 00000001
esi: 00000000   edi: d8c95f5c   ebp: d8c95f10   esp: d8c95eec
ds: 0018   es: 0018   ss: 0018
Process scsi_eh_0 (pid: 951, stackpage=d8c95000)
Stack: e091fccf 00000000 00000010 00000292 d8c95f48 d8c95f5c d8c95f48 00000000
       db6e5bec d8c95f5c e0908550 dd18be00 e0907fb0 dd18be00 dd18be58 dd18bf50
       d8c95f48 db6e59cc 00000000 00000000 00000000 d8c95f54 d8c95f54 00000000
Call Trace:    [<e091fccf>] [<e0908550>] [<e0907fb0>] [<e0908368>] [<e0908fa9>]
  [<e0909688>] [<c0107358>]

Code: 8b 86 a8 00 00 00 50 68 ed fc 91 e0 e8 6f b4 7f df 83 c4 14
Reading Oops report from the terminal
Unable to handle kernel NULL pointer dereference at virtual address 000000a8
e091d7c0
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<e091d7c0>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010086
eax: 00000023   ebx: dd18be00   ecx: ddaf4000   edx: 00000001
esi: 00000000   edi: d8c95f5c   ebp: d8c95f10   esp: d8c95eec
ds: 0018   es: 0018   ss: 0018
Process scsi_eh_0 (pid: 951, stackpage=d8c95000)
Stack: e091fccf 00000000 00000010 00000292 d8c95f48 d8c95f5c d8c95f48 00000000
       db6e5bec d8c95f5c e0908550 dd18be00 e0907fb0 dd18be00 dd18be58 dd18bf50
       d8c95f48 db6e59cc 00000000 00000000 00000000 d8c95f54 d8c95f54 00000000
Call Trace:    [<e091fccf>] [<e0908550>] [<e0907fb0>] [<e0908368>] [<e0908fa9>]
  [<e0909688>] [<c0107358>]
Code: 8b 86 a8 00 00 00 50 68 ed fc 91 e0 e8 6f b4 7f df 83 c4 14


>>EIP; e091d7c0 <[sbp2]sbp2scsi_queuecommand+a0/1e0>   <=====

>>ebx; dd18be00 <_end+1ceeebd0/2056fe30>
>>ecx; ddaf4000 <_end+1d856dd0/2056fe30>
>>edi; d8c95f5c <_end+189f8d2c/2056fe30>
>>ebp; d8c95f10 <_end+189f8ce0/2056fe30>
>>esp; d8c95eec <_end+189f8cbc/2056fe30>

Trace; e091fccf <[sbp2]__module_license+19f7/222d>
Trace; e0908550 <[scsi_mod]scsi_send_eh_cmnd+a0/1d0>
Trace; e0907fb0 <[scsi_mod]scsi_eh_done+0/70>
Trace; e0908368 <[scsi_mod]scsi_test_unit_ready+88/110>
Trace; e0908fa9 <[scsi_mod]scsi_unjam_host+439/9e0>
Trace; e0909688 <[scsi_mod]scsi_error_handler+138/1a0>
Trace; c0107358 <arch_kernel_thread+28/40>

Code;  e091d7c0 <[sbp2]sbp2scsi_queuecommand+a0/1e0>
00000000 <_EIP>:
Code;  e091d7c0 <[sbp2]sbp2scsi_queuecommand+a0/1e0>   <=====
   0:   8b 86 a8 00 00 00         mov    0xa8(%esi),%eax   <=====
Code;  e091d7c6 <[sbp2]sbp2scsi_queuecommand+a6/1e0>
   6:   50                        push   %eax
Code;  e091d7c7 <[sbp2]sbp2scsi_queuecommand+a7/1e0>
   7:   68 ed fc 91 e0            push   $0xe091fced
Code;  e091d7cc <[sbp2]sbp2scsi_queuecommand+ac/1e0>
   c:   e8 6f b4 7f df            call   df7fb480 <_EIP+0xdf7fb480>
Code;  e091d7d1 <[sbp2]sbp2scsi_queuecommand+b1/1e0>
  11:   83 c4 14                  add    $0x14,%esp




