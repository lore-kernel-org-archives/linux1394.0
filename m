Message-ID: <48569C89.1070401@s5r6.in-berlin.de>
Date: Mon, 16 Jun 2008 19:02:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 10922] New: firewire: kernel locks up after bus generation
	roll-over
References: <bug-10922-4803@http.bugzilla.kernel.org/>
	<485584EC.5080906@s5r6.in-berlin.de>
In-Reply-To: <485584EC.5080906@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

bugme-daemon@bugzilla.kernel.org wrote:
 > http://bugzilla.kernel.org/show_bug.cgi?id=10922
 >
 > ------- Comment #3 from stefan-r-bz@s5r6.in-berlin.de  2008-06-16 09:30 -------
 > Created an attachment (id=16507)
 >  --> (http://bugzilla.kernel.org/attachment.cgi?id=16507&action=view)
 > screenshot of "page allocation failure"
 >
 > Yesterday's screenshot was with Mac mini + 6-port hub.
 >
 > Today I tested first the mini alone.  It survived two generation roll-overs.
 > When I then plugged in a FireWire disk at generation 2 or 5 or so, several
 > trace dumps quickly scrolled by until it all froze.  Attached is the last
 > visible screen.
 >
 > swapper: page allocation failure. order:0, mode:0x20
 > ...Call trace:
 > __alloc_pages_internal
 > cache_alloc_refill
 > lock_timer_base
 > _spin_lock_irqrestore
 > :firewire_core:fw_node_event
 > :firewire_core:report_found_node
 > kmem_cache_alloc
 > :firewire_core:fw_node_event
 > :firewire_core:for_each_fw_node
 > :firewire_core:fw_core_handle_bus_reset
 > _spin_unlock_irqrestore
 > tasklet_action
 >
 > It would be good to know the first one of all the trace dumps.  Hopefully a
 > netconsole will gather something.
 >
 >
 > ------- Comment #4 from stefan-r-bz@s5r6.in-berlin.de  2008-06-16 09:55 -------
 > Created an attachment (id=16508)
 >  --> (http://bugzilla.kernel.org/attachment.cgi?id=16508&action=view)
 > messages captured with netconsole
 >
 > Same scenario as in the previous comment, now all kernel messages captured via
 > netconsole.  All the dumps are of type "swapper: page allocation failure.
 > order:0, mode:0x20".



Begin of the attachment 16508:


First > 255 bus resets with 1394commander, no node attached:

Jun 16 18:45:57 mini firewire_ohci: AR evt_bus_reset, generation 254
Jun 16 18:45:57 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:45:57 mini firewire_ohci: 1 selfIDs, generation 254, local node ID ffc0
Jun 16 18:45:57 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:45:58 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:45:58 mini firewire_ohci: AR evt_bus_reset, generation 255
Jun 16 18:45:58 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:45:58 mini firewire_ohci: 1 selfIDs, generation 255, local node ID ffc0
Jun 16 18:45:58 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:00 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:00 mini firewire_ohci: AR evt_bus_reset, generation 0
Jun 16 18:46:00 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:00 mini firewire_ohci: 1 selfIDs, generation 0, local node ID ffc0
Jun 16 18:46:00 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:01 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:01 mini firewire_ohci: AR evt_bus_reset, generation 1
Jun 16 18:46:01 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:01 mini firewire_ohci: 1 selfIDs, generation 1, local node ID ffc0
Jun 16 18:46:01 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:02 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:02 mini firewire_ohci: AR evt_bus_reset, generation 2
Jun 16 18:46:02 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:02 mini firewire_ohci: 1 selfIDs, generation 2, local node ID ffc0
Jun 16 18:46:02 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:03 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:03 mini firewire_ohci: AR evt_bus_reset, generation 3
Jun 16 18:46:03 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:03 mini firewire_ohci: 1 selfIDs, generation 3, local node ID ffc0
Jun 16 18:46:03 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:04 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:04 mini firewire_ohci: AR evt_bus_reset, generation 4
Jun 16 18:46:04 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:04 mini firewire_ohci: 1 selfIDs, generation 4, local node ID ffc0
Jun 16 18:46:04 mini firewire_ohci: selfID 0: 807f8856, phy 0 [---] S400 gc=63 +0W Lci
Jun 16 18:46:10 mini firewire_ohci: IRQ 00200000 cycle64Seconds

Now plug in a FireWire disk:

Jun 16 18:46:12 mini firewire_ohci: IRQ 00000010 AR_req
Jun 16 18:46:12 mini firewire_ohci: AR evt_bus_reset, generation 5
Jun 16 18:46:12 mini firewire_ohci: IRQ 00010000 selfID
Jun 16 18:46:12 mini firewire_ohci: 2 selfIDs, generation 5, local node ID ffc0
Jun 16 18:46:12 mini firewire_ohci: selfID 0: 807f8896, phy 0 [p--] S400 gc=63 +0W Lci
Jun 16 18:46:12 mini firewire_ohci: selfID 0: 817fc4d4, phy 1 [c--] beta gc=63 -3W L
Jun 16 18:46:17 mini swapper: page allocation failure. order:0, mode:0x20
Jun 16 18:46:17 mini Pid: 0, comm: swapper Not tainted 2.6.26-rc6 #4
Jun 16 18:46:17 mini
Jun 16 18:46:17 mini Call Trace:
Jun 16 18:46:17 mini <IRQ>
Jun 16 18:46:17 mini [<ffffffff8025e925>] __alloc_pages_internal+0x3a8/0x3c1
Jun 16 18:46:17 mini [<ffffffff80278802>] cache_alloc_refill+0x2c1/0x633
Jun 16 18:46:17 mini [<ffffffff802348ea>] lock_timer_base+0x26/0x4b
Jun 16 18:46:17 mini [<ffffffff8041a21f>] _spin_unlock_irqrestore+0x33/0x52
Jun 16 18:46:17 mini [<ffffffffa003bccd>] :firewire_core:fw_node_event+0x37/0x19e
Jun 16 18:46:17 mini [<ffffffffa003a1d7>] :firewire_core:report_found_node+0x0/0x73
Jun 16 18:46:17 mini [<ffffffff80278dfd>] kmem_cache_alloc+0x7c/0xbe
Jun 16 18:46:17 mini [<ffffffffa003bccd>] :firewire_core:fw_node_event+0x37/0x19e
Jun 16 18:46:17 mini [<ffffffffa003994f>] :firewire_core:for_each_fw_node+0x9b/0xf4
Jun 16 18:46:17 mini [<ffffffffa003a181>] :firewire_core:fw_core_handle_bus_reset+0x785/0x7db
Jun 16 18:46:17 mini [<ffffffff8041a21f>] _spin_unlock_irqrestore+0x33/0x52
Jun 16 18:46:17 mini [<ffffffff80230c00>] tasklet_action+0xa5/0x113
Jun 16 18:46:17 mini swapper: page allocation failure. order:0, mode:0x20
Jun 16 18:46:17 mini Pid: 0, comm: swapper Not tainted 2.6.26-rc6 #4
Jun 16 18:46:17 mini
Jun 16 18:46:17 mini 80278802>] c
Jun 16 18:46:17 mini ache_alloc_refill+0x2c1/0x633
Jun 16 18:46:17 mini [<ffffffff802348ea>] lock_timer_base+0x26/0x4b
Jun 16 18:46:17 mini [<ffffffff8041a21f>] _spin_unlock_irqrestore+0x33/0x52
Jun 16 18:46:17 mini [<ffffffffa003bccd>] :firewire_core:fw_node_event+0x37/0x19e
Jun 16 18:46:17 mini [<ffffffffa003a1d7>] :firewire_core:report_found_node+0x0/0x73
Jun 16 18:46:17 mini [<ffffffff80278dfd>] kmem_cache_alloc+0x7c/0xbe
Jun 16 18:46:17 mini [<ffffffffa003bccd>] :firewire_core:fw_node_event+0x37/0x19e
Jun 16 18:46:17 mini [<ffffffffa003994f>] :firewire_core:for_each_fw_node+0x9b/0xf4
Jun 16 18:46:17 mini [<ffffffffa003a181>] :firewire_core:fw_core_handle_bus_reset+0x785/0x7db
Jun 16 18:46:17 mini [<ffffffff8041a21f>] _spin_unlock_irqrestore+0x33/0x52
Jun 16 18:46:17 mini [<ffffffff80230c00>] tasklet_action+0xa5/0x113
Jun 16 18:46:17 mini [<ffffffff80230a94>] __do_softirq+0x49/0xc2
Jun 16 18:46:17 mini [<ffffffff8021ab32>] ack_apic_level+0x12/0xd8
Jun 16 18:46:17 mini [<ffffffff8020c35c>] call_softirq+0x1c/0x28
Jun 16 18:46:17 mini [<ffffffff8020e45b>] do_softirq+0x2c/0x68
Jun 16 18:46:17 mini [<ffffffff802309af>] irq_exit+0x36/0x80
Jun 16 18:46:17 mini [<ffffffff8020e60d>] do_IRQ+0x14c/0x177
Jun 16 18:46:17 mini [<ffffffff8020b661>] ret_from_intr+0x0/0xa
Jun 16 18:46:17 mini <EOI>  [<ffffffff8021b7eb>] hpet_legacy_next_event+0x0/0x34
Jun 16 18:46:17 mini [<ffffffff80227e7d>] cpu_clock+0x7a/0x12e
Jun 16 18:46:17 mini [<ffffffffa004c413>] :processor:acpi_idle_enter_simple+0x187/0x1f0
Jun 16 18:46:17 mini [<ffffffffa004c409>] :processor:acpi_idle_enter_simple+0x17d/0x1f0
Jun 16 18:46:17 mini [<ffffffff803ad7a8>] cpuidle_idle_call+0x7d/0xb5
Jun 16 18:46:17 mini [<ffffffff803ad72b>] cpuidle_idle_call+0x0/0xb5
Jun 16 18:46:17 mini [<ffffffff80209f30>] cpu_idle+0x79/0xb3
Jun 16 18:46:17 mini
Jun 16 18:46:17 mini Mem-info:
Jun 16 18:46:17 mini DMA per-cpu:
Jun 16 18:46:17 mini CPU    0: hi:    0, btch:   1 usd:   0
Jun 16 18:46:17 mini CPU    1: hi:    0, btch:   1 usd:   0
Jun 16 18:46:17 mini DMA32 per-cpu:
Jun 16 18:46:17 mini CPU    0: hi:  186, btch:  31 usd: 131
Jun 16 18:46:17 mini CPU    1: hi:  186, btch:  31 usd: 177
Jun 16 18:46:17 mini Active:9727 inactive:7936 dirty:4 writeback:0 unstable:0
Jun 16 18:46:17 mini free:2465 slab:453665 mapped:4522 pagetables:458 bounce:0
Jun 16 18:46:17 mini DMA free:7896kB min:28kB low:32kB high:40kB active:0kB inactive:0kB present:10024kB pages_scanned:0 all_unreclaimable? no
Jun 16 18:46:17 mini lowmem_reserve[]: 0 1973 1973 1973
Jun 16 18:46:17 mini DMA32 free:1964kB min:5668kB low:7084kB high:8500kB active:38908kB inactive:31744kB present:2020840kB pages_scanned:0 all_unreclaimable? no
Jun 16 18:46:17 mini lowmem_reserve[]: 0 0 0 0
Jun 16 18:46:17 mini DMA: 2*4kB 2*8kB 4*16kB 4*32kB 2*64kB 1*128kB 3*256kB 1*512kB 2*1024kB 0*2048kB 1*4096kB = 7896kB
Jun 16 18:46:17 mini DMA32: 1*4kB 1*8kB 0*16kB 1*32kB 0*64kB 1*128kB 1*256kB 1*512kB 1*1024kB 0*2048kB 0*4096kB = 1964kB
Jun 16 18:46:17 mini 14062 total pagecache pages
Jun 16 18:46:17 mini Swap cache: add 0, delete 0, find 0/0
Jun 16 18:46:17 mini Free swap  = 1048568kB
Jun 16 18:46:17 mini Total swap = 1048568kB
Jun 16 18:46:17 mini 516309 pages of RAM
Jun 16 18:46:17 mini 9449 reserved pages
Jun 16 18:46:18 mini 37251 pages shared
Jun 16 18:46:18 mini 0 pages swap cached

-- 
Stefan Richter
-=====-==--- -==- =----
http://arcgraph.de/sr/



