From: Mathieu Chouquet-Stringer <mathieu@newview.com>
Subject: Re: status of 1394 in 2.5
Message-ID: <20021211215815.GA1087@shookay.newview.com>
References: <20021211150255.GI563@hopper.phunnypharm.org> <200212112033.gBBKX3ql003141@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200212112033.gBBKX3ql003141@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 14:27:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 11, 2002 at 09:36:45PM +0100, Stefan Richter wrote:
> if you like, please verify the bug in the stabilizing 2.4 tree
> too: http://svn.linux1394.org/linux1394/branches/linux-2.4/

Ok I just tried this branch. It works pretty well but I'm seeing the same
errors when I unplug the device (and I don't see some wieird fs errors
while using the drive).

So I'm wondering: is there any procedure to unplug a sbp2 device (umount it
and ...)?
I tried to unplug it like that (fs umounted) and here goes my kernel
BUG. Then, after a reboot, I manually removed sbp2 (the module) and
unplugged the ipod: kernel BUG comes again.

============8>============8>============8>============8>============8>
ksymoops 2.4.5 on i686 2.4.20-mat.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.20-mat/ (default)
     -m /boot/System.map-2.4.20-mat (default)

Warning: You did not tell me where to find symbol information.  I will
assume that the log matches the kernel and modules that are running
right now and I'll use the default options above for symbol resolution.
If the current kernel and/or modules do not match the log, you can get
more accurate output by telling me the kernel version and where to find
map, modules, ksyms etc.  ksymoops -h explains the options.

Dec 11 16:34:31 shookay kernel: kernel BUG at slab.c:1441!
Dec 11 16:34:31 shookay kernel: invalid operand: 0000
Dec 11 16:34:31 shookay kernel: CPU:    0
Dec 11 16:34:31 shookay kernel: EIP:    0010:[<c01346d0>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
Dec 11 16:34:31 shookay kernel: EFLAGS: 00010093
Dec 11 16:34:31 shookay kernel: eax: 00000000   ebx: 00000088   ecx: c14272b0   edx: c8a79fc0
Dec 11 16:34:31 shookay kernel: esi: c8a79f38   edi: 00000286   ebp: d5b6bf34   esp: d5b6bf14
Dec 11 16:34:31 shookay kernel: ds: 0018   es: 0018   ss: 0018
Dec 11 16:34:31 shookay kernel: Process knodemgrd (pid: 158, stackpage=d5b6b000)
Dec 11 16:34:31 shookay kernel: Stack: c8a79f3c d5b6bf50 d888e83a c7f321f4 c8a79040 0017cccc c8a79f3c 00000286 
Dec 11 16:34:31 shookay kernel:        d5b6bf50 c0133e0f c14272b0 c8a79f3c c8a79f3c d4fdd198 d4fdd198 d5b6bf6c 
Dec 11 16:34:31 shookay kernel:        d888e9bf c8a79f3c c8a79f3c d4fdd16c d78e8000 0000000c d5b6bf94 d888efa1 
Dec 11 16:34:31 shookay kernel: Call Trace:    [<d888e83a>] [<c0133e0f>] [<d888e9bf>] [<d888efa1>] [<d888fc8e>]
Dec 11 16:34:31 shookay kernel:   [<d8894d24>] [<d888f103>] [<d888f19a>] [<d8894d14>] [<d888f22a>] [<c01057ce>]
Dec 11 16:34:31 shookay kernel:   [<d888f1c0>]
Dec 11 16:34:31 shookay kernel: Code: 0f 0b a1 05 92 60 34 c0 8b 41 1c a9 00 08 00 00 74 35 8b 4d 


>>EIP; c01346d0 <kmem_cache_free_one+a0/210>   <=====

>>ecx; c14272b0 <_end+ff296c/1845471c>
>>edx; c8a79fc0 <_end+864567c/1845471c>
>>esi; c8a79f38 <_end+86455f4/1845471c>
>>ebp; d5b6bf34 <_end+157375f0/1845471c>
>>esp; d5b6bf14 <_end+157375d0/1845471c>

Trace; d888e83a <[ieee1394]nodemgr_call_policy+17a/1c0>
Trace; c0133e0f <kfree+5f/b0>
Trace; d888e9bf <[ieee1394]nodemgr_free_unit_directories+6f/90>
Trace; d888efa1 <[ieee1394]nodemgr_remove_node+71/a0>
Trace; d888fc8e <[ieee1394]__kstrtab_hpsb_make_readqpacket+1a/20>
Trace; d8894d24 <[ieee1394]node_list+0/8>
Trace; d888f103 <[ieee1394]nodemgr_node_probe_cleanup+43/50>
Trace; d888f19a <[ieee1394]nodemgr_node_probe+8a/b0>
Trace; d8894d14 <[ieee1394]nodemgr_serialize+0/10>
Trace; d888f22a <[ieee1394]nodemgr_host_thread+6a/b0>
Trace; c01057ce <kernel_thread+2e/40>
Trace; d888f1c0 <[ieee1394]nodemgr_host_thread+0/b0>

Code;  c01346d0 <kmem_cache_free_one+a0/210>
00000000 <_EIP>:
Code;  c01346d0 <kmem_cache_free_one+a0/210>   <=====
   0:   0f 0b                     ud2a      <=====
Code;  c01346d2 <kmem_cache_free_one+a2/210>
   2:   a1 05 92 60 34            mov    0x34609205,%eax
Code;  c01346d7 <kmem_cache_free_one+a7/210>
   7:   c0 8b 41 1c a9 00 08      rorb   $0x8,0xa91c41(%ebx)
Code;  c01346de <kmem_cache_free_one+ae/210>
   e:   00 00                     add    %al,(%eax)
Code;  c01346e0 <kmem_cache_free_one+b0/210>
  10:   74 35                     je     47 <_EIP+0x47>
Code;  c01346e2 <kmem_cache_free_one+b2/210>
  12:   8b 4d 00                  mov    0x0(%ebp),%ecx


1 warning issued.  Results may not be reliable.

============8>============8>============8>============8>============8>

Looks like there's a null pointer (or a double free) when the code goes
through the list "list_for_each_safe(lh, next, &node_list)" in
nodemgr_node_probe_cleanup.

-- 
Mathieu Chouquet-Stringer              E-Mail : mathieu@newview.com
    It is exactly because a man cannot do a thing that he is a
                      proper judge of it.
                      -- Oscar Wilde



