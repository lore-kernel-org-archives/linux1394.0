Message-ID: <20040303193933.34465.qmail@web40611.mail.yahoo.com>
From: =?iso-8859-1?q?Chris=20Rankin?= <rankincj@yahoo.com>
Subject: [OOPS] Lockup while accessing /dev/raw1394 in Linux 2.6.3
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 11:54:00 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

[Linux 2.6.3-SMP, single(!) 933 MHz PIII-Coppermine, 1
GB RAM, gcc-3.2.3, devfs]

Hi,

I was experimenting with my FireWire webcam under
GnomeMeeting 1.0 last night. Unfortunately,
GnomeMeeting currently has no libdc1394 support and so
I was stuck using /dev/raw1394 (I think).

Anyway, it didn't work and eventually I received this
oops:

<lots and lots of these...>
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dropped iso packet
ieee1394: dro<4>NMI Watchdog detected LOCKUP on CPU0,
eip c01ec043, registers:
CPU:    0
EIP:    0060:[<c01ec043>]    Not tainted
EFLAGS: 00000002
EIP is at serial_in+0x23/0x40
eax: 00000320   ebx: c036e580   ecx: 00000000   edx:
000003fd
esi: 000026d5   edi: c036e580   ebp: c035ca38   esp:
f1419d14
ds: 007b   es: 007b   ss: 0068
Process setiathome (pid: 9858, threadinfo=f1418000
task=f141b960)
Stack: 00000020 c01ee960 c036e580 00000005 0000006f
0000000d 0000000d 0000001d 
       c02f5ac0 0000001d 0001550b ffffffff c01216af
c02f5ac0 c035ca2b 0000001d 
       00015528 00015528 ffffffff c01217e5 0001550b
00015528 00000006 36000020 
Call Trace:
 [<c01ee960>] serial8250_console_write+0x90/0x270
 [<c01216af>] __call_console_drivers+0x5f/0x70
 [<c01217e5>] call_console_drivers+0x95/0x130
 [<c0121b43>] release_console_sem+0x53/0xc0
 [<c0121a5c>] printk+0x16c/0x1b0
 [<f88d6439>] iso_receive+0x39/0x200 [raw1394]
 [<f8929a36>] highlevel_iso_receive+0x86/0x90
[ieee1394]
 [<f88403cc>] dma_rcv_tasklet+0x2dc/0x4b0 [ohci1394]
 [<c014a8db>] do_anonymous_page+0x12b/0x210
 [<c011d41a>] __wake_up_common+0x3a/0x60
 [<c014aa25>] do_no_page+0x65/0x350
 [<c01299a6>] update_wall_time+0x16/0x40
 [<c01299a6>] update_wall_time+0x16/0x40
 [<c0129dc0>] do_timer+0xc0/0xd0
 [<c011b6f0>] recalc_task_prio+0x90/0x1a0
 [<f883f87c>] ohci_schedule_iso_tasklets+0x8c/0xa0
[ohci1394]
 [<f883fc94>] ohci_irq_handler+0x404/0x7c0 [ohci1394]
 [<c0125672>] tasklet_action+0x72/0xd0
 [<c01253ba>] do_softirq+0xca/0xd0
 [<c010d767>] do_IRQ+0xf7/0x120
 [<c010b8ac>] common_interrupt+0x18/0x20

Code: 5b 0f b6 c0 c3 8b 43 08 0f b6 04 02 eb f2 0f b6
43 78 00 d0 
console shuts up ...

Ouch.

Cheers,
Chris



	
	
		
___________________________________________________________
Yahoo! Messenger - Communicate instantly..."Ping" 
your friends today! Download Messenger Now 
http://uk.messenger.yahoo.com/download/index.html



