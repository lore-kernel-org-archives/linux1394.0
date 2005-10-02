Message-ID: <433E4795.9080604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: rmmod ohci1394 hangs in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE
References: <20050926154924.GA2389@suse.de> <20050927082108.GA23998@suse.de> <1127812186.15882.129.camel@gaston>
In-Reply-To: <1127812186.15882.129.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  2 14:53:51 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Benjamin Herrenschmidt <benh@kernel.crashing.org>, Olaf Hering <olh@suse.de>, Herbert Xu <herbert@debian.org>, Laurent Bonnaud <bonnaud@lis.inpg.fr>

Benjamin Herrenschmidt wrote:
> On Tue, 2005-09-27 at 10:21 +0200, Olaf Hering wrote:
>> On Mon, Sep 26, Olaf Hering wrote:
>>>I can not rmmod ohci1394 reliable on my powerbook pismo. It locks up the
>>>machine. Adding some traces shows that it dies in the first
>>>free_dma_rcv_ctx call in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE in
>>>ohci1394_pci_remove.
>>>Sometimes I can rmmod twice, sometimes it happens right after the first
>>>rmmod. I'm using nfsroot, 2.6.13 with a minimal config.

(BTW, 2.6.13 is up-to-date WRT ohci1394.)

>>>#!/bin/bash
>>>mount -vt proc
>>>/sbin/modprobe -v ohci1394
>>>while /sbin/rmmod -v ohci1394 ; do /sbin/modprobe -v ohci1394 ; done
>>
>>This appears to work ok on a pegasos and a G4, so it must be specific to
>>the Pismo.
>>Ben, any ideas?
> 
> Nope, no idea. Might not be specific to the pismo, but rather the pismo
> exposing a latent bug, like DMA not properly stopped...

Is this the same as http://bugzilla.kernel.org/show_bug.cgi?id=2656 ? 
That bug was first reported for Linux 2.6.2, i386, in February 2004.

Or has the old bug been fixed in the meantime?

| Opened: 2004-05-07 23:01 Last update: 2004-05-24 03:09
|
| This bug was reported in http://bugs.debian.org/234365
|
| The problem is that tasklet_kill is being called with IRQs disabled.
| The IRQs are disabled in  handle_iso_listen.  As the interrupts are
| off, the tasklet will never fire.  Hence the tasklet_kill call never
| returns.
|
| The call chain looks like:
|
|  [<f8a9cea6>] ohci1394_unregister_iso_tasklet+0x16/0xa3 [ohci1394]
|  [<f8a9bb76>] stop_dma_rcv_ctx+0x76/0x80 [ohci1394]
|  [<f8a993d9>] ohci_devctl+0x579/0x640 [ohci1394]
|  [<f8ab12dc>] hpsb_unlisten_channel+0x3c/0x60 [ieee1394]
|  [<f8aa2e43>] handle_iso_listen+0x163/0x1a0 [raw1394]
|  [<f8aa5eb6>] state_connected+0x126/0x2c0 [raw1394]
|  [<f8aa6103>] raw1394_write+0xb3/0x120 [raw1394]
|  [<c016026d>] vfs_write+0xed/0x160
|  [<c0160392>] sys_write+0x42/0x70
|  [<c010959b>] syscall_call+0x7/0xb

On 23 Feb 2004, Laurent Bonnaud wrote to bugs.debian.org:
|| I'm doing video acquisition with a IEEE1394 camera and coriander. 
With kernels
|| from packages kernel-image-2.6.2-1-686-smp and 
kernel-image-2.6.3-1-686-smp the
|| computer locks-up a few seconds after the beginning of the acquisition.
||
|| With kernels from packages kernel-image-2.6.3-1-686 (no SMP) and
|| kernel-image-2.4.24-1-686-smp there is no lock-up.
||
||
|| -- System Information
|| Debian Release: 3.0
|| Architecture: i386
|| Kernel: Linux video1 2.6.3-1-686 #1 Sat Feb 21 00:06:35 EST 2004 i686

On 07 May 2004, Laurent Bonnaud wrote to bugs.debian.org:
||> I've built modules for 2.6.5 with VERBOSEDEBUG turned on.  Please
||> get them from
||>
||> 
http://gondor.apana.org.au/~herbert/debian/kernel/binary/2.6.5/686-smp/ieee1394/
||
|| I tried them and got no more messages during the crash than last time.
|| In fact only acquisition with the video1394 mode produces messages about
|| allocated DMA buffers.  Acquisition with the raw1394 mode produces no
|| messages at all, even when it does not crash.
||
|| Fortunately I have good news.  Thank to the serial console I have been
|| able to get a register dump and a stack trace from nmi_watchdog.
|| Previously it had not been written to the on-disk logs.  Here it is:
||
|| NMI Watchdog detected LOCKUP on CPU1, eip c0128b20, registers:
|| CPU:    1
|| EIP:    0060:[<c0128b20>]    Not tainted
|| EFLAGS: 00000002   (2.6.5-1-686-smp)
|| EIP is at tasklet_kill+0x50/0x70
|| eax: 00000003   ebx: c1b5e294   ecx: 00000001   edx: c1b5e078
|| esi: c1b5e078   edi: 00000000   ebp: c1b5e078   esp: f3c69e6c
|| ds: 007b   es: 007b   ss: 0068
|| Process coriander (pid: 1801, threadinfo=f3c68000 task=f48fb700)
|| Stack: 001e843a c1b5e294 f8a9cea6 c1b5e294 c1b5e234 00000001 00000000 
f8a9bb76
||        c1b5e078 c1b5e294 00000000 c1b5e234 f8a993d9 c1b5e234 c011ee32 
f3c69f0c
||        00000082 c1a13be0 00000001 00000003 00000092 f78d50e0 00000092 
00000001
|| Call Trace:
||  [<f8a9cea6>] ohci1394_unregister_iso_tasklet+0x16/0xa3 [ohci1394]
||  [<f8a9bb76>] stop_dma_rcv_ctx+0x76/0x80 [ohci1394]
||  [<f8a993d9>] ohci_devctl+0x579/0x640 [ohci1394]
||  [<c011ee32>] schedule+0x372/0x710
||  [<f8ab12dc>] hpsb_unlisten_channel+0x3c/0x60 [ieee1394]
||  [<f8aa2e43>] handle_iso_listen+0x163/0x1a0 [raw1394]
||  [<f8aa5eb6>] state_connected+0x126/0x2c0 [raw1394]
||  [<f8aa2026>] __alloc_pending_request+0x26/0x50 [raw1394]
||  [<f8aa6103>] raw1394_write+0xb3/0x120 [raw1394]
||  [<c016026d>] vfs_write+0xed/0x160
||  [<c0160392>] sys_write+0x42/0x70
||  [<c010959b>] syscall_call+0x7/0xb
||
|| Code: 8b 43 04 a8 02 75 f9 f0 0f ba 73 04 00 58 5b c3 c7 04 24 20
|| console shuts up ...

-- 
Stefan Richter
-=====-=-=-= =-=- ----=
http://arcgraph.de/sr/



