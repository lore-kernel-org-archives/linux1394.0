Message-ID: <3E1DB4F3.80500@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: multiget/satget not working with latest revs?
References: <3E1C9CC8.1030401@keyww.com> <3E1CAB25.20806@maasdigital.com>
Content-Type: multipart/mixed;
 boundary="------------020003060408070400010600"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 09:45:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------020003060408070400010600
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Maas wrote:
>  > I satget/multiget don't seem to be working with the latest revs (ieee
>  > 740, libraw 100). I built with the latest multi-enable patch you had
>  > given. Both satsend/multisend seem to work ok, but multiget/satget just
>  > sit there. Just blocks on loop_iterate(). I'm doing the two cards
>  > loopback thing.
> 
> I just re-downloaded the SVN code, applied multi-enable2.patch -
> everything works fine for me. (did you forget to tell one of the
> programs to use card #1 and the other to use card #0?)
> 
>  > Also, satsend readily hangs when the packets get large. Using speed 4000
>  > and packet size 2000 and channels 1 will tie it up pretty quickly (often
>  > seems to get through 100+MB though, so I don't think its a single
>  > buf_packets being exhausted). Again, seems to block indefinitely at the
>  > loop_iterate() call. With more channels, it still seems to start
>  > happening when the aggregate packet size is ~2000. Do you see the same
>  > thing? I'm running an 800 Duron.
> 
> The only hangs I've been seeing are the "OHCI card bandwidth exceeded"
> ones (which is really a limitation of the OHCI hardware, although I
> should definitely add code to ohci1394 that detects this condition and
> returns an error rather than hanging the card!)...
> 
> Try running 'top' to see if you are maxing out your CPU...
> 
> Also, it would be helpful if you could send me an strace of one of these
> hangs, so I could see exactly what system call is hanging.

OK, I've got three straces for you. Two on the reading progs. One on the 
write lock up.

satfail is the result of running satsend with 2 channels at 1100. At 
1000 per, I get dropped packets occasionally, but seems to charge on.

getfail, I used one terminal to start multisend with defaults, and 
strace -o getfail multiget --card 1.

getfail2 is similiar, but with the sat progs, though just on one channel 
and with packet size of 50. Ironically, as I went back to double check 
that I had run satsend the way I was writing I was, I noted that it had 
stalled, which hasn't usually happened.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane

--------------020003060408070400010600
Content-Type: text/plain;
 name="satfail"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satfail"

execve("./satsend", ["satsend", "--channels", "2", "--speed", "400", "--packet", "1100"], [/* 27 vars */]) = 0
uname({sys="Linux", node="Emperor", ...}) = 0
brk(0)                                  = 0x804a590
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40013000
open("/etc/ld.so.preload", O_RDONLY)    = -1 ENOENT (No such file or directory)
open("/etc/ld.so.cache", O_RDONLY)      = 3
fstat64(3, {st_mode=S_IFREG|0644, st_size=38328, ...}) = 0
old_mmap(NULL, 38328, PROT_READ, MAP_PRIVATE, 3, 0) = 0x40014000
close(3)                                = 0
open("/usr/lib/libraw1394.so.5", O_RDONLY) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0P\25\0\000"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=77700, ...}) = 0
old_mmap(NULL, 19280, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4001e000
mprotect(0x40022000, 2896, PROT_NONE)   = 0
old_mmap(0x40022000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x3000) = 0x40022000
close(3)                                = 0
open("/lib/libc.so.6", O_RDONLY)        = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\204\221"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=1145456, ...}) = 0
old_mmap(NULL, 1157888, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x40023000
mprotect(0x40134000, 39680, PROT_NONE)  = 0
old_mmap(0x40134000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x111000) = 0x40134000
old_mmap(0x4013a000, 15104, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x4013a000
close(3)                                = 0
open("/lib/libgcc_s.so.1", O_RDONLY)    = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0004\23\0"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0644, st_size=29664, ...}) = 0
old_mmap(NULL, 32648, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4013e000
mprotect(0x40145000, 3976, PROT_NONE)   = 0
old_mmap(0x40145000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x6000) = 0x40145000
close(3)                                = 0
munmap(0x40014000, 38328)               = 0
fstat64(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 0), ...}) = 0
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40014000
write(1, "satsend: card 0 channels 2 packe"..., 53) = 53
brk(0)                                  = 0x804a590
brk(0x804c740)                          = 0x804c740
brk(0x804d000)                          = 0x804d000
open("/dev/raw1394", O_RDWR)            = 3
write(3, "\1\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\1\0\0\0\0\0\0\0\4\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\2\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0 \0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\2\0\0\0\0\0\0\0\2\0\0\0\2\0\0\0H\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\3\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\3\0\0\0\0\0\0\0\2\1\301\377\2\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, FIBMAP, 0x804a6d4)             = 0
old_mmap(NULL, 16580608, PROT_READ|PROT_WRITE, MAP_SHARED, 3, 0) = 0x40146000
brk(0x8050000)                          = 0x8050000
open("/dev/raw1394", O_RDWR)            = 4
write(4, "\1\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(4, "\1\0\0\0\0\0\0\0\4\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(4, "\2\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0 \0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(4, "\2\0\0\0\0\0\0\0\2\0\0\0\2\0\0\0H\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(4, "\3\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(4, "\3\0\0\0\0\0\0\0\2\1\301\377\2\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, FIBMAP, 0x804c874)             = 0
old_mmap(NULL, 16580608, PROT_READ|PROT_WRITE, MAP_SHARED, 4, 0) = 0x41116000
ioctl(3, 0x8, 0xbffff748)               = 0
ioctl(4, 0x8, 0xbffff748)               = 0
gettimeofday({1042068971, 925185}, NULL) = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 2
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
brk(0x8068000)                          = 0x8068000
gettimeofday({1042068971, 931281}, NULL) = 0
write(1, "820.308399 MB/sec xmit\n", 23) = 23
gettimeofday({1042068971, 955123}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068972, 353759}, NULL) = 0
write(1, "12.544276 MB/sec xmit\n", 22) = 22
gettimeofday({1042068972, 369987}, NULL) = 0
gettimeofday({1042068972, 389400}, NULL) = 0
write(1, "257.590275 MB/sec xmit\n", 23) = 23
gettimeofday({1042068972, 405457}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 2
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068972, 787348}, NULL) = 0
write(1, "13.094312 MB/sec xmit\n", 22) = 22
gettimeofday({1042068972, 803577}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068973, 238255}, NULL) = 0
write(1, "11.504148 MB/sec xmit\n", 22) = 22
gettimeofday({1042068973, 238472}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068973, 338397}, NULL) = 0
write(1, "50.043533 MB/sec xmit\n", 22) = 22
gettimeofday({1042068973, 352775}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068973, 744907}, NULL) = 0
write(1, "12.752338 MB/sec xmit\n", 22) = 22
gettimeofday({1042068973, 759541}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068974, 110398}, NULL) = 0
write(1, "14.252530 MB/sec xmit\n", 22) = 22
gettimeofday({1042068974, 125058}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068974, 395558}, NULL) = 0
write(1, "18.486506 MB/sec xmit\n", 22) = 22
gettimeofday({1042068974, 410157}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068974, 757265}, NULL) = 0
write(1, "14.406467 MB/sec xmit\n", 22) = 22
gettimeofday({1042068974, 771931}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068975, 36072}, NULL) = 0
write(1, "18.931555 MB/sec xmit\n", 22) = 22
gettimeofday({1042068975, 51961}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068975, 262041}, NULL) = 0
write(1, "23.803313 MB/sec xmit\n", 22) = 22
gettimeofday({1042068975, 276689}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068975, 406449}, NULL) = 0
write(1, "38.537300 MB/sec xmit\n", 22) = 22
gettimeofday({1042068975, 421009}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068975, 771500}, NULL) = 0
write(1, "14.267413 MB/sec xmit\n", 22) = 22
gettimeofday({1042068975, 786168}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068976, 47866}, NULL) = 0
write(1, "19.108285 MB/sec xmit\n", 22) = 22
gettimeofday({1042068976, 63508}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068976, 274866}, NULL) = 0
write(1, "23.659384 MB/sec xmit\n", 22) = 22
gettimeofday({1042068976, 289423}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN, revents=POLLIN}], 2, -1) = 1
read(4, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(4, 0x5, 0x804c874)                = 0
gettimeofday({1042068976, 780414}, NULL) = 0
write(1, "10.184708 MB/sec xmit\n", 22) = 22
gettimeofday({1042068976, 794950}, NULL) = 0
ioctl(4, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN, revents=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = 1
read(3, "\24\'\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, 0x5, 0x804a6d4)                = 0
gettimeofday({1042068977, 43757}, NULL) = 0
write(1, "20.098309 MB/sec xmit\n", 22) = 22
gettimeofday({1042068977, 58582}, NULL) = 0
ioctl(3, 0xf, 0xbffff710)               = 0
poll([{fd=3, events=POLLIN}, {fd=4, events=POLLIN}], 2, -1) = -1 EINTR (Interrupted system call)
--- SIGINT (Interrupt) ---
+++ killed by SIGINT +++

--------------020003060408070400010600
Content-Type: text/plain;
 name="getfail"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="getfail"

execve("./multiget", ["multiget", "--card", "1"], [/* 27 vars */]) = 0
uname({sys="Linux", node="Emperor", ...}) = 0
brk(0)                                  = 0x8049fe4
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40013000
open("/etc/ld.so.preload", O_RDONLY)    = -1 ENOENT (No such file or directory)
open("/etc/ld.so.cache", O_RDONLY)      = 3
fstat64(3, {st_mode=S_IFREG|0644, st_size=38328, ...}) = 0
old_mmap(NULL, 38328, PROT_READ, MAP_PRIVATE, 3, 0) = 0x40014000
close(3)                                = 0
open("/usr/lib/libraw1394.so.5", O_RDONLY) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0P\25\0\000"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=77700, ...}) = 0
old_mmap(NULL, 19280, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4001e000
mprotect(0x40022000, 2896, PROT_NONE)   = 0
old_mmap(0x40022000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x3000) = 0x40022000
close(3)                                = 0
open("/lib/libc.so.6", O_RDONLY)        = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\204\221"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=1145456, ...}) = 0
old_mmap(NULL, 1157888, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x40023000
mprotect(0x40134000, 39680, PROT_NONE)  = 0
old_mmap(0x40134000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x111000) = 0x40134000
old_mmap(0x4013a000, 15104, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x4013a000
close(3)                                = 0
open("/lib/libgcc_s.so.1", O_RDONLY)    = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0004\23\0"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0644, st_size=29664, ...}) = 0
old_mmap(NULL, 32648, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4013e000
mprotect(0x40145000, 3976, PROT_NONE)   = 0
old_mmap(0x40145000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x6000) = 0x40145000
close(3)                                = 0
munmap(0x40014000, 38328)               = 0
fstat64(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 0), ...}) = 0
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40014000
write(1, "multiget: card 1 packetsize 50 b"..., 48) = 48
brk(0)                                  = 0x8049fe4
brk(0x804c194)                          = 0x804c194
brk(0x804d000)                          = 0x804d000
open("/dev/raw1394", O_RDWR)            = 3
write(3, "\1\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\1\0\0\0\0\0\0\0\4\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\2\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0 \0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\2\0\0\0\0\0\0\0\2\0\0\0\2\0\0\0H\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\3\0\0\0\0\0\0\0\1\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\3\0\0\0\0\0\0\0\2\1\300\377\1\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, FIGETBSZ, 0x804a12c)           = 0
old_mmap(NULL, 323584, PROT_READ|PROT_WRITE, MAP_SHARED, 3, 0) = 0x40146000
ioctl(3, 0xc, 0xbffff988)               = 0
ioctl(3, 0x3, 0xffffffff)               = 0
read(3, 0x804a158, 52)                  = ? ERESTARTSYS (To be restarted)
--- SIGINT (Interrupt) ---
+++ killed by SIGINT +++

--------------020003060408070400010600
Content-Type: text/plain;
 name="getfail2"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="getfail2"

execve("./satget", ["satget", "--card", "1", "--channel", "1"], [/* 27 vars */]) = 0
uname({sys="Linux", node="Emperor", ...}) = 0
brk(0)                                  = 0x8049208
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40013000
open("/etc/ld.so.preload", O_RDONLY)    = -1 ENOENT (No such file or directory)
open("/etc/ld.so.cache", O_RDONLY)      = 3
fstat64(3, {st_mode=S_IFREG|0644, st_size=38328, ...}) = 0
old_mmap(NULL, 38328, PROT_READ, MAP_PRIVATE, 3, 0) = 0x40014000
close(3)                                = 0
open("/usr/lib/libraw1394.so.5", O_RDONLY) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0P\25\0\000"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=77700, ...}) = 0
old_mmap(NULL, 19280, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4001e000
mprotect(0x40022000, 2896, PROT_NONE)   = 0
old_mmap(0x40022000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x3000) = 0x40022000
close(3)                                = 0
open("/lib/libc.so.6", O_RDONLY)        = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\204\221"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0755, st_size=1145456, ...}) = 0
old_mmap(NULL, 1157888, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x40023000
mprotect(0x40134000, 39680, PROT_NONE)  = 0
old_mmap(0x40134000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x111000) = 0x40134000
old_mmap(0x4013a000, 15104, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x4013a000
close(3)                                = 0
open("/lib/libgcc_s.so.1", O_RDONLY)    = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0004\23\0"..., 1024) = 1024
fstat64(3, {st_mode=S_IFREG|0644, st_size=29664, ...}) = 0
old_mmap(NULL, 32648, PROT_READ|PROT_EXEC, MAP_PRIVATE, 3, 0) = 0x4013e000
mprotect(0x40145000, 3976, PROT_NONE)   = 0
old_mmap(0x40145000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED, 3, 0x6000) = 0x40145000
close(3)                                = 0
munmap(0x40014000, 38328)               = 0
fstat64(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 0), ...}) = 0
old_mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x40014000
write(1, "satget: card 1 channels 1 packet"..., 40) = 40
brk(0)                                  = 0x8049208
brk(0x804b3b8)                          = 0x804b3b8
brk(0x804c000)                          = 0x804c000
open("/dev/raw1394", O_RDWR)            = 3
write(3, "\1\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\1\0\0\0\0\0\0\0\4\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\2\0\0\0\0\0\0\0\0\0\0\0\2\0\0\0\0 \0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\2\0\0\0\0\0\0\0\2\0\0\0\2\0\0\0H\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
write(3, "\3\0\0\0\0\0\0\0\1\0\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
read(3, "\3\0\0\0\0\0\0\0\2\1\300\377\1\0\0\0\0\0\0\0\0\0\0\0\0"..., 52) = 52
ioctl(3, FIGETBSZ, 0x804934c)           = 0
old_mmap(NULL, 16384, PROT_READ|PROT_WRITE, MAP_SHARED, 3, 0) = 0x40015000
ioctl(3, 0xc, 0xbffff978)               = 0
ioctl(3, 0x3, 0xffffffff)               = 0
gettimeofday({1042133894, 280186}, NULL) = 0
read(3, 0x8049378, 52)                  = ? ERESTARTSYS (To be restarted)
--- SIGINT (Interrupt) ---
+++ killed by SIGINT +++

--------------020003060408070400010600--




