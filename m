From: Andrew Morton <akpm@osdl.org>
Subject: Re: Fw: [Bug 2146] New: ieee1394 and/or kernel interface for
 hotplug is broken in mm-sources
Message-Id: <20040219112247.0168d6fe.akpm@osdl.org>
In-Reply-To: <20040219110725.667e1ad8.akpm@osdl.org>
References: <20040219110725.667e1ad8.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 11:29:01 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, dale_d@telusplanet.net

Andrew Morton <akpm@osdl.org> wrote:
>
> 
> Some problems with the new 1394 code?
> 

Some additional info on this from Dale:



The first time after a fresh boot that you modprobe ohci1394 and sbp2
with an iPod plugged in, it detects the iPod and the correct devices are
created about 25% of the time (seemingly random): /dev/sda1 /dev/sda2

If you then rmmod sbp2 and ohci1394 and then re modprobe them, the device is not
recreated.

If you then remove the iPod, the system freezes.

It has been this way since 2.6.1 - I was hoping that it woudl get fixed by now
but maybe they don't know about it.


Reproducible: Always
Steps to Reproduce:
1. connect iPod via firewire
2. modprobe ohci1394
3. modprobe sbp2
4. mount the iPod (/dev/sda2)
5. unount the iPod
6. rmmod sbp2
7. rmmod ohci1394
8. repeat steps 2 & 3
Actual Results:  
/dev/sda1 and /dev/sda2 were not created.

disconnecting the iPod causes the system to freeze.

Sometimes, even on a fresh reboot, modprobing the ohci1394 and sbp2 modules doesn't
even work at all - i.e. no /dev/sda1 and /dev/sda2 are created.


Expected Results:  
created the /dev/sda1 and /dev/sda2 devices and NOT frozen.

this _never_ happens with 2.6.x - vanilla

<INSERT - Some How my Kernel Oops got deleted so here it is again>

Oops: 0000 [#1]
PREEMPT
CPU:0
EIP:0060 [<f89f24e8>] Tainted:PF VLI
EFLAGS:00010293

EIP is at nodemgr_ud_update_pdrv+0x3a/0x50 [ieee1394]
eax:fffffff4  ebx:f78242cc  ecx:00000000  edx:f7328840
esi:f78242cc  edi:f7824280  ebp:f89ffd40  egp:f7733f78
ds:007b  es:007b  ss:0068

Stack:f77105b0  f78242b4  f7328858 f7328840  f89f256a  f7824280 
f1704000  f7328d8
f7823b98  00000004  f89ffbb0  f8982c86  f7823b98  00000002  f7732000
00000002

Call Trace:
[<f89f256a>] nodemgr_probe_net+0x6c/0x9e [ieee1394]
[<f89f2863>] nodemgr_node_probe+0x53/0x108 [ieee1394>]
[<f89f2c86>] nodemgr_host_thread+0x17d/0x1a1 [ieee1394]
[<f89f2b09>] nodemgr_host_thread+0x0/0x1a1 [ieee1394]
[<c0108e05>] kernel_thread_helper+0x5/0xb

Code: 0f 18 00 90 89 77 4c 39 f3 74 17 8d 43 cc 89 04 24 e8 db ff ff ff
8b 1b 8b 87 a4 00 00 00 83 e8 0c <8b> 50 08 85 d2 75 07 83 c4 04 5b 5e
5f c3 89 3c 24 ff 50 08 eb




