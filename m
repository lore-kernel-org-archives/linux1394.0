Message-ID: <4CFCE319.6060808@drcomp.erfurt.thur.de>
Date: Mon, 06 Dec 2010 14:20:25 +0100
From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
MIME-Version: 1.0
Subject: kerneloops with FFADO on RT kernel
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!

I just noticed there is a kerneloops when using FFADO on 2.6.33.7-rt:

Kernel failure message 13:
BUG: sleeping function called from invalid context at kernel/rtmutex.c:707
pcnt: 1 0 in_atomic(): 1, irqs_disabled(): 0, pid: 10, name: sirq-tasklet/0
Pid: 10, comm: sirq-tasklet/0 Not tainted 2.6.33.7-rt29rt #3
Call Trace:
 [<c1025318>] __might_sleep+0xcc/0xd4
 [<c10593a5>] T.503+0x26/0x5f
 [<c12365f2>] rt_spin_lock+0x8/0xa
 [<c10d8b9a>] T.543+0x1e/0xad
 [<c10d89b3>] ? ep_poll_wakeup_proc+0x0/0x1a
 [<c102bc6f>] ? try_to_wake_up+0x374/0x388
 [<c10d8c99>] ep_poll_safewake+0x28/0x4b
 [<c10d91b4>] ep_poll_callback+0x9c/0xa6
 [<c1022502>] __wake_up_common+0x34/0x5c
 [<c1029cec>] __wake_up+0x26/0x34
 [<f813ffdc>] queue_event+0x66/0x6f [firewire_core]
 [<f8140c23>] handle_request+0x11d/0x157 [firewire_core]
 [<f8144302>] fw_core_handle_request+0x32b/0x395 [firewire_core]
 [<c123676b>] ? _raw_spin_unlock_irqrestore+0x1a/0x2e
 [<f817ce58>] handle_ar_packet+0xf3/0x10b [firewire_ohci]
 [<c1001f40>] ? __switch_to+0xda/0x161
 [<c123678f>] ? _raw_spin_unlock+0x10/0x24
 [<f817d3e7>] ar_context_tasklet+0xcf/0xdd [firewire_ohci]
 [<c1235439>] ? __schedule+0x772/0x7b1
 [<c1037967>] __tasklet_action+0x78/0xd8
 [<c1037aa1>] tasklet_action+0x6a/0x70
 [<c1038215>] run_ksoftirqd+0x13f/0x24b
 [<c10380d6>] ? run_ksoftirqd+0x0/0x24b
 [<c10492ab>] kthread+0x5f/0x64
 [<c104924c>] ? kthread+0x0/0x64
 [<c1003616>] kernel_thread_helper+0x6/0x10

I have plenty of those, one per second, but I'm not sure if there's
really something wrong or if this "bug" is introduced by the RT
patchset. FFADO works fine, and 2.6.33 is also pretty old wrt Juju, so
this might all be noise.



Cheers



