Message-ID: <3E2584E3.1A99AC1E@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: SH4 and IEEE1394
References: <3E256733.44FB673B@emt.iis.fhg.de> <20030115151214.GN20933@hopper.phunnypharm.org> <3E257CB5.1B5B4100@emt.iis.fhg.de> <20030115152933.GP20933@hopper.phunnypharm.org>
Content-Type: multipart/mixed;
 boundary="------------D93C3F467B2958765B8A7E56"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 08:44:26 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------D93C3F467B2958765B8A7E56
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Ben Collins wrote:
> 
> On Wed, Jan 15, 2003 at 04:22:29PM +0100, Joachim Deguara wrote:
> > Ben Collins wrote:
> > >
> > > On Wed, Jan 15, 2003 at 02:50:43PM +0100, Joachim Deguara wrote:
> > > > Hello everyone,
> > > >
> > > >       I was just wondering if anyone out ther has had any experience and
> > > > especially any success with using ieee1394 with the Hitachi SH4
> > > > platform.   I am no kernel hacker but it seams like one needs to be
> > > > quite knowledgeable to get it all working.  I would be interested to
> > > > here how bad it was for others...
> > >
> > > What ieee1394 chipset is the SH4 using? If it's OHCI, and it is
> > > accessible via a PCI bus, then I suspect it may just work out of the
> > > box.
> >
> > That the beauty of the SH4 processor, it has a built in PCI bus so one
> > can use it with any pci firewire card (and when you have the choice it
> > seams the only logic decision is OHCI!).  Now the catch part of all of
> > this is that the kernel, not exactly the module (well both), is somewhat
> > specific for the SH4 processor.  What happened with me and where I am
> > stuck is that when I compiled the ieee1394 modules and tried to insmod
> > them it came back with
> >
> > insmod: unresolved symbol __down_trylock
> >
> > That symbol is something that, when compiled, ieee1394.o looks for, but
> > the kernel does not have.  Well that is how I understand, of course
> > there a chance that I am 100% wrong as I am no kernel hacker.
> 
> Were there any warnings during compilation? That is generally something
> defined in the asm headers as a static inline.
> 
> What kernel version? Are you using latest linux1394 source?
> 
In reverse order

First kernel version is 2.4.13 and I use the stock drivers from 2.4.13
(I figure thats probably scary) because the trunk kernels will not
compile for me (see attached compiler output).

Second, yes this __down_trylock is located is defined in
include/asm-sh/semaphore.h and is located in arch/sh/kernel/semaphore.c
that get compiled to semaphore.o that gets linked into kernel.o but then
that does not going into the sh/boot/compressed/bzImage !  All in truth
I am quite new to this level of kernel fiddling, but it sure is fun and
interesting.  See the two abreviated compiler warnings attached for both
stock 2.4.13 driver and latest svn trunk driver.

-joachim
p.s. the same thing happens for compiling ohci1394.o but it is an
unresolved __flush_purge_region which stems from the arch/sh/mm branch
... ???


> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/669-4022 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/669-4024
--------------D93C3F467B2958765B8A7E56
Content-Type: text/plain; charset=us-ascii;
 name="trunk_warnings"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="trunk_warnings"

ieee1394_core.c: In function `hpsb_set_packet_complete_task':
ieee1394_core.c:103: warning: implicit declaration of function `BUG_ON'
ieee1394_transactions.c: In function `hpsb_get_tlabel':
ieee1394_transactions.c:129: warning: implicit declaration of function `BUG_ON'
In file included from ieee1394_types.h:11,
                 from csr.c:23:
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:25: parse error before "wait_queue_head_t"
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:25: warning: no semicolon at end of struct or union
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h: In function `sema_init':
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:59: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:60: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:61: warning: implicit declaration of
function `init_waitqueue_head'
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:61: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h: In function `down':
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:97: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h: In function `down_interruptible':
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:108: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h: In function `down_trylock':
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:120: dereferencing pointer to incomplete type
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h: In function `up':
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:134: dereferencing pointer to incomplete type
In file included from csr.c:23:
ieee1394_types.h: At top level:
ieee1394_types.h:79: field `count' has incomplete type
In file included from hosts.h:4,
                 from csr.c:24:
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/linux/wait.h:156: warning: `init_waitqueue_head' was
declared implicitly `extern' and later `static'
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:61: warning: previous declaration of
`init_waitqueue_head'
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/linux/wait.h:156: warning: type mismatch with previous implicit declaration
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/semaphore.h:61: warning: previous implicit declaration of `init_waitqueue_head'
/root/DIRTY_SE_KERNEL_trunk/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/linux/wait.h:156: warning: `init_waitqueue_head' was
previously implicitly declared to return `int'
make[2]: *** [csr.o] Error 1
make[1]: *** [_modsubdir_ieee1394] Error 2
make: *** [_mod_drivers] Error 2

--------------D93C3F467B2958765B8A7E56
Content-Type: text/plain; charset=us-ascii;
 name="stock_2.4.13_warnings"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="stock_2.4.13_warnings"

ieee1394_core.c: In function `hpsb_bus_reset':
ieee1394_core.c:154: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ieee1394_transactions.c: In function `hpsb_packet_success':
ieee1394_transactions.c:249: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ieee1394_transactions.c:293: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
highlevel.c: In function `hpsb_register_addrspace':
highlevel.c:90: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
highlevel.c: In function `hpsb_listen_channel':
highlevel.c:134: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
highlevel.c: In function `hpsb_unlisten_channel':
highlevel.c:147: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
make[2]: Circular /root/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/asm/pci.h <- /root/DIRTY_SE_KERNEL/solution_engine/sh4/sw/lib/kernel/include/linux/pci.h dependency dropped.
ohci1394.c: In function `insert_packet':
ohci1394.c:745: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ohci1394.c: In function `ohci_devctl':
ohci1394.c:992: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ohci1394.c:1003: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ohci1394.c:1028: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
ohci1394.c:1039: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
video1394.c: In function `video1394_ioctl':
video1394.c:864: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
video1394.c: In function `video1394_mmap':
video1394.c:1341: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
video1394.c: In function `video1394_release':
video1394.c:1410: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
video1394.c: In function `irq_handler':
video1394.c:1478: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future
sbp2.c: In function `sbp2util_free_command_dma':
sbp2.c:789: warning: concatenation of string literals with __FUNCTION__ is deprecated.  This feature will be removed in future

--------------D93C3F467B2958765B8A7E56--




