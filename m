Date: Fri, 16 Nov 2007 20:09:10 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [GIT PULL] FireWire update
In-Reply-To: <tkrat.9427ebfc20439622@s5r6.in-berlin.de>
Message-ID: <alpine.LFD.0.9999.0711162004200.4260@woody.linux-foundation.org>
References: <tkrat.9427ebfc20439622@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net



Does anybody have any ideas about this one?

It's on my new HP laptop, with a Ricoh fw chip (the same chip also does 
cardbus,SD/SDIO/MMC and some other unknown thing):

	02:06.1 FireWire (IEEE 1394): Ricoh Co Ltd R5C832 IEEE 1394 Controller (rev 04) (prog-if 10 [OHCI])
	        Subsystem: Hewlett-Packard Company Unknown device 30c9
	        Flags: bus master, medium devsel, latency 64, IRQ 19
	        Memory at e0101000 (32-bit, non-prefetchable) [size=2K]
	        Capabilities: <access denied>

and it doesn't work at all, because it causes this at boot (and resume):

	irq 19: nobody cared (try booting with the "irqpoll" option)

	Call Trace:
	 <IRQ>  [<ffffffff8106aa07>] __report_bad_irq+0x30/0x72
	 [<ffffffff8106ac58>] note_interrupt+0x20f/0x253
	 [<ffffffff8106b544>] handle_fasteoi_irq+0xa9/0xd1
	 [<ffffffff8100e0fc>] do_IRQ+0xf1/0x161
	 [<ffffffff8100c0e1>] ret_from_intr+0x0/0xa
	 <EOI>  [<ffffffff811679fc>] acpi_idle_enter_bm+0x2c8/0x33c
	 [<ffffffff811679f2>] acpi_idle_enter_bm+0x2be/0x33c
	 [<ffffffff811d57d6>] cpuidle_idle_call+0x74/0xa6
	 [<ffffffff811d5762>] cpuidle_idle_call+0x0/0xa6
	 [<ffffffff8100ae8b>] cpu_idle+0x94/0xbc
	 [<ffffffff81431baa>] start_kernel+0x2cf/0x2db
	 [<ffffffff81431140>] _sinittext+0x140/0x144

	handlers:
	[<ffffffff88214b9c>] (irq_handler+0x0/0x1c1 [firewire_ohci])
	Disabling IRQ #19

(the calltrace is uninteresting, it just basically tells us that the 
interrupt happened when the kernel was idle).

There's nothing else on irq 19 that I can see, and it doesn't have any 
other indications of a misrouted irq either, so I'm just throwing this out 
in the hope that maybe somebody has an idea.. I don't actually *use* 
firewire, but still..

		Linus



