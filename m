Message-ID: <461BB8E8.4060402@s5r6.in-berlin.de>
Date: Tue, 10 Apr 2007 18:18:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [LAU] Thinkpad R60 for Audio Update - Firewire Conflicts with
	Audio
References: <fb4bf8a70704092030l59aea1c5xe8fea9e42ed69913@mail.gmail.com>
	<461B86A9.9080204@joow.be>
In-Reply-To: <461B86A9.9080204@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

(Is Spencer receiving linux1394-devel?)

Pieter Palmers wrote:
> Spencer Russell wrote:
...
[shared IRQ for FireWire card and audio card]
>> This means that I get loads of xruns if I try to run jackd with a
>> firewire hard drive plugged in, which is a pain because I bought this
>> enclosure specifically so that I would have access to the hard drive
>> that has all my session files on it.

Actually as long as you can't test with different IRQs, you don't know
whether _shared_ interrupts are the problem.

> The current interrupt handler for ohci1394 is rather heavyweight. This
> could cause these problems.

The async transmit and receive events are deferred to bottom halves
(tasklets).

Also, the bigger the payloads of the SCSI requests are, the less
interrupts are involved.  There are only interrupts when the sbp2
initiator driver sent a notification about availability of a new command
to the target, and when the target sent completion status to the
initator.  (Unless you built and loaded sbp2 and ohci1394 with physical
DMA off, which will cause interrupts for _all_ asynchronous requests and
responses.)

> However, ohci1394 is open source, so we can solve that if we want to :).

We could tweak the switch() cascade in ohci1394's IRQ handler to be able
to handle likely events with a little bit less CPU usage.  However CPU
usage is not the big problem on a machine like the R60.  Instead, we
have to look for portions of code which disable interrupts for a long time.

(Note, ohci1394's + ieee1394's bus reset handling portion of the IRQ
handler is an entirely different matter.  Let's just say about the
present code, a bus reset should be avoided at all cost if latency matters.)

> You should try the new juju stack, and see if you experience the same
> issues there.

Definitely a good idea.

> I'm also wondering why/whether threaded IRQ's can't be software-demuxed
> in the kernel. A very basic interrupt handler like this:
> 
> handle_irq() {
>    switch(irq_source) {
>      case HDA:
>        set_my_prio(high);
>        hda_handle_irq();
>      case 1394:
>        set_my_prio(low);
>        1394_handle_irq();
>    }
> }

This doesn't help if 1394_handle_irq() takes long to complete, or if
interrupt handling on the respective CPU is disabled for long.

> Ingo's threaded IRQ stuff does something like this, but I don't quite
> know the details of it. I'm under the impression that it allows setting
> the priority of the 'handle_irq()' but not of the dispatched IRQ handlers.

Are you referring to PREEMPT_RT?  With that, generally one IRQ handler
can preempt another, but I too don't know if that would apply to IRQ
handlers on /shared/ IRQs too.

However, one other issue has to be kept in mind:  The PCI bus is a
shared bus.  "lspci -tv" shows which hardware hangs on which bus.  But
don't ask me how PCI arbitration works...
-- 
Stefan Richter
-=====-=-=== -=-- -=-=-
http://arcgraph.de/sr/



