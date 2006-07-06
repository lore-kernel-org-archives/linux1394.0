Subject: Re: [Freebob-devel] [linux-audio-dev] ieee1394 deadlock	on	RT	kernels
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <44AD6F2E.2050007@joow.be>
References: <449F1757.3080207@joow.be> <1151277118.2931.272.camel@mindpipe>
	<449F96B2.1000807@joow.be> <1151330936.2872.129.camel@grayson>
	<449FF461.908@joow.be> <1151337451.26257.62.camel@mindpipe>
	<44A02FF8.3030901@joow.be> <1151349863.26257.123.camel@mindpipe>
	<44A03908.3050803@joow.be> <1151351871.26257.132.camel@mindpipe>
	<44A044FD.6020201@joow.be> <1151421832.2899.23.camel@mindpipe>
	<44A184FF.7090501@joow.be> <1151603276.22380.30.camel@mindpipe>
	<44AD6F2E.2050007@joow.be>
Date: Thu, 06 Jul 2006 16:34:04 -0400
Message-Id: <1152218045.4736.19.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2006-07-06 at 22:14 +0200, Pieter Palmers wrote:
> Lee Revell wrote:
> > On Tue, 2006-06-27 at 21:20 +0200, Pieter Palmers wrote:
> >> Lee Revell wrote:
> >>> On Mon, 2006-06-26 at 22:35 +0200, Pieter Palmers wrote:
> >>>> Another strange thing is: why doesn't the tasklet finish, so that it
> >>>> can be 'unscheduled'? I have my IRQ priorities higher than any other
> >>>> RT threads, so I would expect that the tasklet can finish. Or is 
> >>>> tasklet_kill not-preemtible? that would be very strange as I would 
> >>>> expect that busy waiting on something in a non-preemptible code path
> >>>> on a single-cpu system always deadlocks. 
> >>> When are you going to report this to Ingo + LKML + the other -rt
> >>> developers?
> >>>
> >> After I do the printk testing to pinpoint the problem a little more 
> >> precise (as you suggested yesterday).
> >>
> >> However, I didn't feel like iterating through the recompile 
> >> kernel/crash/reboot cycle even more yesterday.
> >>
> >> Is there any underlying reason for this question?
> > 
> > Any news on this?
> 
> I've put the debugging printk's into tasklet_kill. One interesting 
> remark is that now that they are in place, I had to start/stop jackd 
> multiple times before deadlock occurs. Without the printk's the machine 
> always locked up on the first pass. However I stopped after the first 
> lockup, so maybe this is not really significant.
> 
> Anyway, the new tasklet_kill looks like this:
> 
> void tasklet_kill(struct tasklet_struct *t)
> {
> 	printk("enter tasklet_kill\n");
> 	if (in_interrupt())
> 		printk("Attempt to kill tasklet from interrupt\n");
> 	
> 	printk("passed interrupt check\n");
> 
> 	while (test_and_set_bit(TASKLET_STATE_SCHED, &t->state)) {
> 		do
> 			msleep(1);
> 		while (test_bit(TASKLET_STATE_SCHED, &t->state));
> 	}
> 	printk("passed test_and_set_bit\n");
> 	
> 	tasklet_unlock_wait(t);
> 	printk("passed tasklet_unlock_wait\n");
> 	
> 	clear_bit(TASKLET_STATE_SCHED, &t->state);
> }
> 
> And the last line printed before lockup is:
> "passed test_and_set_bit"
> 
> So it is the tasklet_unlock_wait indeed.
> 
> How do I proceed for a bug report?

Post this message (along with a description of the symptoms and links to
your screenshots of the soft lockup) to linux-kernel@vger.kernel.org,
and cc: Ingo Molnar <mingo@elte.hu>, Steven Rostedt
<rostedt@goodmis.org>. and Thomas Gleixner <tglx@linutronix.de>

Lee




