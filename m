From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: clean up on crash broken
References: <200304151031.29711.Daniel.A.Christian@NASA.gov> <200304151230.14002.Daniel.A.Christian@NASA.gov> <20030415194006.GF16706@phunnypharm.org>
In-Reply-To: <20030415194006.GF16706@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200304151307.32431.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 13:08:06 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 15 April 2003 12:40, Ben Collins wrote:
> Yeah, that's what I figured, which was why I suggested the kernel
> logs. You need to run this crash through ksymoops so we can see the
> traceback where it is occuring.

I don't have problems if the camera is un-plugged before the driver is 
removed.  I can remove video1394 and raw1394 without problems.  The 
fault happens when ohci1394 and/or ieee1394 is removed.

Here is the ksymoops output:
ksymoops 2.4.4 on i686 2.4.20-fsl.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.20-fsl/ (default)
     -m /boot/System.map-2.4.20-fsl (specified)

Warning (compare_ksyms_lsmod): module ohci1394 is in lsmod but not in 
ksyms, probably no symbols exported
Unable to handle kernel paging request at virtual address f89c48ac
f89a8cfc
*pde = 019d6067
Oops: 0000
CPU:    0
EIP:    0010:[<f89a8cfc>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010086
eax: f89c48a0   ebx: f5c7ca40   ecx: 00000000   edx: 00000001
esi: f5c7c880   edi: f6bab400   ebp: 00000046   esp: f12b3f00
ds: 0018   es: 0018   ss: 0018
Process rmmod (pid: 5912, stackpage=f12b3000)
Stack: f6bab400 f89aae77 f6dd0000 f89a92a6 f6bab400 f89abee0 f89aae77 
00000000 
       000003ff 02000dd2 00d0f540 f89aac96 f5c7ce40 f5a4dd80 f89a9a2b 
f6bab400 
       f5488640 f6dd0000 00000000 00000000 f89a62dd f6dd0000 f6dd0000 
f89bade0 
Call Trace:    [<f89aae77>] [<f89a92a6>] [<f89abee0>] [<f89aae77>] 
[<f89aac96>]
  [<f89a9a2b>] [<f89a62dd>] [<f89bade0>] [<f89a5d6d>] [<f89bade0>] 
[<f89b7b0e>]
  [<c01c0e3f>] [<f89b7e0a>] [<f89bade0>] [<c011daee>] [<c011cec1>] 
[<c0108a1f>]
Code: 8b 40 0c 85 c0 74 04 53 ff d0 58 53 e8 43 ff ff ff 53 68 28 

>>EIP; f89a8cfc <[ieee1394]nodemgr_free_unit_directories+2c/80>   <=====
Trace; f89aae77 <[ieee1394]__kstrtab_fill_async_lock_resp+17/1f>
Trace; f89a92a6 <[ieee1394]nodemgr_remove_node+56/80>
Trace; f89abee0 <[ieee1394]__kstrtab_hpsb_iso_wake+6dd/625d>
Trace; f89aae77 <[ieee1394]__kstrtab_fill_async_lock_resp+17/1f>
Trace; f89aac96 <[ieee1394]__ksymtab_dma_region_init+6/8>
Trace; f89a9a2b <[ieee1394]nodemgr_remove_host+db/100>
Trace; f89a62dd <[ieee1394]highlevel_remove_host+2d/70>
Trace; f89bade0 <[ieee1394]hl+9118/1f398>
Trace; f89a5d6d <[ieee1394]hpsb_remove_host+1d/70>
Trace; f89bade0 <[ieee1394]hl+9118/1f398>
Trace; f89b7b0e <[ieee1394]hl+5e46/1f398>
Trace; c01c0e3f <pci_unregister_driver+3f/60>
Trace; f89b7e0a <[ieee1394]hl+6142/1f398>
Trace; f89bade0 <[ieee1394]hl+9118/1f398>
Trace; c011daee <free_module+1e/e0>
Trace; c011cec1 <sys_delete_module+131/290>
Trace; c0108a1f <system_call+33/38>
Code;  f89a8cfc <[ieee1394]nodemgr_free_unit_directories+2c/80>
00000000 <_EIP>:
Code;  f89a8cfc <[ieee1394]nodemgr_free_unit_directories+2c/80>   <=====
   0:   8b 40 0c                  mov    0xc(%eax),%eax   <=====
Code;  f89a8cff <[ieee1394]nodemgr_free_unit_directories+2f/80>
   3:   85 c0                     test   %eax,%eax
Code;  f89a8d01 <[ieee1394]nodemgr_free_unit_directories+31/80>
   5:   74 04                     je     b <_EIP+0xb> f89a8d07 
<[ieee1394]nodemgr_free_unit_directories+37/80>
Code;  f89a8d03 <[ieee1394]nodemgr_free_unit_directories+33/80>
   7:   53                        push   %ebx
Code;  f89a8d04 <[ieee1394]nodemgr_free_unit_directories+34/80>
   8:   ff d0                     call   *%eax
Code;  f89a8d06 <[ieee1394]nodemgr_free_unit_directories+36/80>
   a:   58                        pop    %eax
Code;  f89a8d07 <[ieee1394]nodemgr_free_unit_directories+37/80>
   b:   53                        push   %ebx
Code;  f89a8d08 <[ieee1394]nodemgr_free_unit_directories+38/80>
   c:   e8 43 ff ff ff            call   ffffff54 <_EIP+0xffffff54> 
f89a8c50 <[ieee1394]nodemgr_release_unit_directory+0/50>
Code;  f89a8d0d <[ieee1394]nodemgr_free_unit_directories+3d/80>
  11:   53                        push   %ebx
Code;  f89a8d0e <[ieee1394]nodemgr_free_unit_directories+3e/80>
  12:   68 28 00 00 00            push   $0x28


1 warning issued.  Results may not be reliable.



