From: Dan Dennedy <dan@dennedy.org>
Subject: My initial juJu testing results
Date: Tue, 12 Jun 2007 22:33:40 -0700
MIME-Version: 1.0
Message-Id: <200706122233.40989.dan@dennedy.org>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi all,
I just got juju running on my system. I am using the juju branch of the 
linux1394-2.6 git repo (2.6.21-rc3) with the juju branch of the libraw1394 
git repo. First off, sbp2 worked straight off, but when I plugged in a AV/C 
camera, it failed to recover and scsi put the device offline--nothing really 
new there. But the emphasis of my testing is more around libraw1394 and the 
stuff atop it, so I turn off the HDD now.

libraw1394/testlibraw:
> 1 card(s) found
>   nodes on bus:  3, card name: /dev/fw0
> using first card found: 3 nodes on bus, local ID is 2, IRM is 2
>
> doing transactions with custom tag handler
> trying to send read request to node 0... failed: Resource temporarily
> unavailable

I have a hub that is rather dumb with minimal rom and does not respond to 
reads. it might be this one. It shows up as a node in ieee1394.

> trying to send read request to node 1... failed: Resource temporarily
> unavailable

0 or 1 is my camera and should not be responding
[...]
> topology map: 3 nodes, 4 self ids, generation 30
>   0x80478495
>   0x80815000
>   0x81470880
>   0x82478cf6

anything interesting there?

/sys/bus/firewire/devices and /dev shows only one device: fw0

I built libavc1394/librom1394 against libraw1394 and try to use it:

> [ddennedy@kino test]$ ./dvcont verbose status
> rom1394_0 warning: read failed: 0x0000fffff0000414
> error reading config rom directory for node 0
> rom1394_1 warning: read failed: 0x0000fffff0000414
> error reading config rom directory for node 1
> node 2 type = 0
> Could not find any AV/C devices on the 1394 bus.

but there is physically

> [ddennedy@kino test]$ ./romtest
> Librom1394 Test Report
> =================================================
>
> Node 0:
> -------------------------------------------------
> rom1394_0 warning: read failed: 0x0000fffff0000400
> rom1394_0 warning: wrong bus info block length: 0x0000fffff0000400
> bus info block length = 176
> rom1394_0 warning: read failed: 0x0000fffff0000404
> rom1394_0 warning: invalid bus id: 0x0000fffff0000404
> bus id = 0xb0c0ecb7

is that correct?

> rom1394_0 warning: read failed: 0x0000fffff0000408
> bus options:
>     isochronous resource manager capable: 1
>     cycle master capable                : 0
>     isochronous capable                 : 1
>     bus manager capable                 : 1
>     cycle master clock accuracy         : 192 ppm
>     maximum asynchronous record size    : 32768 bytes
> rom1394_0 warning: read failed: 0x0000fffff000040c
> rom1394_0 warning: read failed: 0x0000fffff0000410
> GUID: 0xb0c0ecb7b7ecc0b0
> rom1394_0 warning: read failed: 0x0000fffff0000414
> directory:
>     node capabilities    : 0x00000000
>     vendor id            : 0x00000000
>     unit spec id         : 0x00000000
>     unit software version: 0x00000000
>     model id             : 0x00000000
>     textual leaves       : (null)
>
> Node 1:
> -------------------------------------------------
> rom1394_1 warning: read failed: 0x0000fffff0000400
> rom1394_1 warning: wrong bus info block length: 0x0000fffff0000400
> bus info block length = 49
> rom1394_1 warning: read failed: 0x0000fffff0000404
> rom1394_1 warning: invalid bus id: 0x0000fffff0000404
> bus id = 0x9e8b0408

is this one?

> rom1394_1 warning: read failed: 0x0000fffff0000408
> bus options:
>     isochronous resource manager capable: 1
>     cycle master capable                : 0
>     isochronous capable                 : 1
>     bus manager capable                 : 1
>     cycle master clock accuracy         : 139 ppm
>     maximum asynchronous record size    : 2 bytes
> rom1394_1 warning: read failed: 0x0000fffff000040c
> rom1394_1 warning: read failed: 0x0000fffff0000410
> GUID: 0x548d040808048d54
> rom1394_1 warning: read failed: 0x0000fffff0000414
> directory:
>     node capabilities    : 0x00000000
>     vendor id            : 0x00000000
>     unit spec id         : 0x00000000
>     unit software version: 0x00000000
>     model id             : 0x00000000
>     textual leaves       : (null)
>
> Node 2:
> -------------------------------------------------
> bus info block length = 4
> bus id = 0x31333934

looks good

> bus options:
>     isochronous resource manager capable: 1
>     cycle master capable                : 1
>     isochronous capable                 : 1
>     bus manager capable                 : 1
>     cycle master clock accuracy         : 0 ppm
>     maximum asynchronous record size    : 2048 bytes
> GUID: 0x00000000000156c9
> directory:
>     node capabilities    : 0x000083c0
>     vendor id            : 0x00d00d1e
>     unit spec id         : 0x00000000
>     unit software version: 0x00000000
>     model id             : 0x00000001
>     textual leaves       : Linux Firewire Juju

Linux looks great :-)

Now, I can connect a Motorola Cable settop box. It shows up perfectly fine 
in /sys, /dev, romtest, and I can control it with panelctl.

Onto libiec61883 to see if I can capture mpeg2ts from the moto box. plugreport 
and plugctl utilities do work to let me tell the box to start sending iso 
data:

> [ddennedy@kino examples]$ ./test-mpeg2
> Segmentation fault
> [ddennedy@kino examples]$ gdb .libs/test-mpeg2
> GNU gdb 6.5
> Copyright (C) 2006 Free Software Foundation, Inc.
> GDB is free software, covered by the GNU General Public License, and you
> are welcome to change it and/or distribute copies of it under certain
> conditions. Type "show copying" to see the conditions.
> There is absolutely no warranty for GDB.  Type "show warranty" for details.
> This GDB was configured as "i686-pc-linux-gnu"...Using host libthread_db
> library "/lib/libthread_db.so.1".
>
> (gdb) run
> Starting program:
> /home/ddennedy/Projects/libiec61883/examples/.libs/test-mpeg2
>
> Program terminated with signal SIGSEGV, Segmentation fault.
> The program no longer exists.

youch! not even a backtrace

> (gdb) quit
> [ddennedy@kino examples]$ ldd .libs/test-mpeg2
>         linux-gate.so.1 =>  (0xffffe000)
>         libiec61883.so.0 => /home/ddennedy/juju/lib/libiec61883.so.0
> (0xb7f29000) libraw1394.so.8 => /home/ddennedy/juju/lib/libraw1394.so.8
> (0xb7f23000) libc.so.6 => /lib/libc.so.6 (0xb7dd3000)
>         /lib/ld-linux.so.2 (0xb7f37000)

doing an strace on test-mpeg2:
[...]
> open("/dev/fw1", O_RDWR)                = 8
> ioctl(8, 0xc0242300, 0xbf9bfc7c)        = 0
> epoll_ctl(3, EPOLL_CTL_ADD, 8, {EPOLLIN, {u32=134525712,
> u64=577780200751018768}}) = 0 open("/dev/fw0", O_RDWR)                = 9
> ioctl(9, 0xc0242300, 0xbf9bfc7c)        = 0
> epoll_ctl(3, EPOLL_CTL_ADD, 9, {EPOLLIN, {u32=134525744,
> u64=577780200751018800}}) = 0 getdents64(7, /* 21 entries */, 4096)   = 608
> getdents64(7, /* 0 entries */, 4096)    = 0
> open("/dev/fw0", O_RDWR)                = 10
> epoll_ctl(3, EPOLL_CTL_ADD, 10, {EPOLLIN, {u32=134528036,
> u64=577881974296067108}}) = 0 ioctl(10, 0xc01c2308, 0xbf9bfbc4)       = -1
> EINVAL (Invalid argument) close(10 <unfinished ...>
> +++ killed by SIGSEGV +++





