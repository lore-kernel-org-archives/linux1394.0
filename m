From: Willem Riede <l1394@riede.org>
Subject: sleeping function called from illegal context
Message-ID: <20021214165043.GF3664@linnie.riede.org>
Reply-To: l1394@riede.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 14 08:51:02 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to get the latest version from svn up on linux 2.5.51 on
my dual PIII smp test box. When the modules load I get:

Dec 14 10:48:02 fallguy kernel: ohci1394: $Rev: 675 $ Ben Collins <bcollins@debian.org>
Dec 14 10:48:02 fallguy kernel: ohci1394_0: Unexpected PCI resource length of 1000!
Dec 14 10:48:02 fallguy kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[ffafa000-ffafa7ff] Max Packet=[1024]
Dec 14 10:48:02 fallguy kernel: Debug: sleeping function called from illegal context at include/asm/semaphore.h:119
Dec 14 10:48:02 fallguy kernel: Call Trace:
Dec 14 10:48:02 fallguy kernel:  [<e0948734>] highlevel_host_reset+0x24/0x90 [ieee1394]
Dec 14 10:48:02 fallguy kernel:  [<e094d5fb>] +0x5f/0x15684 [ieee1394]
Dec 14 10:48:02 fallguy kernel:  [<e094592c>] hpsb_selfid_complete+0xac/0x160 [ieee1394]
Dec 14 10:48:02 fallguy kernel:  [<c010d698>] handle_IRQ_event+0x38/0x60
Dec 14 10:48:02 fallguy kernel:  [<c010d8b3>] do_IRQ+0xb3/0x140
Dec 14 10:48:02 fallguy kernel:  [<c010bf88>] common_interrupt+0x18/0x20
Dec 14 10:48:02 fallguy kernel:  [<c01256c4>] do_softirq+0x54/0xd0
Dec 14 10:48:02 fallguy kernel:  [<c01193e5>] smp_apic_timer_interrupt+0xc5/0x120
Dec 14 10:48:03 fallguy kernel:  [<c010c00a>] apic_timer_interrupt+0x1a/0x20
Dec 14 10:48:03 fallguy kernel:  [<c0109450>] kernel_thread_helper+0x0/0x10
Dec 14 10:48:03 fallguy kernel:  [<e094bf40>] nodemgr_host_thread+0x0/0xc0 [ieee1394]
Dec 14 10:48:03 fallguy kernel:  [<e0948658>] highlevel_add_host+0x58/0x80 [ieee1394]
Dec 14 10:48:03 fallguy kernel:  [<e094806f>] hpsb_add_host+0x5f/0x70 [ieee1394]
Dec 14 10:48:03 fallguy kernel:  [<c01cc4ad>] pci_device_probe+0x5d/0x70
Dec 14 10:48:03 fallguy kernel:  [<c01db013>] bus_match+0x43/0x80
Dec 14 10:48:03 fallguy kernel:  [<c01db131>] driver_attach+0x61/0x80
Dec 14 10:48:03 fallguy kernel:  [<c01db46e>] bus_add_driver+0xae/0xd0
Dec 14 10:48:03 fallguy kernel:  [<c01cc5ed>] pci_register_driver+0x4d/0x60
Dec 14 10:48:03 fallguy kernel:  [<c0133f6a>] sys_init_module+0x1ba/0x1d0
Dec 14 10:48:03 fallguy kernel:  [<c010b643>] syscall_call+0x7/0xb
Dec 14 10:48:03 fallguy kernel: 
Dec 14 10:48:04 fallguy kernel: ieee1394: Host is IRM but not root, resetting

Here highlevel_host_reset gets called from IRQ context, yet it contains:

        down(&hl_drivers_lock);
        list_for_each(entry, &hl_drivers) {
                hl = list_entry(entry, struct hpsb_highlevel, hl_list);

                if (hl->op->host_reset)
                        hl->op->host_reset(host);
        }
        up(&hl_drivers_lock);

which can sleep, which is not a good idea for an interrupt.

Any ideas why this is happening to me and what to do about it?

Thanks, Willem Riede.

FYI, my ieee1394 card is:

00:10.0 FireWire (IEEE 1394): NEC Corporation: Unknown device 00ce (rev 01) (prog-if 10 [OHCI])
        Subsystem: NEC Corporation: Unknown device 00ce
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV+ VGASnoop- ParErr- Stepping- SERR+ FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64, cache line size 08
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at ffafa000 (32-bit, non-prefetchable) [size=4K]
        Capabilities: [60] Power Management version 2
                Flags: PMEClk- DSI- D1- D2+ AuxCurrent=0mA PME(D0-,D1-,D2+,D3hot+,D3cold-)
                Status: D0 PME-Enable- DSel=0 DScale=0 PME-

There is currently no device attached to the card.



