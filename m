Message-ID: <46D2FA8F.1010800@s5r6.in-berlin.de>
Date: Mon, 27 Aug 2007 18:23:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Add ref-counting for sbp2 orbs.
References: <1187996398981-git-send-email-krh@redhat.com>	
	<46CFE778.8070307@s5r6.in-berlin.de>
	<59ad55d30708261602y3a92c1dx8f816c4d93f45def@mail.gmail.com>
In-Reply-To: <59ad55d30708261602y3a92c1dx8f816c4d93f45def@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 8/25/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Kristian Høgsberg wrote:
>> > This handles the case where we get the status write before getting the
>> > complete_transaction callback ("status write for unknown orb").
>>
>> Aha, so that was the cause.
> 
> Yes, for the "unknown orb" warning.  I fear that there is still
> another problem hiding in the driver, which causes long stalls and
> eventually some block level error (don't remember which one exactly,
> something "end_request: I/O error").

Like this?  https://bugzilla.redhat.com/show_bug.cgi?id=250696

>> I could reproduce the issue on i386 SMP which does IRQ balancing, but
>> not on x86-64 SMP which serves all IRQs on the same CPU core.  When the
>> card's IRQ handler is handed over to the other core, the bottom halves
>> which complete ORB_POINTER write and handle status write may be called
>> out of order.  I don't think SBP-2 targets will delay the ORB_POINTER
>> transaction response until after performing the SCSI command and
>> returning command status.
> 
> I could reproduce it using df with a VFAT formatted sbp2 drive on my
> single processor laptop.  Looking at the irq_handler, we schedule the
> AR request tasklet before the AR response tasklet, which may be the
> real reason this is happening.

event_1 = "ORB_POINTER write transaction completed"
event_2 = "status write request received"

Right, if the CPU's interrupt handling latency exceeds the SBP-2
target's response time from event_1 to event_2 (note, this response time
includes command fetching via OHCI physical DMA, command execution, end
perhaps return data transmission via OHCI physical DMA), then fw-ohci's
irq_handler will see both events together and schedule event_2's tasklet
before event_1's tasklet.

So the busier the CPU is with other interrupt handlers and with code
sections which disable interrupts, the more likely that happens.  The
interrupt handling latency required to trigger this seems to be quite
high, but surely not impossibly high.  I might have been able to
reproduce the problem earlier if I would have had the ingenious idea to
test on a single processor PC with lesser CPU/memory/IO bandwidths which
is catching dust in a corner here.

Though the hypothetical scenario which I described for an SMP system
with IRQ balancing (possible out-of-order execution of the tasklets if
event_1 is served by CPU A and event_2 is served by CPU B) is not only
influenced by IRQ handling latency but also (and more so) by soft IRQ
handling latency.

> As far as I understand the tasklet
> semantics, a tasklet is always executed on the CPU that schedules it,
> so we could probably swap the scheduling in the irq handler.  Even so
> it make good sense to keep the orb ref-counting, since we then don't
> rely on this subtle tasklet feature and the orb handling is just
> generaly more robust.

And we can't exploit this tasklet feature on architectures which perform
IRQ balancing, I suppose.  I don't know which criteria and rules the IRQ
balancing code follows, but I find it unlikely that the code takes note
whether an IRQ handler scheduled a tasklet and, if so, pins that IRQ
line to its current CPU until this tasklet was executed and didn't
reschedule itself...
-- 
Stefan Richter
-=====-=-=== =--- ==-==
http://arcgraph.de/sr/



