Message-ID: <476D1BE4.2030809@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 15:15:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v3 Dynamically allocate buffers for
	DMA descriptors
References: <1198048358.2797.10.camel@pisces.mit.edu>
	<59ad55d30712191300l59e05f60w4ca1c69ce4033e12@mail.gmail.com>
In-Reply-To: <59ad55d30712191300l59e05f60w4ca1c69ce4033e12@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

> On Dec 19, 2007 2:12 AM, David Moore <dcm@mit.edu> wrote:
>> The locking strategy has been changed as suggested by Kristian.  Instead
>> of using a spin_lock_bh(), it now uses tasklet_disable() during the DMA
>> descriptor generation to ensure that it is not concurrent with the
>> context's tasklet.  There is a WARN_ON() to inform us if the DMA
>> descriptor generation functions are ever called from a tasklet, which is
>> forbidden.
...
>>  static struct descriptor *
>>  context_get_descriptors(struct context *ctx, int z, dma_addr_t *d_bus)
>>  {
...
>> +       /* Descriptors cannot be queued up from an interrupt context
>> +        * because of concurrency issues. */
>> +       WARN_ON(in_interrupt());

I am starting to test your recent patches right now.  This WARN_ON was
triggered shortly after I started dvgrab:

WARNING: at drivers/firewire/fw-ohci.c:596 context_get_descriptors()
Pid: 4569, comm: dvgrab Not tainted 2.6.24-rc6 #8

Call Trace:
 <IRQ>  [<ffffffff8807b971>]
:firewire_ohci:context_get_descriptors+0x54/0xd5
 [<ffffffff8807c468>] :firewire_ohci:at_context_transmit+0x25e/0x407
 [<ffffffff80245f85>] ktime_get+0xc/0x41
 [<ffffffff8807187a>] :firewire_core:fw_core_handle_request+0x1ca/0x1f9
 [<ffffffff8020f2de>] timer_event_interrupt+0x1a/0x21
 [<ffffffff8807c1f6>] :firewire_ohci:handle_ar_packet+0xfb/0x10f
 [<ffffffff8021c072>] lapic_next_event+0x0/0xa
 [<ffffffff8807d022>] :firewire_ohci:ar_context_tasklet+0xd6/0xe7
 [<ffffffff80235867>] tasklet_action+0x53/0x9d
 [<ffffffff80235791>] __do_softirq+0x55/0xc4
 [<ffffffff8021d96a>] ack_apic_level+0x10/0xd9
 [<ffffffff8020c8cc>] call_softirq+0x1c/0x28
 [<ffffffff8020e66d>] do_softirq+0x2c/0x7d
 [<ffffffff80235680>] irq_exit+0x3f/0x51
 [<ffffffff8020e774>] do_IRQ+0xb6/0xd6
 [<ffffffff8020bc21>] ret_from_intr+0x0/0xa
 <EOI>  [<ffffffff804070ef>] _spin_unlock+0x26/0x2e
 [<ffffffff80266fc1>] follow_page+0x163/0x1c6
 [<ffffffff802686c8>] get_user_pages+0x2ff/0x365
 [<ffffffff80269854>] make_pages_present+0x8e/0xa4
 [<ffffffff8026c3cf>] mmap_region+0x370/0x426
 [<ffffffff8021187f>] arch_get_unmapped_area+0x184/0x1f9
 [<ffffffff8026c9c9>] do_mmap_pgoff+0x27b/0x2db
 [<ffffffff802116d0>] sys_mmap+0xe5/0x110
 [<ffffffff8020b70e>] system_call+0x7e/0x83

This was obviously caused by a request from the DV camcorder.  The same
happened again when I stopped dvgrab:

WARNING: at drivers/firewire/fw-ohci.c:596 context_get_descriptors()
Pid: 0, comm: swapper Not tainted 2.6.24-rc6 #8

Call Trace:
 <IRQ>  [<ffffffff8807b971>]
:firewire_ohci:context_get_descriptors+0x54/0xd5
 [<ffffffff8807c468>] :firewire_ohci:at_context_transmit+0x25e/0x407
 [<ffffffff8024a155>] tick_broadcast_set_event+0x24/0x4a
 [<ffffffff8807187a>] :firewire_core:fw_core_handle_request+0x1ca/0x1f9
 [<ffffffff8020f2de>] timer_event_interrupt+0x1a/0x21
 [<ffffffff8807c1f6>] :firewire_ohci:handle_ar_packet+0xfb/0x10f
 [<ffffffff8807d022>] :firewire_ohci:ar_context_tasklet+0xd6/0xe7
 [<ffffffff80235867>] tasklet_action+0x53/0x9d
 [<ffffffff80235791>] __do_softirq+0x55/0xc4
 [<ffffffff8021d96a>] ack_apic_level+0x10/0xd9
 [<ffffffff8020c8cc>] call_softirq+0x1c/0x28
 [<ffffffff8020e66d>] do_softirq+0x2c/0x7d
 [<ffffffff80235680>] irq_exit+0x3f/0x51
 [<ffffffff8020e774>] do_IRQ+0xb6/0xd6
 [<ffffffff8020bc21>] ret_from_intr+0x0/0xa
 <EOI>  [<ffffffff8021c072>] lapic_next_event+0x0/0xa
 [<ffffffff880136c4>] :processor:acpi_idle_enter_simple+0x161/0x1c9
 [<ffffffff880136ba>] :processor:acpi_idle_enter_simple+0x157/0x1c9
 [<ffffffff803a89a2>] cpuidle_idle_call+0x75/0xa6
 [<ffffffff803a892d>] cpuidle_idle_call+0x0/0xa6
 [<ffffffff8020a5cb>] cpu_idle+0x8b/0xcc
 [<ffffffff80515a57>] start_kernel+0x2b3/0x2bf
 [<ffffffff80515115>] _sinittext+0x115/0x11c

This issue aside, dvgrab captured a few GBytes just fine during this run
on FW323 OHCI 1.0.

So, we need to have a good look at the four asynchronous contexts now.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



