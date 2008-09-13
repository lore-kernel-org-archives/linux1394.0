Date: Sat, 13 Sep 2008 21:57:46 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
In-Reply-To: <1221325864.3323.3.camel@pisces.mit.edu>
Message-ID: <tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu> 
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sat, 2008-09-13 at 10:31 +0200, Stefan Richter wrote:
>> I now tested this patch with dvgrab 3.1 + libiec61883 v1.1.0 + 
>> libraw1394 v2.0.0 + miniDV camcorder + OHCI 1.0 Agere FW323 on x86-64 as 
>> well.  Alas dvgrab immediately fails with segmentation fault.  The 
>> kernel log contains:
>> dvgrab[12720] general protection ip:7f69469f0af7 sp:41c14e90 error:0 in 
>> libiec61883.so.0.1.0[7f69469e9000+c000]
>> 
> 
> Okay -- could you run that through gdb and get a backtrace?

Starting program: /usr/bin/dvgrab
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
[Thread debugging using libthread_db enabled]
[New Thread 0xb7adf6d0 (LWP 19804)]
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
---Type <return> to continue, or q <return> to quit---
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
(no debugging symbols found)
Found AV/C device with GUID 0x008088030960484b
[New Thread 0xb1138b90 (LWP 19807)]
[New Thread 0xb0896b90 (LWP 19808)]

"": buffer underrun near: timecode 00:01:00.01 date ????.??.?? ??:??:??
This error means that the frames could not be written fast enough.

"": buffer underrun near: timecode 170300220:-1324121640:-1324121620.134747808 date ????.??.?? ??:??:??
This error means that the frames could not be written fast enough.

"": buffer underrun near: timecode 170300220:-1324121640:-1324121620.134747808 date ????.??.?? ??:??:??
This error means that the frames could not be written fast enough.

Program received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xb0896b90 (LWP 19808)]
0xb7c64e7c in memcpy () from /lib/libc.so.6
(gdb) bt
#0  0xb7c64e7c in memcpy () from /lib/libc.so.6
#1  0xb7fa7516 in ?? () from /usr/lib/libiec61883.so.0
#2  0xb0937fac in ?? ()
#3  0xb08a1e08 in ?? ()
#4  0x000001e0 in ?? ()
#5  0x00000001 in ?? ()
#6  0xb0896188 in ?? ()
#7  0xbf017c70 in ?? ()
#8  0x00000000 in ?? ()

Well, I suppose I'm going to receive a request to rebuild with debug
symbols...


Anyhow, here is also strace output, in case there is anything helpful in
it.  The strace dump is being chopped off at slightly different points in
different attempts.  I suppose the really interesting bits are missing.
The camcorder is /dev/fw4.

Here is a strace dump that went further than most others:

[...]
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 113
fstat64(113, {st_mode=S_IFDIR|0755, st_size=3400, ...}) = 0
fcntl64(113, F_SETFD, FD_CLOEXEC)       = 0
getdents(113, /* 170 entries */, 4096)  = 3296
open("/dev/fw4", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3dc)      = 0
epoll_ctl(109, EPOLL_CTL_ADD, 114, {EPOLLIN, {u32=163578784, u64=163578784}}) = 0
open("/dev/fw3", O_RDWR)                = 115
ioctl(115, 0xc0242300, 0xbfada3dc)      = 0
epoll_ctl(109, EPOLL_CTL_ADD, 115, {EPOLLIN, {u32=163578816, u64=163578816}}) = 0
open("/dev/fw2", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
open("/dev/fw1", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
open("/dev/fw0", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
getdents(113, /* 0 entries */, 4096)    = 0
close(113)                              = 0
mmap2(NULL, 147456, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb08ff000
open("/dev/fw3", O_RDWR)                = 113
epoll_ctl(109, EPOLL_CTL_ADD, 113, {EPOLLIN, {u32=163581108, u64=163581108}}) = 0
ioctl(113, 0xc01c2308, 0xbfada3b4)      = 0
mmap2(NULL, 512000, PROT_READ, MAP_SHARED, 113, 0) = 0xb0882000
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0x4010230a, 0xbfada3dc)      = 0
mmap2(NULL, 8392704, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb0081000
mprotect(0xb0081000, 4096, PROT_NONE)   = 0
clone(child_stack=0xb08814a4, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0xb0881bd8, {entry_number:6, base_addr:0xb0881b90, limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1, seg_not_present:0, useable:1}, child_tidptr=0xb0881bd8) = 19865
rt_sigaction(SIGINT, {0x806c910, [INT], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGTERM, {0x806c910, [TERM], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGHUP, {0x806c910, [HUP], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGPIPE, {0x806c910, [PIPE], SA_RESTART}, {SIG_DFL}, 8) = 0
sched_get_priority_max(SCHED_RR)        = 99
sched_setscheduler(0, SCHED_RR, { 98 }) = 0
mlockall(MCL_CURRENT|MCL_FUTURE)        = 0
ioctl(9, 0xc0182302, 0xbfada1b8)        = 0
ioctl(8, 0x40242301, 0x98caca4)         = 8
epoll_wait(3, {{EPOLLIN, {u32=160211776, u64=160211776}}}, 32, -1) = 1
read(8, "\10S\300\t\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0", 16384) = 20
epoll_wait(3, {}, 32, 0)                = 0
upeek: ptrace(PTRACE_PEEKUSER,19863,24,0): No such process


[...]
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 7
fstat64(7, {st_mode=S_IFDIR|0755, st_size=3400, ...}) = 0
fcntl64(7, F_SETFD, FD_CLOEXEC)         = 0
getdents(7, /* 170 entries */, 4096)    = 3296
open("/dev/fw4", O_RDWR)                = 8
ioctl(8, 0xc0242300, 0xbfada1cc)        = 0
epoll_ctl(3, EPOLL_CTL_ADD, 8, {EPOLLIN, {u32=160211776, u64=160211776}}) = 0
open("/dev/fw3", O_RDWR)                = 9
ioctl(9, 0xc0242300, 0xbfada1cc)        = 0
epoll_ctl(3, EPOLL_CTL_ADD, 9, {EPOLLIN, {u32=160211808, u64=160211808}}) = 0
open("/dev/fw2", O_RDWR)                = 10
ioctl(10, 0xc0242300, 0xbfada1cc)       = 0
close(10)                               = 0
open("/dev/fw1", O_RDWR)                = 10
ioctl(10, 0xc0242300, 0xbfada1cc)       = 0
close(10)                               = 0
open("/dev/fw0", O_RDWR)                = 10
ioctl(10, 0xc0242300, 0xbfada1cc)       = 0
close(10)                               = 0
getdents(7, /* 0 entries */, 4096)      = 0
close(7)                                = 0
mmap2(NULL, 5246976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb75c9000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb74c8000
mmap2(NULL, 266240, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb7487000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) = 7
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb7386000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) = 10
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb7285000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) = 11
brk(0x990d000)                          = 0x990d000
[...]
[lots of repetitions of lines like the last seven]
[...]
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb1124000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) = 108
mmap2(NULL, 8392704, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb0923000
mprotect(0xb0923000, 4096, PROT_NONE)   = 0
clone(child_stack=0xb11234a4, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0xb1123bd8, {entry_number:6, base_addr:0xb1123b90, limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1, seg_not_present:0, useable:1}, child_tidptr=0xb1123bd8) = 19864
open("/dev/raw1394", O_RDWR)            = -1 ENOENT (No such file or directory)
open("/dev/raw1394", O_RDWR)            = -1 ENOENT (No such file or directory)
epoll_create(16)                        = 109
pipe([110, 111])                        = 0
inotify_init()                          = 112
inotify_add_watch(112, "/dev", IN_CREATE) = 1
epoll_ctl(109, EPOLL_CTL_ADD, 110, {EPOLLIN, {u32=163578776, u64=163578776}}) = 0
epoll_ctl(109, EPOLL_CTL_ADD, 112, {EPOLLIN, {u32=163578780, u64=163578780}}) = 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 113
fstat64(113, {st_mode=S_IFDIR|0755, st_size=3400, ...}) = 0
fcntl64(113, F_SETFD, FD_CLOEXEC)       = 0
getdents(113, /* 170 entries */, 4096)  = 3296
open("/dev/fw4", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3d8)      = 0
close(114)                              = 0
open("/dev/fw3", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3d8)      = 0
close(114)                              = 0
open("/dev/fw2", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3d8)      = 0
close(114)                              = 0
open("/dev/fw1", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3d8)      = 0
close(114)                              = 0
open("/dev/fw0", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3d8)      = 0
close(114)                              = 0
getdents(113, /* 0 entries */, 4096)    = 0
close(113)                              = 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY) = 113
fstat64(113, {st_mode=S_IFDIR|0755, st_size=3400, ...}) = 0
fcntl64(113, F_SETFD, FD_CLOEXEC)       = 0
getdents(113, /* 170 entries */, 4096)  = 3296
open("/dev/fw4", O_RDWR)                = 114
ioctl(114, 0xc0242300, 0xbfada3dc)      = 0
epoll_ctl(109, EPOLL_CTL_ADD, 114, {EPOLLIN, {u32=163578784, u64=163578784}}) = 0
open("/dev/fw3", O_RDWR)                = 115
ioctl(115, 0xc0242300, 0xbfada3dc)      = 0
epoll_ctl(109, EPOLL_CTL_ADD, 115, {EPOLLIN, {u32=163578816, u64=163578816}}) = 0
open("/dev/fw2", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
open("/dev/fw1", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
open("/dev/fw0", O_RDWR)                = 116
ioctl(116, 0xc0242300, 0xbfada3dc)      = 0
close(116)                              = 0
getdents(113, /* 0 entries */, 4096)    = 0
close(113)                              = 0
mmap2(NULL, 147456, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb08ff000
open("/dev/fw3", O_RDWR)                = 113
epoll_ctl(109, EPOLL_CTL_ADD, 113, {EPOLLIN, {u32=163581108, u64=163581108}}) = 0
ioctl(113, 0xc01c2308, 0xbfada3b4)      = 0
mmap2(NULL, 512000, PROT_READ, MAP_SHARED, 113, 0) = 0xb0882000
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0xc0182309, 0xbfada384)      = 250
ioctl(113, 0x4010230a, 0xbfada3dc)      = 0
mmap2(NULL, 8392704, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb0081000
mprotect(0xb0081000, 4096, PROT_NONE)   = 0
clone(child_stack=0xb08814a4, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0xb0881bd8, {entry_number:6, base_addr:0xb0881b90, limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1, seg_not_present:0, useable:1}, child_tidptr=0xb0881bd8) = 19865
rt_sigaction(SIGINT, {0x806c910, [INT], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGTERM, {0x806c910, [TERM], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGHUP, {0x806c910, [HUP], SA_RESTART}, {SIG_DFL}, 8) = 0
rt_sigaction(SIGPIPE, {0x806c910, [PIPE], SA_RESTART}, {SIG_DFL}, 8) = 0
sched_get_priority_max(SCHED_RR)        = 99
sched_setscheduler(0, SCHED_RR, { 98 }) = 0
mlockall(MCL_CURRENT|MCL_FUTURE)        = 0
ioctl(9, 0xc0182302, 0xbfada1b8)        = 0
ioctl(8, 0x40242301, 0x98caca4)         = 8
epoll_wait(3, {{EPOLLIN, {u32=160211776, u64=160211776}}}, 32, -1) = 1
read(8, "\10S\300\t\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0", 16384) = 20
epoll_wait(3, {}, 32, 0)                = 0
upeek: ptrace(PTRACE_PEEKUSER,19863,24,0): No such process


-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/




