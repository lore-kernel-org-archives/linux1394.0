From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: get_shutter causing lock ups
MIME-Version: 1.0
Message-Id: <200306271003.24156.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 10:04:03 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

P.S.  Mailman seems to have stopped delivering mail to me (probably due 
to some bouces during a system upgrade).  It will e-mail me my 
password, and I tried disabling and re-enabling delivery, but I still 
get nothing.  Is there any way to reset mailman?

First, the crashes seem to have nothing with get_shutter.  I commented 
that out and I still get crashes.  It doesn't happen the first time the 
program is running.  Of course, get_shutter and get_gain were still 
getting bogus info.

Could I be shutting down the video transmission wrong?  For each camera, 
I do:
	dc1394_stop_iso_transmission (camInfo[ii].adapter, cameras[ii].node);
	dc1394_dma_unlisten (camInfo[ii].adapter, &cameras[ii]);
	dc1394_dma_release_camera (camInfo[ii].adapter, &cameras[ii]);


Yes, there is an oops (trace below).  I'm running 2.4.21 on a dual 
Athlon with 962 plus the root node patch.  It's tainted by the Nvidia 
driver.

-Dan

Unable to handle kernel NULL pointer dereference at virtual address 
000004b8
f89aa663
*pde = 00000000
Oops: 0002
CPU:    1
EIP:    0010:[<f89aa663>]    Tainted: P 
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010006
eax: 000004c0   ebx: f6eb8d80   ecx: 00000006   edx: f231b440
esi: f1d5a000   edi: 00000004   ebp: ffffffe7   esp: f1d5bf04
ds: 0018   es: 0018   ss: 0018
Process stereograb (pid: 2106, stackpage=f1d5b000)
Stack: f634d800 f64d9240 00000246 f723dedc f1d543c0 00000000 f1d5a000 
40457000 
       f1d5a000 00000000 f1d5a000 00030002 00000000 f6c73000 c018f757 
f6c73000 
       f6cc4140 4001f000 0000003e 0000003e 4001f03e c0193f50 00000001 
00000006 
Call Trace:    [<c018f757>] [<c0193f50>] [<c0152d56>] [<c0108d73>]
Code: c7 40 f8 00 00 00 00 c6 83 a0 00 00 00 01 ff 4e 04 8b 46 14 

>>EIP; f89aa663 <[video1394]video1394_ioctl+763/10e0>   <=====
Trace; c018f757 <tty_hung_up_p+607/2340>
Trace; c0193f50 <tty_unregister_driver+2590/2a50>
Trace; c0152d56 <kill_fasync+446/4c0>
Trace; c0108d73 <__read_lock_failed+12c7/16d4>
Code;  f89aa663 <[video1394]video1394_ioctl+763/10e0>
00000000 <_EIP>:
Code;  f89aa663 <[video1394]video1394_ioctl+763/10e0>   <=====
   0:   c7 40 f8 00 00 00 00      movl   $0x0,0xfffffff8(%eax)   <=====
Code;  f89aa66a <[video1394]video1394_ioctl+76a/10e0>
   7:   c6 83 a0 00 00 00 01      movb   $0x1,0xa0(%ebx)
Code;  f89aa671 <[video1394]video1394_ioctl+771/10e0>
   e:   ff 4e 04                  decl   0x4(%esi)
Code;  f89aa674 <[video1394]video1394_ioctl+774/10e0>
  11:   8b 46 14                  mov    0x14(%esi),%eax



