From: Jim Radford <radford@indigita.com>
Subject: hpsb_packet slab corruption
Message-ID: <20030718230403.GA3474@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 18 16:05:25 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Running 2.6-test1 with slab debugging and svn version 1001 I got the
following warning.

-Jim

Slab corruption: start=c841a104, expend=c841a167, problemat=c841a134
Last user: [<d491c1ac>](free_hpsb_packet+0x20/0x28 [ieee1394])
Data: ************************************************D5 D6 D6 D6 01 00 00 00 01 ******************************************A5
Next: 71 F0 2C .AC C1 91 D4 71 F0 2C .********************
slab error in check_poison_obj(): cache `hpsb_packet': object was modified after freeing
Call Trace:
 [<c0139860>] __slab_error+0x24/0x28
 [<c0139cf7>] check_poison_obj+0x1bf/0x1cc
 [<c0139d54>] slab_destroy+0x50/0x19c
 [<c013c308>] reap_timer_fnc+0x1a0/0x214
 [<c013c168>] reap_timer_fnc+0x0/0x214
 [<c0125779>] run_timer_softirq+0x121/0x154
 [<c0121cca>] do_softirq+0x6a/0xdc
 [<c0115eb4>] smp_apic_timer_interrupt+0x13c/0x148
 [<c010b3f2>] apic_timer_interrupt+0x1a/0x20
 [<c013bc0d>] kfree+0x28d/0x29c
 [<c015e64c>] sys_poll+0x20c/0x22c
 [<c015e64c>] sys_poll+0x20c/0x22c
 [<c015da78>] __pollwait+0x0/0x9c
 [<c010aa03>] syscall_call+0x7/0xb



