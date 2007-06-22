From: Dan Dennedy <dan@dennedy.org>
Subject: firewire BUG on libiec61883/test-mpeg2
Date: Thu, 21 Jun 2007 22:34:08 -0700
MIME-Version: 1.0
Message-Id: <200706212234.08746.dan@dennedy.org>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

To continue my juju testing tonight I pulled linux1394-2.6 git master and 
libraw1394 git juju. My DV device still has trouble just being recognized: no 
device file, no sys info, bad results in async reads (e.g. EUID), unable to 
interact with it. Is it because S100?

Therefore, I moved onto mpeg-2 (sbp2 is working fine for the casual activity i 
have used it thus far). libraw1394/testlibraw, libavc1394/romtest, 
libiec61883/plugreport, and libiec61883/plugctl all worked fine (async 
stuff). However, libiec61883/test-mpeg2 segfaults with following dmesg 
(nothing new really).

BUG: unable to handle kernel paging request at virtual address ffffffea
 printing eip:
f8992190
*pde = 00004067
*pte = 00000000
Oops: 0000 [#1]
PREEMPT SMP
[...]
CPU:    0
EIP:    0060:[<f8992190>]    Not tainted VLI
EFLAGS: 00210282   (2.6.22-rc4-ARCH-g1d4ec5f5 #4)
EIP is at fw_iso_context_destroy+0x0/0x10 [firewire_core]
eax: ffffffea   ebx: 00000008   ecx: f8993710   edx: f47a49e0
esi: f6a6d5e0   edi: 00000000   ebp: f7dd1668   esp: f67a9f5c
ds: 007b   es: 007b   fs: 00d8  gs: 0033  ss: 0068
Process lt-test-mpeg2 (pid: 3650, ti=f67a8000 task=f7c0ba90 task.ti=f67a8000)
Stack: f899373a 00000008 f47a49e0 f7e3a7f8 c0177287 00000000 00000000 dff63ba0
       f47a49e0 f7d77240 00000000 f47a49e0 c01745c9 f47a49e0 f7d77240 f7d772c0
       0000000b c01759f0 0000000b 0804b008 00000001 f67a8000 c01041a2 0000000b
Call Trace:
 [<f899373a>] fw_device_op_release+0x2a/0xe0 [firewire_core]
 [<c0177287>] __fput+0x97/0x170
 [<c01745c9>] filp_close+0x49/0x80
 [<c01759f0>] sys_close+0x70/0xd0
 [<c01041a2>] sysenter_past_esp+0x5f/0x85

-------

test-mpeg2 strace tail:

mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 
0xb7d9a000
set_thread_area({entry_number:-1 -> 6, base_addr:0xb7d9a6c0, limit:1048575, 
seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1, 
seg_not_present:0, useable:1}) = 0
mprotect(0xb7ebf000, 4096, PROT_READ)   = 0
mprotect(0xb7f19000, 4096, PROT_READ)   = 0
munmap(0xb7ec5000, 155585)              = 0
brk(0)                                  = 0x804b000
brk(0x8070000)                          = 0x8070000
epoll_create(16)                        = 3
pipe([4, 5])                            = 0
SYS_291(0xb7ef09c4, 0xffffffff, 0xb7ef09c4, 0x1, 0) = 6
SYS_292(0x6, 0xb7eef83d, 0x100, 0x1, 0xb7eef83d) = 1
epoll_ctl(3, EPOLL_CTL_ADD, 4, {EPOLLIN, {u32=134525704, 
u64=13253778770713948936}}) = 0
epoll_ctl(3, EPOLL_CTL_ADD, 6, {EPOLLIN, {u32=134525708, 
u64=13253778770713948940}}) = 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 7
fstat64(7, {st_mode=S_IFDIR|0755, st_size=0, ...}) = 0
fcntl64(7, F_SETFD, FD_CLOEXEC)         = 0
getdents64(7, /* 138 entries */, 4096)  = 4096
open("/dev/fw1", O_RDWR)                = 8
ioctl(8, 0xc0242300, 0xbfc9469c)        = 0
close(8)                                = 0
open("/dev/fw0", O_RDWR)                = 8
ioctl(8, 0xc0242300, 0xbfc9469c)        = 0
close(8)                                = 0
getdents64(7, /* 25 entries */, 4096)   = 736
getdents64(7, /* 0 entries */, 4096)    = 0
close(7)                                = 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 7
fstat64(7, {st_mode=S_IFDIR|0755, st_size=0, ...}) = 0
fcntl64(7, F_SETFD, FD_CLOEXEC)         = 0
getdents64(7, /* 138 entries */, 4096)  = 4096
open("/dev/fw1", O_RDWR)                = 8
ioctl(8, 0xc0242300, 0xbfc9469c)        = 0
epoll_ctl(3, EPOLL_CTL_ADD, 8, {EPOLLIN, {u32=134525712, 
u64=577780200751018768}}) = 0
open("/dev/fw0", O_RDWR)                = 9
ioctl(9, 0xc0242300, 0xbfc9469c)        = 0
epoll_ctl(3, EPOLL_CTL_ADD, 9, {EPOLLIN, {u32=134525744, 
u64=577780200751018800}}) = 0
getdents64(7, /* 25 entries */, 4096)   = 736
getdents64(7, /* 0 entries */, 4096)    = 0
open("/dev/fw0", O_RDWR)                = 10
epoll_ctl(3, EPOLL_CTL_ADD, 10, {EPOLLIN, {u32=134528036, 
u64=577881974296067108}}) = 0
ioctl(10, 0xc01c2308, 0xbfc945e4)       = -1 EINVAL (Invalid argument)
close(10 <unfinished ...>
+++ killed by SIGSEGV +++
Process 5795 detached




