Subject: Re: Fw: [PROBLEM] 2.6.1-mm4 ohci1394 oops
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040116152441.5c73a6e7.akpm@osdl.org>
References: <20040116152441.5c73a6e7.akpm@osdl.org>
Message-Id: <1074296690.11355.4.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 15:43:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

With my setup (kernel 2.6.1-mm4) ohci1394 does not oops but devices are
not seen at all.

ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[20] 
MMIO=[feaff800-feafffff]  Max Packet=[2048]
ohci1394: fw-host1: OHCI-1394 1.1 (PCI): IRQ=[20] 
MMIO=[feaff000-feaff7ff]  Max Packet=[2048]

[root@paragon devices]# ls -l /sys/bus/ieee1394/devices/
total 0
lrwxrwxrwx    1 root     root           62 Jan 17 00:29 fw-host0 ->
../../../devices/pci0000:00/0000:00:1e.0/0000:02:03.0/fw-host0
lrwxrwxrwx    1 root     root           62 Jan 17 00:29 fw-host1 ->
../../../devices/pci0000:00/0000:00:1e.0/0000:02:0b.2/fw-host1
[root@paragon devices]#

Definitely something wrong here. I have two devices active. Unplugging
cables doesn't seem to result in a proper reset normally expected.

Jurgen


On Sat, 2004-01-17 at 00:24, Andrew Morton wrote:
> fyi...  Looks like addr_space_lock went bad, but I cannot spot
> the problem.
> 
> Begin forwarded message:
> 
> Date: Sat, 17 Jan 2004 01:42:50 +1100
> From: Srihari Vijayaraghavan <harisri@bigpond.com>
> To: linux-kernel@vger.kernel.org
> Subject: [PROBLEM] 2.6.1-mm4 ohci1394 oops
> 
> 
> When I do "modprobe ohci1394" (captured using Serial Console):
> 
> ohci1394: $Rev: 1097 $ Ben Collins <bcollins@debian.org>
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e3006000-e30067ff]  
> Max Packet=[4096]
> NMI Watchdog detected LOCKUP on CPU0, registers:
> CPU 0
> Pid: 136, comm: modprobe Not tainted
> RIP: 0010:[<ffffffffa003a21e>] 
> <ffffffffa003a21e>{:ieee1394:hpsb_register_addrspace+254}
> RSP: 0018:000001003ea75a98  EFLAGS: 00000087
> RAX: 000001003ee06070 RBX: 0000fffff0000400 RCX: 000001003e643540
> RDX: 000001003ee06070 RSI: 000001003e643550 RDI: 000001003ffef200
> RBP: 0000fffff0000000 R08: 0000fffff0000400 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000000 R12: ffffffffa004aa60
> R13: 000001003ee04000 R14: 0000000000000000 R15: ffffffffa004a9a0
> FS:  00000000005144a0(0000) GS:ffffffff80363bc0(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
> CR2: 0000002a95577000 CR3: 0000000000101000 CR4: 00000000000006a0
> Process modprobe (pid: 136, stackpage=1003fd0ea70)
> Stack: 0000000000000202 000001003ee04000 000001003ee04000 0000000000000000
>        000001003ea75b78 000001003ea75bc8 000001003ee04000 ffffffffa003aaf2
>        000001003ee06080 000001003ee061e8
> Call Trace:<ffffffffa003aaf2>{:ieee1394:add_host+50} 
> <ffffffffa0039fbe>{:ieee1394:highlevel_add_host+62}
>        <ffffffffa0039509>{:ieee1394:hpsb_add_host+9} 
> <ffffffffa0056aab>{:ohci1394:ohci1394_pci_probe+2731}
>        <ffffffffa0037270>{:ieee1394:hpsb_bus_reset+0} 
> <ffffffff801ba434>{pci_device_probe+116}
>        <ffffffff801f5fd7>{bus_match+71} <ffffffff801f61c6>{driver_attach+70}
>        <ffffffff801f628e>{bus_add_driver+126} 
> <ffffffff801f6742>{driver_register+50}
>        <ffffffff801ba4de>{pci_register_driver+62} 
> <ffffffffa0056add>{:ohci1394:ohci1394_init+13}
>        <ffffffff80145f39>{sys_init_module+5449} 
> <ffffffff8017aa4b>{d_splice_alias+187}
>        <ffffffff8019f757>{ext3_lookup+167} <ffffffff801718f2>{do_lookup+322}
>        <ffffffff8010eaf4>{system_call+124}
> 
> Code: 48 39 68 38 48 89 c2 76 ee ff 34 24 9d 45 85 f6 75 08 48 89
> console shuts up ...
> 
> It was fine until 2.6.1-mm3 (and in mainline too).
> 
> Hardware:
> Athlon 64 3200+
> Gigabyte K8VNXP
> VIA K8T800
> 00:14.0 FireWire (IEEE 1394): Texas Instruments: Unknown device 8025 (rev 01) 
> (prog-if 10 [OHCI])
>         Subsystem: Giga-byte Technology: Unknown device 1000
>         Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- 
> Stepping- SERR- FastB2B-
>         Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- 
> <TAbort- <MAbort- >SERR- <PERR-
>         Latency: 32 (750ns min, 1000ns max), cache line size 08
>         Interrupt: pin A routed to IRQ 11
>         Region 0: Memory at e3006000 (32-bit, non-prefetchable) [size=2K]
>         Region 1: Memory at e3000000 (32-bit, non-prefetchable) [size=16K]
>         Capabilities: [44] Power Management version 2
>                 Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA 
> PME(D0+,D1+,D2+,D3hot+,D3cold-)
>                 Status: D0 PME-Enable- DSel=0 DScale=0 PME+
> 
> Feel free to ask for more information. Please cc me in replies.
> 
> Thanks
> Hari
> harisri@bigpond.com
> 
> -
> To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
> Please read the FAQ at  http://www.tux.org/lkml/
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by EclipseCon 2004
> Premiere Conference on Open Tools Development and Integration
> See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> http://www.eclipsecon.org/osdn
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




