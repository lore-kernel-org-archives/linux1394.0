MIME-Version: 1.0
Date: Tue, 21 May 2013 20:28:27 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E?=
	=?UTF-8?Q?=29=20=28core-iso=2Ec=29=20does=20not=20return?=
In-Reply-To: <519BA6AC.1080600@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
Message-ID: <62922216e6007f9ef83956e0ca202644@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Heo <tj@kernel.org>, Tejun, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Hi all!

>> The deadlock occurs mainly because the firewire workqueue is allocated 
>> with WQ_MEM_RECLAIM. That's why a so called rescuer thread is started 
>> while allocating the wq.
>                       ^^^^^^
> Are there other conditions which contribute?  For example, Ralf 
> reported that
> having the bus_reset_work on its own wq delayed but did not eliminate 
> the
> deadlock.
> 

The worker threads are independant from the workqueues. New worker 
thread are only allocated if all current worker threads are sleeping and 
are making no progress. Right now I don't know if Ralfs separate queue 
for bus_reset_work was allocated with MEM_RECLAIM. Buf even if it has 
it's own rescuer thread, that should not block because there is no other 
work in that queue. No, right now I have no explanation for that.

>> This rescuer thread is responsible to keep the queue working even 
>> under high memory pressure so that a memory allocation might sleep. If 
>> that happens, all work of that workqueue is designated to that 
>> particular rescuer thread. The work in this rescuer thread is done 
>> strictly sequential. Now we have the situation that the rescuer thread 
>> runs fw_device_init->read_config_rom->read_rom->fw_run_transaction. 
>> fw_run_transaction blocks waiting for the completion object. This 
>> completion object will be completed in bus_reset_work, but this work 
>> will never executed in the rescuer thread.
> 
> Interesting.
> 
> Tejun, is this workqueue behavior as designed?  Ie., that a workqueue 
> used
> as a domain for forward progress guarantees collapses under certain 
> conditions,
> such as scheduler overhead and no longer ensures forward progress?
> 
> 
> I've observed the string of bus resets on startup as well and I think
> it has to do
> with failing to ack the interrupt promptly because the log printk()
> takes too long (>50us).
> The point being that I don't think this is contributing to the
> create_worker() +10ms
> delay.

That depends on. The console on embedded systems (like ours) often runs 
on a serial port with 115200 baud. We measured the cost of a printk and 
dependent of the length and parameters that might easily go up to 
several ms. So dependent on the console level set you might run into 
trouble.

Regards,

Stephan



