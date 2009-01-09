Date: Fri, 9 Jan 2009 23:43:15 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
In-Reply-To: <4967C90B.9090606@s5r6.in-berlin.de>
Message-ID: <tkrat.7b9078d2f553a732@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de> 
	<tkrat.c425621dbf524825@s5r6.in-berlin.de> 
	<1231404355.18613.68.camel@localhost.localdomain> 
	<4965D58E.1050606@s5r6.in-berlin.de> 
	<1231531501.3434.9.camel@localhost.localdomain> 
	<4967B0E7.6090309@s5r6.in-berlin.de>
	<1231537335.3363.3.camel@localhost.localdomain>
	<4967C90B.9090606@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On  9 Jan, Stefan Richter wrote:
> David Moore wrote:
>> The attached code will cause the crash for me pretty reliably after
>> about 5-6 runs.  This is with 2.6.28 test branch.
> 
> Not yet for me.  I'll recompile my kernel with all debug options off;
> maybe it's a relativistic bug.

Indeed it is.  Thanks for the test case.

BUG: unable to handle kernel NULL pointer dereference at 000000000000003c
IP: [<ffffffffa012226c>] iso_resource_work+0x1db/0x272 [firewire_core]
PGD 0 
Oops: 0002 [#1] PREEMPT SMP 
last sysfs file: /sys/devices/platform/coretemp.1/temp1_input
CPU 1 
Modules linked in: firewire_ohci firewire_core crc_itu_t i915 drm cpufreq_ondemand acpi_cpufreq freq_table coretemp eeprom snd_seq_oss snd_seq_midi_event snd_seq snd_seq_device snd_pcm_oss snd_mixer_oss snd_hda_intel applesmc snd_pcm led_class snd_timer input_polldev i2c_i801 rtc snd thermal sky2 sg processor snd_page_alloc button
Pid: 8, comm: events/1 Not tainted 2.6.28 #12
RIP: 0010:[<ffffffffa012226c>]  [<ffffffffa012226c>] iso_resource_work+0x1db/0x272 [firewire_core]
RSP: 0018:ffff88007dcc3e60  EFLAGS: 00010246
RAX: 0000000000000002 RBX: 0000000000000000 RCX: 0000000000000018
RDX: 0000000000000030 RSI: 0000000000000000 RDI: ffff88007d146900
RBP: ffff88007d146300 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000009 R11: 000000000000ffc1 R12: 0000000000000002
R13: ffff88007d146900 R14: 0000000000000001 R15: 0000000000000003
FS:  0000000000000000(0000) GS:ffff88007dc5c8c0(0000) knlGS:0000000000000000
CS:  0010 DS: 0018 ES: 0018 CR0: 000000008005003b
CR2: 000000000000003c CR3: 0000000000201000 CR4: 00000000000006e0
DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Process events/1 (pid: 8, threadinfo ffff88007dcc2000, task ffff88007dc8e600)
Stack:
 01ff88007dc8e600 ffff88007dd9f260 0000000000000000 ffff88007d146320
 ffff88007dc5c7c0 ffff88007d146318 ffffffffa0122091 ffffffff8056d260
 0000000000000000 ffffffff8023d8ba ffff88007dc7fd50 ffff88007dc5c7c0
Call Trace:
 [<ffffffffa0122091>] ? iso_resource_work+0x0/0x272 [firewire_core]
 [<ffffffff8023d8ba>] ? run_workqueue+0x88/0x126
 [<ffffffff8023e264>] ? worker_thread+0xd5/0xe0
 [<ffffffff80240c43>] ? autoremove_wake_function+0x0/0x2e
 [<ffffffff8023e18f>] ? worker_thread+0x0/0xe0
 [<ffffffff80240b30>] ? kthread+0x47/0x73
 [<ffffffff8022ad0f>] ? schedule_tail+0x27/0x60
 [<ffffffff8020c129>] ? child_rip+0xa/0x11
 [<ffffffff80240ae9>] ? kthread+0x0/0x73
 [<ffffffff8020c11f>] ? child_rip+0x0/0x11
Code: 00 00 eb 12 48 8b b5 88 00 00 00 48 c7 85 88 00 00 00 00 00 00 00 8b 45 08 48 8d 56 30 45 31 c9 45 31 c0 b9 18 00 00 00 4c 89 ef <89> 46 3c 8b 44 24 14 89 46 40 8b 44 24 10 89 46 44 e8 92 fa ff 
RIP  [<ffffffffa012226c>] iso_resource_work+0x1db/0x272 [firewire_core]
 RSP <ffff88007dcc3e60>
CR2: 000000000000003c
---[ end trace f3f82e2f196015a9 ]---

-- 
Stefan Richter
-=====-==--= ---= -=--=
http://arcgraph.de/sr/




