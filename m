References: <1397386.z0JjEZQvmx@nano> <20110731125156.13208bf5@stein>
	<2551171.bEa9yiqdyn@nano> <20110803133711.00419e7b@stein>
	<20110804212034.223d3a07@stein> <20110804214632.66293d43@stein>
	<20110804232458.1fccc379@stein> <20110807152018.44efbff0@stein>
	<courier.000000004E4656E1.00007EEC@p600.netmaster.dk>
	<20110813140914.61c5b847@stein>
	<courier.000000004E467F0E.000002E6@p600.netmaster.dk>
	<20110813174213.75cb0e3f@stein>
In-Reply-To: <20110813174213.75cb0e3f@stein>
From: tps <tps@netmaster.dk>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the
	Config ROM
Date: Sat, 13 Aug 2011 20:33:15 +0200
Mime-Version: 1.0
Message-ID: <courier.000000004E46C36B.000006A5@p600.netmaster.dk>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, =?utf-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>

Stefan Richter writes:=20

> On Aug 13 tps wrote:
>> I did the 'echo 3 . . .' before I turned on the Panasonic AG-EZ30 and th=
en=20
>> I did `dvgrab -noavc -card 0`. That did not put more info into `dmesg` w=
hen=20
>> I ran `dvgrab -noavc -card 0`=20=20
>>=20
>> Here is dmesg:=20=20
>>=20
>> [  692.276072] firewire_ohci: AT spd 0 tl 07, ffc1 -> ffc0, ack_pending =
, QR req, fffff000043c
>> [  692.283773] firewire_ohci: AR spd 0 tl 07, ffc0 -> ffc1, ack_complete=
, QR resp =3D 10575073
>> [  692.284070] firewire_core: created device fw1: GUID 0080458010575073,=
 S100
>> [  706.318608] dvgrab[1898]: segfault at 5ed8f23c ip 0806c8b2 sp b05cb07=
0 error 4 in dvgrab[8048000+3e000]
>=20
> So there was no FireWire traffic involved up until the segfault.
> Try "strace dvgrab -noavc -card 0" then.

execve("/usr/bin/dvgrab", ["dvgrab", "-noavc", "-card", "0"], [/* 42 vars=20
*/]) =3D 0
brk(0)                                  =3D 0x9d5d000
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
mmap2(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77eb000
access("/etc/ld.so.preload", R_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/etc/ld.so.cache", O_RDONLY)      =3D 3
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D70690, ...}) =3D 0
mmap2(NULL, 70690, PROT_READ, MAP_PRIVATE, 3, 0) =3D 0xb77d9000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/libraw1394.so.11", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\3003\0\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D50976, ...}) =3D 0
mmap2(NULL, 53844, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0xfa2000
mmap2(0xfae000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb) =3D 0xfae000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/libavc1394.so.0", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0`\23\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D17756, ...}) =3D 0
mmap2(NULL, 16496, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x9c2000
mmap2(0x9c5000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3) =3D 0x9c5000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/librom1394.so.0", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0`\v\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D13628, ...}) =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d8000
mmap2(NULL, 16460, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x1a5000
mmap2(0x1a8000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2) =3D 0x1a8000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/libiec61883.so.0", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0p&\0\0004\0\0\0"..., 512) =
=3D=20
512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D46572, ...}) =3D 0
mmap2(NULL, 49676, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x651000
mmap2(0x65c000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa) =3D 0x65c000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/libdv.so.4", O_RDONLY)   =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\340/\0\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D109348, ...}) =3D 0
mmap2(NULL, 162784, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0xc60000
mmap2(0xc79000, 12288, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18) =3D 0xc79000
mmap2(0xc7c000, 48096, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0xc7c000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/libquicktime.so.1", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\20Q\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D463612, ...}) =3D 0
mmap2(NULL, 470572, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x7d1000
mmap2(0x840000, 12288, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6e) =3D 0x840000
mmap2(0x843000, 3628, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0x843000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libpthread.so.0", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\20M\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0755, st_size=3D121644, ...}) =3D 0
mmap2(NULL, 98824, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x873000
mmap2(0x888000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15) =3D 0x888000
mmap2(0x88a000, 4616, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0x88a000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libm.so.6", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\2604\0\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D149392, ...}) =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d7000
mmap2(NULL, 151680, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0xe70000
mmap2(0xe94000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x23) =3D 0xe94000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libz.so.1", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0`\27\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D79476, ...}) =3D 0
mmap2(NULL, 82192, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x90b000
mmap2(0x91e000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12) =3D 0x91e000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libdl.so.2", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0@\n\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D9736, ...}) =3D 0
mmap2(NULL, 12408, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0xa04000
mmap2(0xa06000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1) =3D 0xa06000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/i386-linux-gnu/libjpeg.so.62", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\240\36\0\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D124304, ...}) =3D 0
mmap2(NULL, 127068, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x3a1000
mmap2(0x3bf000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d) =3D 0x3bf000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/usr/lib/i386-linux-gnu/libstdc++.so.6", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\340B\4\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D930044, ...}) =3D 0
mmap2(NULL, 959532, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0x446000
mmap2(0x525000, 20480, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xde) =3D 0x525000
mmap2(0x52a000, 25644, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0x52a000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libgcc_s.so.1", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0P\37\0\0004\0\0\0"..., 512)=
=20
=3D 512
fstat64(3, {st_mode=3DS_IFREG|0644, st_size=3D108040, ...}) =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d6000
mmap2(NULL, 111148, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) =
=3D=20
0xf4b000
mmap2(0xf65000, 8192, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x19) =3D 0xf65000
close(3)                                =3D 0
access("/etc/ld.so.nohwcap", F_OK)      =3D -1 ENOENT (No such file or=20
directory)
open("/lib/i386-linux-gnu/libc.so.6", O_RDONLY) =3D 3
read(3,=20
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\220o\1\0004\0\0\0"...,=20
512) =3D 512
fstat64(3, {st_mode=3DS_IFREG|0755, st_size=3D1434180, ...}) =3D 0
mmap2(NULL, 1444360, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0)=
=20
=3D 0x1aa000
mprotect(0x304000, 4096, PROT_NONE)     =3D 0
mmap2(0x305000, 12288, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15a) =3D 0x305000
mmap2(0x308000, 10760, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) =3D 0x308000
close(3)                                =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d5000
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d4000
set_thread_area({entry_number:-1 -> 6, base_addr:0xb77d46d0, limit:1048575,=
=20
seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1,=20
seg_not_present:0, useable:1}) =3D 0
mprotect(0x305000, 8192, PROT_READ)     =3D 0
mprotect(0xf65000, 4096, PROT_READ)     =3D 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) =
=3D=20
0xb77d3000
mprotect(0x525000, 16384, PROT_READ)    =3D 0
mprotect(0x3bf000, 4096, PROT_READ)     =3D 0
mprotect(0xa06000, 4096, PROT_READ)     =3D 0
mprotect(0x91e000, 4096, PROT_READ)     =3D 0
mprotect(0xe94000, 4096, PROT_READ)     =3D 0
mprotect(0x888000, 4096, PROT_READ)     =3D 0
mprotect(0x840000, 4096, PROT_READ)     =3D 0
mprotect(0xc60000, 102400, PROT_READ|PROT_WRITE) =3D 0
mprotect(0xc60000, 102400, PROT_READ|PROT_EXEC) =3D 0
mprotect(0xc79000, 4096, PROT_READ)     =3D 0
mprotect(0x65c000, 4096, PROT_READ)     =3D 0
mprotect(0x1a8000, 4096, PROT_READ)     =3D 0
mprotect(0x9c5000, 4096, PROT_READ)     =3D 0
mprotect(0xfae000, 4096, PROT_READ)     =3D 0
mprotect(0x8086000, 4096, PROT_READ)    =3D 0
mprotect(0x578000, 4096, PROT_READ)     =3D 0
munmap(0xb77d9000, 70690)               =3D 0
set_tid_address(0xb77d4738)             =3D 7382
set_robust_list(0xb77d4740, 0xc)        =3D 0
futex(0xbf9a6bb0, FUTEX_WAKE_PRIVATE, 1) =3D 0
futex(0xbf9a6bb0, FUTEX_WAIT_BITSET_PRIVATE|FUTEX_CLOCK_REALTIME, 1, NULL,=
=20
bf9a6bc0) =3D -1 EAGAIN (Resource temporarily unavailable)
rt_sigaction(SIGRTMIN, {0x8776e0, [], SA_SIGINFO}, NULL, 8) =3D 0
rt_sigaction(SIGRT_1, {0x877760, [], SA_RESTART|SA_SIGINFO}, NULL, 8) =3D 0
rt_sigprocmask(SIG_UNBLOCK, [RTMIN RT_1], NULL, 8) =3D 0
getrlimit(RLIMIT_STACK, {rlim_cur=3D8192*1024, rlim_max=3DRLIM_INFINITY}) =
=3D 0
uname({sys=3D"Linux", node=3D"t60", ...})   =3D 0
futex(0x52a81c, FUTEX_WAKE_PRIVATE, 2147483647) =3D 0
fcntl64(2, F_SETFL, O_RDONLY|O_NONBLOCK) =3D 0
brk(0)                                  =3D 0x9d5d000
brk(0x9d7e000)                          =3D 0x9d7e000
open("/dev/raw1394", O_RDWR)            =3D -1 ENOENT (No such file or=20
directory)
open("/dev/raw1394", O_RDWR)            =3D -1 ENOENT (No such file or=20
directory)
epoll_create(16)                        =3D 3
pipe([4, 5])                            =3D 0
inotify_init()                          =3D 6
inotify_add_watch(6, "/dev", IN_CREATE) =3D 1
epoll_ctl(3, EPOLL_CTL_ADD, 4, {EPOLLIN, {u32=3D165008212, u64=3D165008212}=
}) =3D=20
0
epoll_ctl(3, EPOLL_CTL_ADD, 6, {EPOLLIN, {u32=3D165008216, u64=3D165008216}=
}) =3D=20
0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY|O_CLOEXEC) =3D 7
fcntl64(7, F_GETFD)                     =3D 0x1 (flags FD_CLOEXEC)
getdents(7, /* 217 entries */, 32768)   =3D 4112
open("/dev/fw1", O_RDWR)                =3D 8
ioctl(8, FW_CDEV_IOC_GET_INFO, 0xbf9a691c) =3D 0
close(8)                                =3D 0
open("/dev/fw0", O_RDWR)                =3D -1 EACCES (Permission denied)
getdents(7, /* 0 entries */, 32768)     =3D 0
close(7)                                =3D 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY|O_CLOEXEC) =3D 7
getdents(7, /* 217 entries */, 32768)   =3D 4112
open("/dev/fw1", O_RDWR)                =3D 8
ioctl(8, FW_CDEV_IOC_GET_INFO, 0xbf9a691c) =3D 0
epoll_ctl(3, EPOLL_CTL_ADD, 8, {EPOLLIN, {u32=3D165008220, u64=3D165008220}=
}) =3D=20
0
open("/dev/fw0", O_RDWR)                =3D -1 EACCES (Permission denied)
getdents(7, /* 0 entries */, 32768)     =3D 0
close(7)                                =3D 0
ioctl(8, FW_CDEV_IOC_SEND_BROADCAST_REQUEST, 0x9d5dcbc) =3D -1 EINVAL=20
(Invalid argument)
close(6)                                =3D 0
close(4)                                =3D 0
close(5)                                =3D 0
close(8)                                =3D 0
close(3)                                =3D 0
mmap2(NULL, 5246976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb72d2000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb71d1000
mmap2(NULL, 266240, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0)=
=20
=3D 0xb7190000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 3
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb708f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 4
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6f8e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 5
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6e8d000
brk(0x9d9f000)                          =3D 0x9d9f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 6
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6d8c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 7
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6c8b000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 8
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6b8a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 9
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6a89000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 10
brk(0x9dc1000)                          =3D 0x9dc1000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6988000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 11
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6887000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 12
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6786000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 13
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6685000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 14
brk(0x9de3000)                          =3D 0x9de3000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6584000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 15
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6483000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 16
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6382000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 17
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6281000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 18
brk(0x9e05000)                          =3D 0x9e05000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb6180000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 19
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb607f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 20
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5f7e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 21
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5e7d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 22
brk(0x9e26000)                          =3D 0x9e26000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5d7c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 23
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5c7b000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 24
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5b7a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 25
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5a79000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 26
brk(0x9e48000)                          =3D 0x9e48000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5978000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 27
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5877000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 28
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5776000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 29
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5675000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 30
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5574000
brk(0x9e69000)                          =3D 0x9e69000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 31
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5473000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 32
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5372000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 33
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5271000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 34
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb5170000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 35
brk(0x9e8b000)                          =3D 0x9e8b000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb506f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 36
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4f6e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 37
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4e6d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 38
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4d6c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 39
brk(0x9ead000)                          =3D 0x9ead000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4c6b000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 40
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4b6a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 41
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4a69000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 42
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4968000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 43
brk(0x9ece000)                          =3D 0x9ece000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4867000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 44
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4766000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 45
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4665000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 46
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4564000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 47
brk(0x9ef0000)                          =3D 0x9ef0000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4463000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 48
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4362000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 49
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4261000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 50
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb4160000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 51
brk(0x9f12000)                          =3D 0x9f12000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb405f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 52
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3f5e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 53
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3e5d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 54
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3d5c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 55
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3c5b000
brk(0x9f33000)                          =3D 0x9f33000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 56
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3b5a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 57
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3a59000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 58
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3958000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 59
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3857000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 60
brk(0x9f55000)                          =3D 0x9f55000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3756000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 61
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3655000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 62
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3554000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 63
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3453000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 64
brk(0x9f77000)                          =3D 0x9f77000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3352000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 65
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3251000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 66
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb3150000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 67
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb304f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 68
brk(0x9f98000)                          =3D 0x9f98000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2f4e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 69
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2e4d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 70
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2d4c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 71
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2c4b000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 72
brk(0x9fba000)                          =3D 0x9fba000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2b4a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 73
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2a49000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 74
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2948000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 75
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2847000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 76
brk(0x9fdc000)                          =3D 0x9fdc000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2746000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 77
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2645000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 78
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2544000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 79
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2443000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 80
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2342000
brk(0x9ffd000)                          =3D 0x9ffd000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 81
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2241000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 82
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb2140000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 83
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb203f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 84
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1f3e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 85
brk(0xa01f000)                          =3D 0xa01f000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1e3d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 86
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1d3c000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 87
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1c3b000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 88
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1b3a000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 89
brk(0xa041000)                          =3D 0xa041000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1a39000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 90
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1938000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 91
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1837000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 92
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1736000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 93
brk(0xa062000)                          =3D 0xa062000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1635000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 94
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1534000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 95
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1433000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 96
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1332000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 97
brk(0xa084000)                          =3D 0xa084000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1231000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 98
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb1130000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 99
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb102f000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 100
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb0f2e000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 101
brk(0xa0a6000)                          =3D 0xa0a6000
mmap2(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1,=20
0) =3D 0xb0e2d000
open("/dev/null", O_WRONLY|O_CREAT|O_TRUNC|O_LARGEFILE, 0666) =3D 102
mmap2(NULL, 8392704, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) =3D 0xb062c000
mprotect(0xb062c000, 4096, PROT_NONE)   =3D 0
clone(child_stack=3D0xb0e2c484,=20
flags=3DCLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSV=
SEM
|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID,=20
parent_tidptr=3D0xb0e2cbd8, {entry_number:6, base_addr:0xb0e2cb70,=20
limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1,=
=20
seg_not_present:0, useable:1}, child_tidptr=3D0xb0e2cbd8) =3D 7383
open("/dev/raw1394", O_RDWR)            =3D -1 ENOENT (No such file or=20
directory)
open("/dev/raw1394", O_RDWR)            =3D -1 ENOENT (No such file or=20
directory)
epoll_create(16)                        =3D 103
pipe([104, 105])                        =3D 0
inotify_init()                          =3D 106
inotify_add_watch(106, "/dev", IN_CREATE) =3D 1
epoll_ctl(103, EPOLL_CTL_ADD, 104, {EPOLLIN, {u32=3D168353796,=20
u64=3D168353796}}) =3D 0
epoll_ctl(103, EPOLL_CTL_ADD, 106, {EPOLLIN, {u32=3D168353800,=20
u64=3D168353800}}) =3D 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY|O_CLOEXEC) =3D 107
getdents(107, /* 217 entries */, 32768) =3D 4112
open("/dev/fw1", O_RDWR)                =3D 108
ioctl(108, FW_CDEV_IOC_GET_INFO, 0xbf9a68dc) =3D 0
close(108)                              =3D 0
open("/dev/fw0", O_RDWR)                =3D -1 EACCES (Permission denied)
getdents(107, /* 0 entries */, 32768)   =3D 0
close(107)                              =3D 0
open("/dev", O_RDONLY|O_NONBLOCK|O_LARGEFILE|O_DIRECTORY|O_CLOEXEC) =3D 107
getdents(107, /* 217 entries */, 32768) =3D 4112
open("/dev/fw1", O_RDWR)                =3D 108
ioctl(108, FW_CDEV_IOC_GET_INFO, 0xbf9a68dc) =3D 0
epoll_ctl(103, EPOLL_CTL_ADD, 108, {EPOLLIN, {u32=3D168353804,=20
u64=3D168353804}}) =3D 0
open("/dev/fw0", O_RDWR)                =3D -1 EACCES (Permission denied)
getdents(107, /* 0 entries */, 32768)   =3D 0
close(107)                              =3D 0
mmap2(NULL, 147456, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0)=
=20
=3D 0xb0608000
open("/dev/fw1", O_RDWR)                =3D 107
epoll_ctl(103, EPOLL_CTL_ADD, 107, {EPOLLIN, {u32=3D168356116,=20
u64=3D168356116}}) =3D 0
ioctl(107, FW_CDEV_IOC_CREATE_ISO_CONTEXT, 0xbf9a68b8) =3D 0
mmap2(NULL, 512000, PROT_READ, MAP_SHARED, 107, 0) =3D 0xb058b000
ioctl(107, FW_CDEV_IOC_QUEUE_ISO, 0xbf9a6888) =3D 250
ioctl(107, FW_CDEV_IOC_QUEUE_ISO, 0xbf9a6888) =3D 250
ioctl(107, FW_CDEV_IOC_QUEUE_ISO, 0xbf9a6888) =3D 250
ioctl(107, FW_CDEV_IOC_QUEUE_ISO, 0xbf9a6888) =3D 250
ioctl(107, FW_CDEV_IOC_START_ISO, 0xbf9a68f0) =3D 0
mmap2(NULL, 8392704, PROT_READ|PROT_WRITE,=20
MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) =3D 0xafd8a000
mprotect(0xafd8a000, 4096, PROT_NONE)   =3D 0
clone(child_stack=3D0xb058a484,=20
flags=3DCLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSV=
SEM
|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID,=20
parent_tidptr=3D0xb058abd8, {entry_number:6, base_addr:0xb058ab70,=20
limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1,=
=20
seg_not_present:0, useable:1}, child_tidptr=3D0xb058abd8) =3D 7384
futex(0xb72d2070, FUTEX_WAKE_PRIVATE, 1) =3D 1
rt_sigaction(SIGINT, {0x806d6b0, [INT], SA_RESTART}, {SIG_DFL, [], 0}, 8) =
=3D=20
0
rt_sigaction(SIGTERM, {0x806d6b0, [TERM], SA_RESTART}, {SIG_DFL, [], 0}, 8)=
=20
=3D 0
rt_sigaction(SIGHUP, {0x806d6b0, [HUP], SA_RESTART}, {SIG_DFL, [], 0}, 8) =
=3D=20
0
rt_sigaction(SIGPIPE, {0x806d6b0, [PIPE], SA_RESTART}, {SIG_DFL, [], 0}, 8)=
=20
=3D 0
sched_get_priority_max(SCHED_RR)        =3D 99
sched_setscheduler(0, SCHED_RR, { 98 }) =3D -1 EPERM (Operation not permitt=
ed)
setpriority(PRIO_PROCESS, 0, -20)       =3D -1 EACCES (Permission denied)
mlockall(MCL_CURRENT|MCL_FUTURE)        =3D -1 ENOMEM (Cannot allocate memo=
ry)
write(2, "Waiting for DV...\n", 18Waiting for DV...
)     =3D 18
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000}, NULL)          =3D 0
nanosleep({0, 25000000},  <unfinished ...>
+++ killed by SIGSEGV +++=20

Thanks=20

Thomas S=20

> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D-=3D
> http://arcgraph.de/sr/
=20


Venlig hilsen
Thomas Seilund
L=C3=B8kketoften 46
2625 Vallensb=C3=A6k



