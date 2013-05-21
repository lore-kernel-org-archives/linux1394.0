MIME-Version: 1.0
Date: Tue, 21 May 2013 10:42:20 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E=29?=
	=?UTF-8?Q?=20=28core-iso=2Ec=29=20does=20not=20return?=
Message-ID: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

Hi!

I want to keep you informed about that issue, Ralf described some month 
ago:

http://marc.info/?l=linux1394-devel&m=136152042914650&w=2

We instrumented the workqueue and got a lot of insight how it works. :)

The deadlock occurs mainly because the firewire workqueue is allocated 
with WQ_MEM_RECLAIM. That's why a so called rescuer thread is started 
while allocating the wq.

This rescuer thread is responsible to keep the queue working even under 
high memory pressure so that a memory allocation might sleep. If that 
happens, all work of that workqueue is designated to that particular 
rescuer thread. The work in this rescuer thread is done strictly 
sequential. Now we have the situation that the rescuer thread runs 
fw_device_init->read_config_rom->read_rom->fw_run_transaction. 
fw_run_transaction blocks waiting for the completion object. This 
completion object will be completed in bus_reset_work, but this work 
will never executed in the rescuer thread.

The interesting question is why the firewire wq stuff is designated to 
the rescuer thread because we are definitely not under high memory 
pressure. I looked into the workqueue code and  found that the work is 
shifted to the rescuer a new worker thread could not be allocated in a 
certain time (static bool maybe_create_worker(struct global_cwq *gcwq) 
in workqueue.c). This timeout (MAYDAY_INITIAL_TIMEOUT) is set to 10ms.

What I don't understand is that the create_worker() call is not 
satisfied within 10ms. We run the stuff on a 400Mhz PowerPC with Xenomai 
realtime extension. Because we have a lot of firewire participants, we 
got a log of bus resets when starting up the whole system. Maybe we 
spend too much time during the interrupts, but that's just a rough guess 
right now. We will look further into that issue.

Our workaround is to declare the firewire workqueue as CPU_INTENSIVE. 
This gives a slight different execution model in the normal case (no 
work running on the rescuer thread). Maybe it's worth to think about 
that because some work looks rather heavy to me.

Regards,

Stephan



