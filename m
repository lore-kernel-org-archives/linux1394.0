Subject: Re: [linux-audio-dev] Re: [Freebob-devel] [REQUEST] test
	the	influence of linux1394 kernel drivers on scheduling latency
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <449BBE80.1020004@joow.be>
References: <200606230014.k5N0EFJ8005690@auster.physics.adelaide.edu.au>
	<1151021526.17952.19.camel@mindpipe>  <449BBE80.1020004@joow.be>
Date: Fri, 23 Jun 2006 16:39:40 -0400
Message-Id: <1151095180.2931.25.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, freebob-devel@lists.sourceforge.net, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, Jonathan Woithe <jwoithe@localhost>

On Fri, 2006-06-23 at 12:12 +0200, Pieter Palmers wrote:
> Lee Revell wrote:
> 
> >On Fri, 2006-06-23 at 09:44 +0930, Jonathan Woithe wrote:
> >  
> >
> >>Despite what the log says, this was running a 2.0 GHz "Dothan"
> >>Centrino CPU. Kernel was 2.6.16-rt25, distro was Slackware 10.2.  Both
> >>the stress tester and the monitor were run with RT privilege access.
> >>The firewire interface used has a TI OHCI chipset.
> >>
> >>I apologise that the run was particularly short and that therefore the
> >>statistics aren't particularly good, but it does seem to confirm the
> >>observations you made on your machine.  The large latencies only occur
> >>when the stress tester is running. 
> >>    
> >>
> >
> >What if you run the latency tester at RT priority 99?  Testing at 80 is
> >not particularly useful.
> >  
> >
> Why not?
> 
> If the 1394 test user thread has a lower priority, and the ohci1394 irq 
> priority is also lower, there is no reason for the latency tester to be 
> preempted by them.
> 

Because as you stated below the system timer runs at a higher priority
by default.  I wanted to rule out preemption by the system timer thread.

> >If anything else is running at 99, what happens if you lower those other
> >processes to 98?
> >  
> >
> I'll have to recheck, but if I remember correcly I have done this 
> experiment. The only thing at 99 is the system timer. I tried giving it 
> a lower priority than the latency test thread, which didn't change anything.
> 

OK thanks, that answers my question.

> Pieter
> 




