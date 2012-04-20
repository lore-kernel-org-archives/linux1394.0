Date: Fri, 20 Apr 2012 21:38:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120420213847.473d651c@stein>
In-Reply-To: <4F917B77.9000107@canonical.com>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On Apr 20 Ayan George wrote:
> On 04/18/2012 05:38 AM, Anael wrote:
> > Le 17/04/2012 23:55, Stefan Richter a =C3=A9crit :
> >> On Apr 17 Ayan George wrote:
> >>> What is a preferred way to gather and submit debugging messages?
> >>>
>=20
> I've attached the logs of my sessions.  The filenames describe the
> circumstances: One is a session where the firewire module was loaded
> while the drive is connected which seems to work.  The other log shows
> the module failing altogether when being loaded without a device connecte=
d.
>=20
> -ayan

Thank you very much.

> [ohci-with-drive-connected.txt  text/plain (213723 bytes)]=20
>=20
> [ohci-without-drive-connected.txt  text/plain (377 bytes)]=20

Well, that's quite a lot to send to all mailingslist subscribers.
For them, I am quoting your ohci-without-drive-connected.txt fully:

> [ 1530.837701] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, lo=
w) -> IRQ 19
> [ 1530.839357] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [ 1532.010316] firewire_ohci 0000:0c:00.0: SClk is off, cannot write regi=
ster 0x0f0
> [ 1532.011994] firewire_ohci 0000:0c:00.0: PCI INT A disabled
> [ 1532.013591] firewire_ohci: probe of 0000:0c:00.0 failed with error -11

Register 0x0f0 is OHCI1394_IsochronousCycleTimer.  This is interesting, it
is not the first SClk-domain register that ohci_enable() attempts to use:

	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);

	if (ohci->quirks & QUIRK_TI_SLLZ059) {
		ret =3D probe_tsb41ba3d(ohci);
		[...]
	}

	reg_write(ohci, OHCI1394_HCControlClear,
		  OHCI1394_HCControl_noByteSwapData);

	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
	ret =3D reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
				  OHCI1394_LinkControl_cycleTimerEnable |
				  OHCI1394_LinkControl_cycleMaster);
	if (ret < 0)
		return ret;

	reg_write(ohci, OHCI1394_ATRetries, [...]);

	seconds =3D lower_32_bits(get_seconds());
	ohci->bus_time =3D seconds & ~0x3f;
	ret =3D reg_write_sclk_wait(ohci, OHCI1394_IsochronousCycleTimer,
				  seconds << 25);
	if (ret < 0)
		return ret;

LinkControlSet works, but IsochronousCycleTimer doesn't.  Perhaps we
should make this latter failure non-fatal.  It's not nice if the bus
time will be off, but (a) if the local node never actually becomes
cycle master or (b) if only protocols are used which don't a cycle
master --- such as SBP-2 like you are using, or IP-over-1394 ---, then
this failure won't matter.

After the IsochronousCycleTimer access, more SClk-domain register
accesses follow.  Perhaps we are lucky and they will work like
LinkControlSet did.  I will write another patch.

Perhaps the O2Micro controller has a bug regarding cycle timer if its
physical layer port is not connected to another node.  However, on
April 12 you wrote:
>>> Before the patch, the controller would work (recognize a newly connected
>>> firewire drive) 100% of the time if the module is loaded while the drive
>>> was connected -- without any quirks.
>>>=20
>>> Still, with the original code, if the module is loaded without the drive
>>> plugged in, the module would only detect the device a small fraction of
>>> the time and I could not find a pattern.

So somehow the effects of this bug are not just limited to this timer.

Back to your current report.  Below is the first portion of
ohci-with-drive-connected.txt.  The log first shows an initialization
failure.  (I assume the FireWire disk was not connected during boot.)=20
But at timestamp 872.768693, the driver was loaded successfully with disk
connected.  This means that power reset is not necessary to bring the
controller to reason; soft reset and external node are sufficient.

Now we need to figure out a way to get the controller reliably started
when nothing is attached.

> [    0.000000] Initializing cgroup subsys cpuset
> [    0.000000] Initializing cgroup subsys cpu
> [    0.000000] Linux version 3.2.0-23-generic (root@tangerine) (gcc vers=
ion 4.6.3 (Ubuntu/Linaro 4.6.3-1ubuntu5) ) #36~o2micro1 SMP Wed Apr 18 01:0=
0:57 UTC 2012 (Ubuntu 3.2.0-23.36~o2micro1-generic 3.2.14)
> [    0.000000] Command line: BOOT_IMAGE=3D/boot/vmlinuz-3.2.0-23-generic =
root=3DUUID=3De5c3589d-204f-44d5-a4fd-cd2ace0ec927 ro quiet splash vt.hando=
ff=3D7
> [    0.000000] KERNEL supported cpus:
> [    0.000000]   Intel GenuineIntel
> [    0.000000]   AMD AuthenticAMD
> [    0.000000]   Centaur CentaurHauls
> [    0.000000] BIOS-provided physical RAM map:
> [    0.000000]  BIOS-e820: 0000000000000000 - 0000000000090800 (usable)
> [    0.000000]  BIOS-e820: 0000000000090800 - 00000000000a0000 (reserved)
> [    0.000000]  BIOS-e820: 00000000000e0000 - 0000000000100000 (reserved)
> [    0.000000]  BIOS-e820: 0000000000100000 - 0000000020000000 (usable)
> [    0.000000]  BIOS-e820: 0000000020000000 - 0000000020200000 (reserved)
> [    0.000000]  BIOS-e820: 0000000020200000 - 0000000040004000 (usable)
> [    0.000000]  BIOS-e820: 0000000040004000 - 0000000040005000 (reserved)
> [    0.000000]  BIOS-e820: 0000000040005000 - 0000000077a0b000 (usable)
> [    0.000000]  BIOS-e820: 0000000077a0b000 - 0000000077a10000 (reserved)
> [    0.000000]  BIOS-e820: 0000000077a10000 - 0000000077a13000 (usable)
> [    0.000000]  BIOS-e820: 0000000077a13000 - 0000000078039000 (reserved)
> [    0.000000]  BIOS-e820: 0000000078039000 - 000000007827a000 (ACPI NVS)
> [    0.000000]  BIOS-e820: 000000007827a000 - 0000000078289000 (ACPI data)
> [    0.000000]  BIOS-e820: 0000000078289000 - 00000000782b9000 (ACPI NVS)
> [    0.000000]  BIOS-e820: 00000000782b9000 - 00000000782be000 (ACPI data)
> [    0.000000]  BIOS-e820: 00000000782be000 - 0000000078301000 (ACPI NVS)
> [    0.000000]  BIOS-e820: 0000000078301000 - 0000000078b26000 (usable)
> [    0.000000]  BIOS-e820: 0000000078b26000 - 0000000078ff0000 (reserved)
> [    0.000000]  BIOS-e820: 0000000078ff0000 - 0000000079000000 (usable)
> [    0.000000]  BIOS-e820: 0000000079800000 - 000000007da00000 (reserved)
> [    0.000000]  BIOS-e820: 00000000f8000000 - 00000000fc000000 (reserved)
> [    0.000000]  BIOS-e820: 00000000fec00000 - 00000000fec01000 (reserved)
> [    0.000000]  BIOS-e820: 00000000fed00000 - 00000000fed04000 (reserved)
> [    0.000000]  BIOS-e820: 00000000fed1c000 - 00000000fed20000 (reserved)
> [    0.000000]  BIOS-e820: 00000000fee00000 - 00000000fee01000 (reserved)
> [    0.000000]  BIOS-e820: 00000000ff000000 - 0000000100000000 (reserved)
> [    0.000000]  BIOS-e820: 0000000100000000 - 0000000100600000 (usable)
> [    0.000000] NX (Execute Disable) protection: active
> [    0.000000] DMI 2.7 present.
> [    0.000000] DMI: Dell Inc. Precision M4700/0DK7DT, BIOS X28 03/29/2012
> [    0.000000] e820 update range: 0000000000000000 - 0000000000010000 (us=
able) =3D=3D> (reserved)
> [    0.000000] e820 remove range: 00000000000a0000 - 0000000000100000 (us=
able)
> [    0.000000] No AGP bridge found
> [    0.000000] last_pfn =3D 0x100600 max_arch_pfn =3D 0x400000000
> [    0.000000] MTRR default type: uncachable
> [    0.000000] MTRR fixed ranges enabled:
> [    0.000000]   00000-9FFFF write-back
> [    0.000000]   A0000-BFFFF uncachable
> [    0.000000]   C0000-DBFFF write-protect
> [    0.000000]   DC000-E7FFF uncachable
> [    0.000000]   E8000-FFFFF write-protect
> [    0.000000] MTRR variable ranges enabled:
> [    0.000000]   0 base 000000000 mask F00000000 write-back
> [    0.000000]   1 base 100000000 mask FFFC00000 write-back
> [    0.000000]   2 base 100400000 mask FFFE00000 write-back
> [    0.000000]   3 base 080000000 mask F80000000 uncachable
> [    0.000000]   4 base 07C000000 mask FFC000000 uncachable
> [    0.000000]   5 base 07A000000 mask FFE000000 uncachable
> [    0.000000]   6 base 079800000 mask FFF800000 uncachable
> [    0.000000]   7 disabled
> [    0.000000]   8 disabled
> [    0.000000]   9 disabled
> [    0.000000] x86 PAT enabled: cpu 0, old 0x7040600070406, new 0x7010600=
070106
> [    0.000000] original variable MTRRs
> [    0.000000] reg 0, base: 0GB, range: 4GB, type WB
> [    0.000000] reg 1, base: 4GB, range: 4MB, type WB
> [    0.000000] reg 2, base: 4100MB, range: 2MB, type WB
> [    0.000000] reg 3, base: 2GB, range: 2GB, type UC
> [    0.000000] reg 4, base: 1984MB, range: 64MB, type UC
> [    0.000000] reg 5, base: 1952MB, range: 32MB, type UC
> [    0.000000] reg 6, base: 1944MB, range: 8MB, type UC
> [    0.000000] total RAM covered: 1950M
> [    0.000000] Found optimal setting for mtrr clean up
> [    0.000000]  gran_size: 64K 	chunk_size: 128M 	num_reg: 6  	lose cover=
 RAM: 0G
> [    0.000000] New variable MTRRs
> [    0.000000] reg 0, base: 0GB, range: 2GB, type WB
> [    0.000000] reg 1, base: 1944MB, range: 8MB, type UC
> [    0.000000] reg 2, base: 1952MB, range: 32MB, type UC
> [    0.000000] reg 3, base: 1984MB, range: 64MB, type UC
> [    0.000000] reg 4, base: 4GB, range: 4MB, type WB
> [    0.000000] reg 5, base: 4100MB, range: 2MB, type WB
> [    0.000000] e820 update range: 0000000079800000 - 0000000100000000 (us=
able) =3D=3D> (reserved)
> [    0.000000] last_pfn =3D 0x79000 max_arch_pfn =3D 0x400000000
> [    0.000000] found SMP MP-table at [ffff8800000fced0] fced0
> [    0.000000] initial memory mapped : 0 - 20000000
> [    0.000000] Base memory trampoline at [ffff88000008b000] 8b000 size 20=
480
> [    0.000000] init_memory_mapping: 0000000000000000-0000000079000000
> [    0.000000]  0000000000 - 0079000000 page 2M
> [    0.000000] kernel direct mapping tables up to 79000000 @ 1fffd000-200=
00000
> [    0.000000] init_memory_mapping: 0000000100000000-0000000100600000
> [    0.000000]  0100000000 - 0100600000 page 2M
> [    0.000000] kernel direct mapping tables up to 100600000 @ 78ffa000-79=
000000
> [    0.000000] RAMDISK: 357ea000 - 36bed000
> [    0.000000] ACPI: RSDP 00000000000f0450 00024 (v02 DELL  )
> [    0.000000] ACPI: XSDT 000000007827a080 0007C (v01 DELL    CBX3    010=
72009 AMI  00010013)
> [    0.000000] ACPI: FACP 00000000782848a0 000F4 (v04 DELL    CBX3    010=
72009 AMI  00010013)
> [    0.000000] ACPI: DSDT 000000007827a188 0A718 (v02 DELL    CBX3    000=
00118 INTL 20091112)
> [    0.000000] ACPI: FACS 00000000782b7f80 00040
> [    0.000000] ACPI: APIC 0000000078284998 00092 (v03 DELL    CBX3    010=
72009 AMI  00010013)
> [    0.000000] ACPI: MCFG 0000000078284a30 0003C (v01 DELL    CBX3    010=
72009 MSFT 00000097)
> [    0.000000] ACPI: HPET 0000000078284a70 00038 (v01 DELL    CBX3    010=
72009 AMI. 00000005)
> [    0.000000] ACPI: SSDT 0000000078284aa8 00415 (v01 SataRe SataTabl 000=
01000 INTL 20091112)
> [    0.000000] ACPI: SSDT 0000000078284ec0 009B9 (v01  PmRef  Cpu0Ist 000=
03000 INTL 20051117)
> [    0.000000] ACPI: SSDT 0000000078285880 00A92 (v01  PmRef    CpuPm 000=
03000 INTL 20051117)
> [    0.000000] ACPI: DMAR 0000000078286318 000B8 (v01 INTEL      SNB  000=
00001 INTL 00000001)
> [    0.000000] ACPI: ASF! 00000000782863d0 000A5 (v32 INTEL       HCG 000=
00001 TFSM 000F4240)
> [    0.000000] ACPI: SLIC 0000000078286478 00176 (v03 DELL    CBX3    010=
72009 MSFT 00010013)
> [    0.000000] ACPI: SSDT 00000000782865f0 01AC2 (v01 NvdRef  NvdTabl 000=
01000 INTL 20091112)
> [    0.000000] ACPI: Local APIC address 0xfee00000
> [    0.000000] No NUMA configuration found
> [    0.000000] Faking a node at 0000000000000000-0000000100600000
> [    0.000000] Initmem setup node 0 0000000000000000-0000000100600000
> [    0.000000]   NODE_DATA [00000001005fb000 - 00000001005fffff]
> [    0.000000]  [ffffea0000000000-ffffea00041fffff] PMD -> [ffff880075800=
000-ffff8800779fffff] on node 0
> [    0.000000] Zone PFN ranges:
> [    0.000000]   DMA      0x00000010 -> 0x00001000
> [    0.000000]   DMA32    0x00001000 -> 0x00100000
> [    0.000000]   Normal   0x00100000 -> 0x00100600
> [    0.000000] Movable zone start PFN for each node
> [    0.000000] early_node_map[8] active PFN ranges
> [    0.000000]     0: 0x00000010 -> 0x00000090
> [    0.000000]     0: 0x00000100 -> 0x00020000
> [    0.000000]     0: 0x00020200 -> 0x00040004
> [    0.000000]     0: 0x00040005 -> 0x00077a0b
> [    0.000000]     0: 0x00077a10 -> 0x00077a13
> [    0.000000]     0: 0x00078301 -> 0x00078b26
> [    0.000000]     0: 0x00078ff0 -> 0x00079000
> [    0.000000]     0: 0x00100000 -> 0x00100600
> [    0.000000] On node 0 totalpages: 492994
> [    0.000000]   DMA zone: 64 pages used for memmap
> [    0.000000]   DMA zone: 5 pages reserved
> [    0.000000]   DMA zone: 3899 pages, LIFO batch:0
> [    0.000000]   DMA32 zone: 16320 pages used for memmap
> [    0.000000]   DMA32 zone: 471170 pages, LIFO batch:31
> [    0.000000]   Normal zone: 24 pages used for memmap
> [    0.000000]   Normal zone: 1512 pages, LIFO batch:0
> [    0.000000] ACPI: PM-Timer IO Port: 0x408
> [    0.000000] ACPI: Local APIC address 0xfee00000
> [    0.000000] ACPI: LAPIC (acpi_id[0x01] lapic_id[0x00] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x02] lapic_id[0x02] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x03] lapic_id[0x04] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x04] lapic_id[0x06] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x05] lapic_id[0x01] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x06] lapic_id[0x03] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x07] lapic_id[0x05] enabled)
> [    0.000000] ACPI: LAPIC (acpi_id[0x08] lapic_id[0x07] enabled)
> [    0.000000] ACPI: LAPIC_NMI (acpi_id[0xff] high edge lint[0x1])
> [    0.000000] ACPI: IOAPIC (id[0x02] address[0xfec00000] gsi_base[0])
> [    0.000000] IOAPIC[0]: apic_id 2, version 32, address 0xfec00000, GSI =
0-23
> [    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
> [    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
> [    0.000000] ACPI: IRQ0 used by override.
> [    0.000000] ACPI: IRQ2 used by override.
> [    0.000000] ACPI: IRQ9 used by override.
> [    0.000000] Using ACPI (MADT) for SMP configuration information
> [    0.000000] ACPI: HPET id: 0x8086a701 base: 0xfed00000
> [    0.000000] SMP: Allowing 8 CPUs, 0 hotplug CPUs
> [    0.000000] nr_irqs_gsi: 40
> [    0.000000] PM: Registered nosave memory: 0000000000090000 - 000000000=
0091000
> [    0.000000] PM: Registered nosave memory: 0000000000091000 - 000000000=
00a0000
> [    0.000000] PM: Registered nosave memory: 00000000000a0000 - 000000000=
00e0000
> [    0.000000] PM: Registered nosave memory: 00000000000e0000 - 000000000=
0100000
> [    0.000000] PM: Registered nosave memory: 0000000020000000 - 000000002=
0200000
> [    0.000000] PM: Registered nosave memory: 0000000040004000 - 000000004=
0005000
> [    0.000000] PM: Registered nosave memory: 0000000077a0b000 - 000000007=
7a10000
> [    0.000000] PM: Registered nosave memory: 0000000077a13000 - 000000007=
8039000
> [    0.000000] PM: Registered nosave memory: 0000000078039000 - 000000007=
827a000
> [    0.000000] PM: Registered nosave memory: 000000007827a000 - 000000007=
8289000
> [    0.000000] PM: Registered nosave memory: 0000000078289000 - 000000007=
82b9000
> [    0.000000] PM: Registered nosave memory: 00000000782b9000 - 000000007=
82be000
> [    0.000000] PM: Registered nosave memory: 00000000782be000 - 000000007=
8301000
> [    0.000000] PM: Registered nosave memory: 0000000078b26000 - 000000007=
8ff0000
> [    0.000000] PM: Registered nosave memory: 0000000079000000 - 000000007=
9800000
> [    0.000000] PM: Registered nosave memory: 0000000079800000 - 000000007=
da00000
> [    0.000000] PM: Registered nosave memory: 000000007da00000 - 00000000f=
8000000
> [    0.000000] PM: Registered nosave memory: 00000000f8000000 - 00000000f=
c000000
> [    0.000000] PM: Registered nosave memory: 00000000fc000000 - 00000000f=
ec00000
> [    0.000000] PM: Registered nosave memory: 00000000fec00000 - 00000000f=
ec01000
> [    0.000000] PM: Registered nosave memory: 00000000fec01000 - 00000000f=
ed00000
> [    0.000000] PM: Registered nosave memory: 00000000fed00000 - 00000000f=
ed04000
> [    0.000000] PM: Registered nosave memory: 00000000fed04000 - 00000000f=
ed1c000
> [    0.000000] PM: Registered nosave memory: 00000000fed1c000 - 00000000f=
ed20000
> [    0.000000] PM: Registered nosave memory: 00000000fed20000 - 00000000f=
ee00000
> [    0.000000] PM: Registered nosave memory: 00000000fee00000 - 00000000f=
ee01000
> [    0.000000] PM: Registered nosave memory: 00000000fee01000 - 00000000f=
f000000
> [    0.000000] PM: Registered nosave memory: 00000000ff000000 - 000000010=
0000000
> [    0.000000] Allocating PCI resources starting at 7da00000 (gap: 7da000=
00:7a600000)
> [    0.000000] Booting paravirtualized kernel on bare hardware
> [    0.000000] setup_percpu: NR_CPUS:256 nr_cpumask_bits:256 nr_cpu_ids:8=
 nr_node_ids:1
> [    0.000000] PERCPU: Embedded 28 pages/cpu @ffff880100200000 s83072 r81=
92 d23424 u262144
> [    0.000000] pcpu-alloc: s83072 r8192 d23424 u262144 alloc=3D1*2097152
> [    0.000000] pcpu-alloc: [0] 0 1 2 3 4 5 6 7=20
> [    0.000000] Built 1 zonelists in Node order, mobility grouping on.  To=
tal pages: 476581
> [    0.000000] Policy zone: Normal
> [    0.000000] Kernel command line: BOOT_IMAGE=3D/boot/vmlinuz-3.2.0-23-g=
eneric root=3DUUID=3De5c3589d-204f-44d5-a4fd-cd2ace0ec927 ro quiet splash v=
t.handoff=3D7
> [    0.000000] PID hash table entries: 4096 (order: 3, 32768 bytes)
> [    0.000000] xsave/xrstor: enabled xstate_bv 0x7, cntxt size 0x340
> [    0.000000] Checking aperture...
> [    0.000000] No AGP bridge found
> [    0.000000] Calgary: detecting Calgary via BIOS EBDA area
> [    0.000000] Calgary: Unable to locate Rio Grande table in EBDA - baili=
ng!
> [    0.000000] Memory: 1833892k/4200448k available (6566k kernel code, 22=
28472k absent, 138084k reserved, 6637k data, 920k init)
> [    0.000000] SLUB: Genslabs=3D15, HWalign=3D64, Order=3D0-3, MinObjects=
=3D0, CPUs=3D8, Nodes=3D1
> [    0.000000] Hierarchical RCU implementation.
> [    0.000000] 	RCU dyntick-idle grace-period acceleration is enabled.
> [    0.000000] NR_IRQS:16640 nr_irqs:744 16
> [    0.000000] Extended CMOS year: 2000
> [    0.000000] vt handoff: transparent VT on vt#7
> [    0.000000] Console: colour VGA+ 80x25
> [    0.000000] console [tty0] enabled
> [    0.000000] allocated 17825792 bytes of page_cgroup
> [    0.000000] please try 'cgroup_disable=3Dmemory' option if you don't w=
ant memory cgroups
> [    0.000000] hpet clockevent registered
> [    0.000000] Fast TSC calibration using PIT
> [    0.004000] Detected 2691.270 MHz processor.
> [    0.000002] Calibrating delay loop (skipped), value calculated using t=
imer frequency.. 5382.54 BogoMIPS (lpj=3D10765080)
> [    0.000005] pid_max: default: 32768 minimum: 301
> [    0.000026] Security Framework initialized
> [    0.000037] AppArmor: AppArmor initialized
> [    0.000038] Yama: becoming mindful.
> [    0.000239] Dentry cache hash table entries: 262144 (order: 9, 2097152=
 bytes)
> [    0.000796] Inode-cache hash table entries: 131072 (order: 8, 1048576 =
bytes)
> [    0.001048] Mount-cache hash table entries: 256
> [    0.001148] Initializing cgroup subsys cpuacct
> [    0.001151] Initializing cgroup subsys memory
> [    0.001158] Initializing cgroup subsys devices
> [    0.001159] Initializing cgroup subsys freezer
> [    0.001161] Initializing cgroup subsys blkio
> [    0.001165] Initializing cgroup subsys perf_event
> [    0.001189] CPU: Physical Processor ID: 0
> [    0.001190] CPU: Processor Core ID: 0
> [    0.001194] ENERGY_PERF_BIAS: Set to 'normal', was 'performance'
> [    0.001195] ENERGY_PERF_BIAS: View and update with x86_energy_perf_pol=
icy(8)
> [    0.001524] mce: CPU supports 9 MCE banks
> [    0.001533] CPU0: Thermal monitoring handled by SMI
> [    0.001540] using mwait in idle threads.
> [    0.003337] ACPI: Core revision 20110623
> [    0.012654] ftrace: allocating 27049 entries in 107 pages
> [    0.020409] DMAR: Host address width 36
> [    0.020411] DMAR: DRHD base: 0x000000fed90000 flags: 0x0
> [    0.020418] IOMMU 0: reg_base_addr fed90000 ver 1:0 cap c0000020e60262=
 ecap f0101a
> [    0.020420] DMAR: DRHD base: 0x000000fed91000 flags: 0x1
> [    0.020424] IOMMU 1: reg_base_addr fed91000 ver 1:0 cap c9008020660262=
 ecap f0105a
> [    0.020426] DMAR: RMRR base: 0x00000077fb9000 end: 0x00000077fd7fff
> [    0.020427] DMAR: RMRR base: 0x00000079800000 end: 0x0000007d9fffff
> [    0.020500] IOAPIC id 2 under DRHD base  0xfed91000 IOMMU 1
> [    0.020501] HPET id 0 under DRHD base 0xfed91000
> [    0.020721] Enabled IRQ remapping in x2apic mode
> [    0.020722] Enabling x2apic
> [    0.020723] Enabled x2apic
> [    0.020731] Switched APIC routing to cluster x2apic.
> [    0.021182] ..TIMER: vector=3D0x30 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=
=3D-1
> [    0.060815] CPU0: Intel(R) Core(TM) i7-3820QM CPU @ 2.70GHz stepping 09
> [    0.164798] Performance Events: PEBS fmt1+, generic architected perfmo=
n, Intel PMU driver.
> [    0.164803] ... version:                3
> [    0.164804] ... bit width:              48
> [    0.164805] ... generic registers:      4
> [    0.164806] ... value mask:             0000ffffffffffff
> [    0.164807] ... max period:             000000007fffffff
> [    0.164808] ... fixed-purpose events:   3
> [    0.164809] ... event mask:             000000070000000f
> [    0.164966] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.165036] Booting Node   0, Processors  #1
> [    0.165038] smpboot cpu 1: start_ip =3D 8b000
> [    0.253036] CPU1: Thermal monitoring handled by SMI
> [    0.273074] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.273144]  #2
> [    0.273145] smpboot cpu 2: start_ip =3D 8b000
> [    0.360904] CPU2: Thermal monitoring handled by SMI
> [    0.380965] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.381029]  #3
> [    0.381031] smpboot cpu 3: start_ip =3D 8b000
> [    0.468766] CPU3: Thermal monitoring handled by SMI
> [    0.488851] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.488916]  #4
> [    0.488917] smpboot cpu 4: start_ip =3D 8b000
> [    0.576607] CPU4: Thermal monitoring handled by SMI
> [    0.596630] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.596707]  #5
> [    0.596709] smpboot cpu 5: start_ip =3D 8b000
> [    0.684459] CPU5: Thermal monitoring handled by SMI
> [    0.704528] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.704596]  #6
> [    0.704597] smpboot cpu 6: start_ip =3D 8b000
> [    0.792327] CPU6: Thermal monitoring handled by SMI
> [    0.812419] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.812482]  #7 Ok.
> [    0.812483] smpboot cpu 7: start_ip =3D 8b000
> [    0.900189] CPU7: Thermal monitoring handled by SMI
> [    0.920205] NMI watchdog enabled, takes one hw-pmu counter.
> [    0.920229] Brought up 8 CPUs
> [    0.920231] Total of 8 processors activated (43058.85 BogoMIPS).
> [    0.928981] devtmpfs: initialized
> [    0.929508] EVM: security.selinux
> [    0.929509] EVM: security.SMACK64
> [    0.929510] EVM: security.capability
> [    0.929528] PM: Registering ACPI NVS region at 78039000 (2363392 bytes)
> [    0.929557] PM: Registering ACPI NVS region at 78289000 (196608 bytes)
> [    0.929562] PM: Registering ACPI NVS region at 782be000 (274432 bytes)
> [    0.930182] print_constraints: dummy:=20
> [    0.930213] RTC time: 18:41:17, date: 04/19/12
> [    0.930237] NET: Registered protocol family 16
> [    0.930315] ACPI: bus type pci registered
> [    0.930316] Trying to unpack rootfs image as initramfs...
> [    0.930363] PCI: MMCONFIG for domain 0000 [bus 00-3f] at [mem 0xf80000=
00-0xfbffffff] (base 0xf8000000)
> [    0.930365] PCI: MMCONFIG at [mem 0xf8000000-0xfbffffff] reserved in E=
820
> [    0.945171] PCI: Using configuration type 1 for base access
> [    0.945179] dmi type 0xB1 record - unknown flag
> [    0.945787] bio: create slab <bio-0> at 0
> [    0.945844] ACPI: Added _OSI(Module Device)
> [    0.945846] ACPI: Added _OSI(Processor Device)
> [    0.945847] ACPI: Added _OSI(3.0 _SCP Extensions)
> [    0.945850] ACPI: Added _OSI(Processor Aggregator Device)
> [    0.947262] ACPI: EC: Look up EC in DSDT
> [    0.948665] ACPI: Executed 1 blocks of module-level executable AML code
> [    1.215538] [Firmware Bug]: ACPI: BIOS _OSI(Linux) query ignored
> [    1.223717] Freeing initrd memory: 20492k freed
> [    1.343594] ACPI: SSDT 0000000077fe0598 00523 (v01  PmRef  Cpu0Cst 000=
03001 INTL 20051117)
> [    1.343954] ACPI: Dynamic OEM Table Load:
> [    1.343956] ACPI: SSDT           (null) 00523 (v01  PmRef  Cpu0Cst 000=
03001 INTL 20051117)
> [    1.363402] ACPI: SSDT 0000000077fe1a98 00303 (v01  PmRef    ApIst 000=
03000 INTL 20051117)
> [    1.363781] ACPI: Dynamic OEM Table Load:
> [    1.363783] ACPI: SSDT           (null) 00303 (v01  PmRef    ApIst 000=
03000 INTL 20051117)
> [    1.375285] ACPI: SSDT 0000000077fe7c18 00119 (v01  PmRef    ApCst 000=
03000 INTL 20051117)
> [    1.375640] ACPI: Dynamic OEM Table Load:
> [    1.375641] ACPI: SSDT           (null) 00119 (v01  PmRef    ApCst 000=
03000 INTL 20051117)
> [    1.495093] ACPI: Interpreter enabled
> [    1.495097] ACPI: (supports S0 S3 S4 S5)
> [    1.495116] ACPI: Using IOAPIC for interrupt routing
> [    2.118474] ACPI: EC: GPE =3D 0x10, I/O: command/status =3D 0x934, dat=
a =3D 0x930
> [    2.118640] ACPI: No dock devices found.
> [    2.118642] HEST: Table not found.
> [    2.118644] PCI: Using host bridge windows from ACPI; if necessary, us=
e "pci=3Dnocrs" and report a bug
> [    2.118889] \_SB_.PCI0:_OSC invalid UUID
> [    2.118890] _OSC request data:1 8 1f=20
> [    2.118894] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-3e])
> [    2.119288] pci_root PNP0A08:00: host bridge window [io  0x0000-0x0cf7]
> [    2.119290] pci_root PNP0A08:00: host bridge window [io  0x0d00-0xffff]
> [    2.119292] pci_root PNP0A08:00: host bridge window [mem 0x000a0000-0x=
000bffff]
> [    2.119294] pci_root PNP0A08:00: host bridge window [mem 0x000dc000-0x=
000dffff]
> [    2.119296] pci_root PNP0A08:00: host bridge window [mem 0x000e0000-0x=
000e3fff]
> [    2.119297] pci_root PNP0A08:00: host bridge window [mem 0x000e4000-0x=
000e7fff]
> [    2.119299] pci_root PNP0A08:00: host bridge window [mem 0x7da00000-0x=
feafffff]
> [    2.119309] pci 0000:00:00.0: [8086:0154] type 0 class 0x000600
> [    2.119344] pci 0000:00:01.0: [8086:0151] type 1 class 0x000604
> [    2.119372] pci 0000:00:01.0: PME# supported from D0 D3hot D3cold
> [    2.119374] pci 0000:00:01.0: PME# disabled
> [    2.119393] pci 0000:00:02.0: [8086:0166] type 0 class 0x000300
> [    2.119402] pci 0000:00:02.0: reg 10: [mem 0xf6400000-0xf67fffff 64bit]
> [    2.119408] pci 0000:00:02.0: reg 18: [mem 0xd0000000-0xdfffffff 64bit=
 pref]
> [    2.119412] pci 0000:00:02.0: reg 20: [io  0xf000-0xf03f]
> [    2.119461] pci 0000:00:14.0: [8086:1e31] type 0 class 0x000c03
> [    2.119483] pci 0000:00:14.0: reg 10: [mem 0xf7e20000-0xf7e2ffff 64bit]
> [    2.119553] pci 0000:00:14.0: PME# supported from D3hot D3cold
> [    2.119557] pci 0000:00:14.0: PME# disabled
> [    2.119578] pci 0000:00:16.0: [8086:1e3a] type 0 class 0x000780
> [    2.119600] pci 0000:00:16.0: reg 10: [mem 0xf7e3c000-0xf7e3c00f 64bit]
> [    2.119675] pci 0000:00:16.0: PME# supported from D0 D3hot D3cold
> [    2.119679] pci 0000:00:16.0: PME# disabled
> [    2.119701] pci 0000:00:16.3: [8086:1e3d] type 0 class 0x000700
> [    2.119718] pci 0000:00:16.3: reg 10: [io  0xf0e0-0xf0e7]
> [    2.119727] pci 0000:00:16.3: reg 14: [mem 0xf7e3a000-0xf7e3afff]
> [    2.119824] pci 0000:00:19.0: [8086:1502] type 0 class 0x000200
> [    2.119842] pci 0000:00:19.0: reg 10: [mem 0xf7e00000-0xf7e1ffff]
> [    2.119851] pci 0000:00:19.0: reg 14: [mem 0xf7e39000-0xf7e39fff]
> [    2.119859] pci 0000:00:19.0: reg 18: [io  0xf080-0xf09f]
> [    2.119921] pci 0000:00:19.0: PME# supported from D0 D3hot D3cold
> [    2.119925] pci 0000:00:19.0: PME# disabled
> [    2.119949] pci 0000:00:1a.0: [8086:1e2d] type 0 class 0x000c03
> [    2.119969] pci 0000:00:1a.0: reg 10: [mem 0xf7e38000-0xf7e383ff]
> [    2.120058] pci 0000:00:1a.0: PME# supported from D0 D3hot D3cold
> [    2.120062] pci 0000:00:1a.0: PME# disabled
> [    2.120086] pci 0000:00:1b.0: [8086:1e20] type 0 class 0x000403
> [    2.120101] pci 0000:00:1b.0: reg 10: [mem 0xf7e30000-0xf7e33fff 64bit]
> [    2.120166] pci 0000:00:1b.0: PME# supported from D0 D3hot D3cold
> [    2.120170] pci 0000:00:1b.0: PME# disabled
> [    2.120193] pci 0000:00:1c.0: [8086:1e10] type 1 class 0x000604
> [    2.120321] pci 0000:00:1c.0: PME# supported from D0 D3hot D3cold
> [    2.120326] pci 0000:00:1c.0: PME# disabled
> [    2.120360] pci 0000:00:1c.1: [8086:1e12] type 1 class 0x000604
> [    2.120488] pci 0000:00:1c.1: PME# supported from D0 D3hot D3cold
> [    2.120493] pci 0000:00:1c.1: PME# disabled
> [    2.120527] pci 0000:00:1c.2: [8086:1e14] type 1 class 0x000604
> [    2.120656] pci 0000:00:1c.2: PME# supported from D0 D3hot D3cold
> [    2.120661] pci 0000:00:1c.2: PME# disabled
> [    2.120694] pci 0000:00:1c.3: [8086:1e16] type 1 class 0x000604
> [    2.120823] pci 0000:00:1c.3: PME# supported from D0 D3hot D3cold
> [    2.120828] pci 0000:00:1c.3: PME# disabled
> [    2.120864] pci 0000:00:1c.7: [8086:1e1e] type 1 class 0x000604
> [    2.120992] pci 0000:00:1c.7: PME# supported from D0 D3hot D3cold
> [    2.120997] pci 0000:00:1c.7: PME# disabled
> [    2.121031] pci 0000:00:1d.0: [8086:1e26] type 0 class 0x000c03
> [    2.121051] pci 0000:00:1d.0: reg 10: [mem 0xf7e37000-0xf7e373ff]
> [    2.121140] pci 0000:00:1d.0: PME# supported from D0 D3hot D3cold
> [    2.121145] pci 0000:00:1d.0: PME# disabled
> [    2.121169] pci 0000:00:1f.0: [8086:1e55] type 0 class 0x000601
> [    2.121291] pci 0000:00:1f.2: [8086:282a] type 0 class 0x000104
> [    2.121308] pci 0000:00:1f.2: reg 10: [io  0xf0d0-0xf0d7]
> [    2.121316] pci 0000:00:1f.2: reg 14: [io  0xf0c0-0xf0c3]
> [    2.121324] pci 0000:00:1f.2: reg 18: [io  0xf0b0-0xf0b7]
> [    2.121332] pci 0000:00:1f.2: reg 1c: [io  0xf0a0-0xf0a3]
> [    2.121340] pci 0000:00:1f.2: reg 20: [io  0xf060-0xf07f]
> [    2.121347] pci 0000:00:1f.2: reg 24: [mem 0xf7e36000-0xf7e367ff]
> [    2.121391] pci 0000:00:1f.2: PME# supported from D3hot
> [    2.121395] pci 0000:00:1f.2: PME# disabled
> [    2.121412] pci 0000:00:1f.3: [8086:1e22] type 0 class 0x000c05
> [    2.121427] pci 0000:00:1f.3: reg 10: [mem 0xf7e35000-0xf7e350ff 64bit]
> [    2.121447] pci 0000:00:1f.3: reg 20: [io  0xf040-0xf05f]
> [    2.121503] pci 0000:01:00.0: [10de:0ffb] type 0 class 0x000300
> [    2.121514] pci 0000:01:00.0: reg 10: [mem 0xf5000000-0xf5ffffff]
> [    2.121526] pci 0000:01:00.0: reg 14: [mem 0xe0000000-0xefffffff 64bit=
 pref]
> [    2.121539] pci 0000:01:00.0: reg 1c: [mem 0xf0000000-0xf1ffffff 64bit=
 pref]
> [    2.121547] pci 0000:01:00.0: reg 24: [io  0xe000-0xe07f]
> [    2.121555] pci 0000:01:00.0: reg 30: [mem 0xf6000000-0xf607ffff pref]
> [    2.121621] pci 0000:01:00.1: [10de:0e1b] type 0 class 0x000403
> [    2.121633] pci 0000:01:00.1: reg 10: [mem 0xf6080000-0xf6083fff]
> [    2.126205] pci 0000:00:01.0: PCI bridge to [bus 01-01]
> [    2.126219] pci 0000:00:01.0:   bridge window [io  0xe000-0xefff]
> [    2.126221] pci 0000:00:01.0:   bridge window [mem 0xf5000000-0xf60fff=
ff]
> [    2.126225] pci 0000:00:01.0:   bridge window [mem 0xe0000000-0xf1ffff=
ff 64bit pref]
> [    2.126299] pci 0000:00:1c.0: PCI bridge to [bus 02-02]
> [    2.126414] pci 0000:03:00.0: [14e4:4727] type 0 class 0x000280
> [    2.126443] pci 0000:03:00.0: reg 10: [mem 0xf7d00000-0xf7d03fff 64bit]
> [    2.126605] pci 0000:03:00.0: supports D1 D2
> [    2.126606] pci 0000:03:00.0: PME# supported from D0 D3hot D3cold
> [    2.126612] pci 0000:03:00.0: PME# disabled
> [    2.134211] pci 0000:00:1c.1: PCI bridge to [bus 03-03]
> [    2.134217] pci 0000:00:1c.1:   bridge window [mem 0xf7d00000-0xf7dfff=
ff]
> [    2.134265] pci 0000:00:1c.2: PCI bridge to [bus 04-07]
> [    2.134270] pci 0000:00:1c.2:   bridge window [io  0xd000-0xdfff]
> [    2.134274] pci 0000:00:1c.2:   bridge window [mem 0xf7200000-0xf7bfff=
ff]
> [    2.134280] pci 0000:00:1c.2:   bridge window [mem 0xf2b00000-0xf34fff=
ff 64bit pref]
> [    2.134324] pci 0000:00:1c.3: PCI bridge to [bus 08-0b]
> [    2.134328] pci 0000:00:1c.3:   bridge window [io  0xc000-0xcfff]
> [    2.134332] pci 0000:00:1c.3:   bridge window [mem 0xf6800000-0xf71fff=
ff]
> [    2.134338] pci 0000:00:1c.3:   bridge window [mem 0xf2100000-0xf2afff=
ff 64bit pref]
> [    2.134530] pci 0000:0c:00.0: [1217:13f7] type 0 class 0x000c00
> [    2.134566] pci 0000:0c:00.0: reg 10: [mem 0xf7c03000-0xf7c03fff]
> [    2.134820] pci 0000:0c:00.0: supports D1 D2
> [    2.134821] pci 0000:0c:00.0: PME# supported from D0 D1 D2 D3hot D3cold
> [    2.134829] pci 0000:0c:00.0: PME# disabled
> [    2.134911] pci 0000:0c:00.1: [1217:8321] type 0 class 0x000805
> [    2.134944] pci 0000:0c:00.1: reg 10: [mem 0xf7c02000-0xf7c021ff]
> [    2.135191] pci 0000:0c:00.1: supports D1 D2
> [    2.135192] pci 0000:0c:00.1: PME# supported from D0 D1 D2 D3hot D3cold
> [    2.135201] pci 0000:0c:00.1: PME# disabled
> [    2.142310] pci 0000:00:1c.7: PCI bridge to [bus 0c-0c]
> [    2.142317] pci 0000:00:1c.7:   bridge window [mem 0xf7c00000-0xf7cfff=
ff]
> [    2.142359] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0._PRT]
> [    2.142454] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.RP01._PRT]
> [    2.142479] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.RP02._PRT]
> [    2.142506] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.RP08._PRT]
> [    2.142530] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.PEG0._PRT]
> [    2.142566] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.RP03._PRT]
> [    2.142587] ACPI: PCI Interrupt Routing Table [\_SB_.PCI0.RP04._PRT]
> [    2.142663] \_SB_.PCI0:_OSC invalid UUID
> [    2.142664] _OSC request data:1 1f 1f=20
> [    2.142667]  pci0000:00: Requesting ACPI _OSC control (0x1d)
> [    2.142700] \_SB_.PCI0:_OSC invalid UUID
> [    2.142700] _OSC request data:1 0 1d=20
> [    2.142703]  pci0000:00: ACPI _OSC request failed (AE_ERROR), returned=
 control mask: 0x1d
> [    2.142705] ACPI _OSC control for PCIe not granted, disabling ASPM
> [    2.146912] ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 5 6 10 *11 12 14=
 15)
> [    2.146951] ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 5 6 *10 11 12 14=
 15)
> [    2.146991] ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 5 6 10 *11 12 14=
 15)
> [    2.147026] ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 *5 6 10 11 12 14=
 15)
> [    2.147062] ACPI: PCI Interrupt Link [LNKE] (IRQs *3 4 5 6 10 11 12 14=
 15)
> [    2.147097] ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 5 6 *10 11 12 14=
 15)
> [    2.147135] ACPI: PCI Interrupt Link [LNKG] (IRQs 3 *4 5 6 10 11 12 14=
 15)
> [    2.147174] ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 5 6 10 11 12 14 =
15) *0, disabled.
> [    2.147263] vgaarb: device added: PCI:0000:00:02.0,decodes=3Dio+mem,ow=
ns=3Dio+mem,locks=3Dnone
> [    2.147270] vgaarb: device added: PCI:0000:01:00.0,decodes=3Dio+mem,ow=
ns=3Dnone,locks=3Dnone
> [    2.147272] vgaarb: loaded
> [    2.147273] vgaarb: bridge control possible 0000:01:00.0
> [    2.147274] vgaarb: no bridge control possible 0000:00:02.0
> [    2.147343] i2c-core: driver [aat2870] using legacy suspend method
> [    2.147344] i2c-core: driver [aat2870] using legacy resume method
> [    2.147391] SCSI subsystem initialized
> [    2.147433] libata version 3.00 loaded.
> [    2.147466] usbcore: registered new interface driver usbfs
> [    2.147473] usbcore: registered new interface driver hub
> [    2.147488] usbcore: registered new device driver usb
> [    2.147545] PCI: Using ACPI for IRQ routing
> [    2.149133] PCI: pci_cache_line_size set to 64 bytes
> [    2.149241] reserve RAM buffer: 0000000000090800 - 000000000009ffff=20
> [    2.149243] reserve RAM buffer: 0000000040004000 - 0000000043ffffff=20
> [    2.149244] reserve RAM buffer: 0000000077a0b000 - 0000000077ffffff=20
> [    2.149246] reserve RAM buffer: 0000000077a13000 - 0000000077ffffff=20
> [    2.149247] reserve RAM buffer: 0000000078b26000 - 000000007bffffff=20
> [    2.149249] reserve RAM buffer: 0000000079000000 - 000000007bffffff=20
> [    2.149251] reserve RAM buffer: 0000000100600000 - 0000000103ffffff=20
> [    2.149319] NetLabel: Initializing
> [    2.149320] NetLabel:  domain hash size =3D 128
> [    2.149321] NetLabel:  protocols =3D UNLABELED CIPSOv4
> [    2.149329] NetLabel:  unlabeled traffic allowed by default
> [    2.149362] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0, 0, 0, 0, 0, 0
> [    2.149367] hpet0: 8 comparators, 64-bit 14.318180 MHz counter
> [    2.151383] Switching to clocksource hpet
> [    2.155808] AppArmor: AppArmor Filesystem Enabled
> [    2.155820] pnp: PnP ACPI init
> [    2.155829] ACPI: bus type pnp registered
> [    2.156039] pnp 00:00: [bus 00-3e]
> [    2.156041] pnp 00:00: [io  0x0000-0x0cf7 window]
> [    2.156042] pnp 00:00: [io  0x0cf8-0x0cff]
> [    2.156044] pnp 00:00: [io  0x0d00-0xffff window]
> [    2.156045] pnp 00:00: [mem 0x000a0000-0x000bffff window]
> [    2.156047] pnp 00:00: [mem 0x000c0000-0x000c3fff window]
> [    2.156048] pnp 00:00: [mem 0x000c4000-0x000c7fff window]
> [    2.156050] pnp 00:00: [mem 0x000c8000-0x000cbfff window]
> [    2.156051] pnp 00:00: [mem 0x000cc000-0x000cffff window]
> [    2.156053] pnp 00:00: [mem 0x000d0000-0x000d3fff window]
> [    2.156054] pnp 00:00: [mem 0x000d4000-0x000d7fff window]
> [    2.156055] pnp 00:00: [mem 0x000d8000-0x000dbfff window]
> [    2.156059] pnp 00:00: [mem 0x000dc000-0x000dffff window]
> [    2.156061] pnp 00:00: [mem 0x000e0000-0x000e3fff window]
> [    2.156062] pnp 00:00: [mem 0x000e4000-0x000e7fff window]
> [    2.156064] pnp 00:00: [mem 0x000e8000-0x000ebfff window]
> [    2.156065] pnp 00:00: [mem 0x000ec000-0x000effff window]
> [    2.156066] pnp 00:00: [mem 0x000f0000-0x000fffff window]
> [    2.156068] pnp 00:00: [mem 0x7da00000-0xfeafffff window]
> [    2.156069] pnp 00:00: [mem 0x00010000-0x0001ffff window]
> [    2.156108] pnp 00:00: Plug and Play ACPI device, IDs PNP0a08 PNP0a03 =
(active)
> [    2.156126] pnp 00:01: [mem 0xfed40000-0xfed44fff]
> [    2.156154] system 00:01: [mem 0xfed40000-0xfed44fff] has been reserved
> [    2.156156] system 00:01: Plug and Play ACPI device, IDs PNP0c01 (acti=
ve)
> [    2.156164] pnp 00:02: [io  0x0000-0x001f]
> [    2.156165] pnp 00:02: [io  0x0081-0x0091]
> [    2.156167] pnp 00:02: [io  0x0093-0x009f]
> [    2.156168] pnp 00:02: [io  0x00c0-0x00df]
> [    2.156169] pnp 00:02: [dma 4]
> [    2.156184] pnp 00:02: Plug and Play ACPI device, IDs PNP0200 (active)
> [    2.156189] pnp 00:03: [mem 0xff000000-0xffffffff]
> [    2.156205] pnp 00:03: Plug and Play ACPI device, IDs INT0800 (active)
> [    2.156272] pnp 00:04: [mem 0xfed00000-0xfed003ff]
> [    2.156287] pnp 00:04: Plug and Play ACPI device, IDs PNP0103 (active)
> [    2.156295] pnp 00:05: [io  0x002e-0x002f]
> [    2.156296] pnp 00:05: [io  0x004e-0x004f]
> [    2.156297] pnp 00:05: [io  0x0061]
> [    2.156298] pnp 00:05: [io  0x0063]
> [    2.156299] pnp 00:05: [io  0x0065]
> [    2.156301] pnp 00:05: [io  0x0067]
> [    2.156302] pnp 00:05: [io  0x0070]
> [    2.156303] pnp 00:05: [io  0x0080]
> [    2.156304] pnp 00:05: [io  0x0092]
> [    2.156305] pnp 00:05: [io  0x00b2-0x00b3]
> [    2.156306] pnp 00:05: [io  0x0680-0x069f]
> [    2.156308] pnp 00:05: [io  0x0200-0x020f]
> [    2.156309] pnp 00:05: [io  0x0900-0x0903]
> [    2.156310] pnp 00:05: [io  0xffff]
> [    2.156311] pnp 00:05: [io  0x0400-0x0453]
> [    2.156312] pnp 00:05: [io  0x0458-0x047f]
> [    2.156314] pnp 00:05: [io  0x0500-0x057f]
> [    2.156315] pnp 00:05: [io  0x164e-0x164f]
> [    2.156345] system 00:05: [io  0x0680-0x069f] has been reserved
> [    2.156347] system 00:05: [io  0x0200-0x020f] has been reserved
> [    2.156348] system 00:05: [io  0x0900-0x0903] has been reserved
> [    2.156350] system 00:05: [io  0xffff] has been reserved
> [    2.156352] system 00:05: [io  0x0400-0x0453] has been reserved
> [    2.156354] system 00:05: [io  0x0458-0x047f] has been reserved
> [    2.156356] system 00:05: [io  0x0500-0x057f] has been reserved
> [    2.156358] system 00:05: [io  0x164e-0x164f] has been reserved
> [    2.156360] system 00:05: Plug and Play ACPI device, IDs PNP0c02 (acti=
ve)
> [    2.156366] pnp 00:06: [io  0x0070-0x0077]
> [    2.156380] pnp 00:06: [irq 8]
> [    2.156395] pnp 00:06: Plug and Play ACPI device, IDs PNP0b00 (active)
> [    2.156414] pnp 00:07: [io  0x0454-0x0457]
> [    2.156438] system 00:07: [io  0x0454-0x0457] has been reserved
> [    2.156440] system 00:07: Plug and Play ACPI device, IDs INT3f0d PNP0c=
02 (active)
> [    2.156456] pnp 00:08: [io  0x0010-0x001f]
> [    2.156457] pnp 00:08: [io  0x0022-0x003f]
> [    2.156459] pnp 00:08: [io  0x0044-0x005f]
> [    2.156460] pnp 00:08: [io  0x0072-0x007f]
> [    2.156461] pnp 00:08: [io  0x0080]
> [    2.156464] pnp 00:08: [io  0x0084-0x0086]
> [    2.156465] pnp 00:08: [io  0x0088]
> [    2.156466] pnp 00:08: [io  0x008c-0x008e]
> [    2.156467] pnp 00:08: [io  0x0090-0x009f]
> [    2.156468] pnp 00:08: [io  0x00a2-0x00bf]
> [    2.156470] pnp 00:08: [io  0x00e0-0x00ef]
> [    2.156471] pnp 00:08: [io  0x04d0-0x04d1]
> [    2.156498] system 00:08: [io  0x04d0-0x04d1] has been reserved
> [    2.156500] system 00:08: Plug and Play ACPI device, IDs PNP0c02 (acti=
ve)
> [    2.156506] pnp 00:09: [io  0x00f0-0x00ff]
> [    2.156515] pnp 00:09: [irq 13]
> [    2.156530] pnp 00:09: Plug and Play ACPI device, IDs PNP0c04 (active)
> [    2.156561] pnp 00:0a: [io  0x0060]
> [    2.156562] pnp 00:0a: [io  0x0064]
> [    2.156570] pnp 00:0a: [irq 1]
> [    2.156587] pnp 00:0a: Plug and Play ACPI device, IDs PNP0303 (active)
> [    2.156599] pnp 00:0b: [irq 12]
> [    2.156614] pnp 00:0b: Plug and Play ACPI device, IDs DLL053e PNP0f13 =
(active)
> [    2.157702] pnp 00:0c: Plug and Play ACPI device, IDs PNP0401 (disable=
d)
> [    2.157872] pnp 00:0d: [mem 0xfed1c000-0xfed1ffff]
> [    2.157874] pnp 00:0d: [mem 0xfed10000-0xfed17fff]
> [    2.157875] pnp 00:0d: [mem 0xfed18000-0xfed18fff]
> [    2.157877] pnp 00:0d: [mem 0xfed19000-0xfed19fff]
> [    2.157878] pnp 00:0d: [mem 0xf8000000-0xfbffffff]
> [    2.157879] pnp 00:0d: [mem 0xfed20000-0xfed3ffff]
> [    2.157881] pnp 00:0d: [mem 0xfed90000-0xfed93fff]
> [    2.157882] pnp 00:0d: [mem 0xfed45000-0xfed8ffff]
> [    2.157883] pnp 00:0d: [mem 0xff000000-0xffffffff]
> [    2.157885] pnp 00:0d: [mem 0xfee00000-0xfeefffff]
> [    2.157886] pnp 00:0d: [mem 0x7da00000-0x7da00fff]
> [    2.157936] system 00:0d: [mem 0xfed1c000-0xfed1ffff] has been reserved
> [    2.157938] system 00:0d: [mem 0xfed10000-0xfed17fff] has been reserved
> [    2.157939] system 00:0d: [mem 0xfed18000-0xfed18fff] has been reserved
> [    2.157941] system 00:0d: [mem 0xfed19000-0xfed19fff] has been reserved
> [    2.157943] system 00:0d: [mem 0xf8000000-0xfbffffff] has been reserved
> [    2.157945] system 00:0d: [mem 0xfed20000-0xfed3ffff] has been reserved
> [    2.157947] system 00:0d: [mem 0xfed90000-0xfed93fff] has been reserved
> [    2.157949] system 00:0d: [mem 0xfed45000-0xfed8ffff] has been reserved
> [    2.157950] system 00:0d: [mem 0xff000000-0xffffffff] has been reserved
> [    2.157952] system 00:0d: [mem 0xfee00000-0xfeefffff] could not be res=
erved
> [    2.157954] system 00:0d: [mem 0x7da00000-0x7da00fff] has been reserved
> [    2.157957] system 00:0d: Plug and Play ACPI device, IDs PNP0c02 (acti=
ve)
> [    2.158099] pnp 00:0e: [mem 0x20000000-0x201fffff]
> [    2.158101] pnp 00:0e: [mem 0x40004000-0x40004fff]
> [    2.158145] system 00:0e: [mem 0x20000000-0x201fffff] has been reserved
> [    2.158147] system 00:0e: [mem 0x40004000-0x40004fff] has been reserved
> [    2.158149] system 00:0e: Plug and Play ACPI device, IDs PNP0c01 (acti=
ve)
> [    2.160294] pnp: PnP ACPI: found 15 devices
> [    2.160296] ACPI: ACPI bus type pnp unregistered
> [    2.166547] PCI: max bus depth: 1 pci_try_num: 2
> [    2.166607] pci 0000:00:01.0: PCI bridge to [bus 01-01]
> [    2.166609] pci 0000:00:01.0:   bridge window [io  0xe000-0xefff]
> [    2.166612] pci 0000:00:01.0:   bridge window [mem 0xf5000000-0xf60fff=
ff]
> [    2.166614] pci 0000:00:01.0:   bridge window [mem 0xe0000000-0xf1ffff=
ff 64bit pref]
> [    2.166618] pci 0000:00:1c.0: PCI bridge to [bus 02-02]
> [    2.166638] pci 0000:00:1c.1: PCI bridge to [bus 03-03]
> [    2.166645] pci 0000:00:1c.1:   bridge window [mem 0xf7d00000-0xf7dfff=
ff]
> [    2.166656] pci 0000:00:1c.2: PCI bridge to [bus 04-07]
> [    2.166659] pci 0000:00:1c.2:   bridge window [io  0xd000-0xdfff]
> [    2.166666] pci 0000:00:1c.2:   bridge window [mem 0xf7200000-0xf7bfff=
ff]
> [    2.166671] pci 0000:00:1c.2:   bridge window [mem 0xf2b00000-0xf34fff=
ff 64bit pref]
> [    2.166679] pci 0000:00:1c.3: PCI bridge to [bus 08-0b]
> [    2.166682] pci 0000:00:1c.3:   bridge window [io  0xc000-0xcfff]
> [    2.166689] pci 0000:00:1c.3:   bridge window [mem 0xf6800000-0xf71fff=
ff]
> [    2.166694] pci 0000:00:1c.3:   bridge window [mem 0xf2100000-0xf2afff=
ff 64bit pref]
> [    2.166703] pci 0000:00:1c.7: PCI bridge to [bus 0c-0c]
> [    2.166708] pci 0000:00:1c.7:   bridge window [mem 0xf7c00000-0xf7cfff=
ff]
> [    2.166725] pci 0000:00:01.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
> [    2.166728] pci 0000:00:01.0: setting latency timer to 64
> [    2.166735] pci 0000:00:1c.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
> [    2.166740] pci 0000:00:1c.0: setting latency timer to 64
> [    2.166750] pci 0000:00:1c.1: PCI INT B -> GSI 17 (level, low) -> IRQ =
17
> [    2.166755] pci 0000:00:1c.1: setting latency timer to 64
> [    2.166764] pci 0000:00:1c.2: PCI INT C -> GSI 18 (level, low) -> IRQ =
18
> [    2.166770] pci 0000:00:1c.2: setting latency timer to 64
> [    2.166779] pci 0000:00:1c.3: PCI INT D -> GSI 19 (level, low) -> IRQ =
19
> [    2.166784] pci 0000:00:1c.3: setting latency timer to 64
> [    2.166791] pci 0000:00:1c.7: PCI INT D -> GSI 19 (level, low) -> IRQ =
19
> [    2.166795] pci 0000:00:1c.7: setting latency timer to 64
> [    2.166799] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7]
> [    2.166801] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff]
> [    2.166802] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff]
> [    2.166804] pci_bus 0000:00: resource 7 [mem 0x000dc000-0x000dffff]
> [    2.166805] pci_bus 0000:00: resource 8 [mem 0x000e0000-0x000e3fff]
> [    2.166807] pci_bus 0000:00: resource 9 [mem 0x000e4000-0x000e7fff]
> [    2.166809] pci_bus 0000:00: resource 10 [mem 0x7da00000-0xfeafffff]
> [    2.166810] pci_bus 0000:01: resource 0 [io  0xe000-0xefff]
> [    2.166812] pci_bus 0000:01: resource 1 [mem 0xf5000000-0xf60fffff]
> [    2.166813] pci_bus 0000:01: resource 2 [mem 0xe0000000-0xf1ffffff 64b=
it pref]
> [    2.166815] pci_bus 0000:03: resource 1 [mem 0xf7d00000-0xf7dfffff]
> [    2.166817] pci_bus 0000:04: resource 0 [io  0xd000-0xdfff]
> [    2.166818] pci_bus 0000:04: resource 1 [mem 0xf7200000-0xf7bfffff]
> [    2.166820] pci_bus 0000:04: resource 2 [mem 0xf2b00000-0xf34fffff 64b=
it pref]
> [    2.166822] pci_bus 0000:08: resource 0 [io  0xc000-0xcfff]
> [    2.166823] pci_bus 0000:08: resource 1 [mem 0xf6800000-0xf71fffff]
> [    2.166825] pci_bus 0000:08: resource 2 [mem 0xf2100000-0xf2afffff 64b=
it pref]
> [    2.166826] pci_bus 0000:0c: resource 1 [mem 0xf7c00000-0xf7cfffff]
> [    2.166850] NET: Registered protocol family 2
> [    2.166924] IP route cache hash table entries: 65536 (order: 7, 524288=
 bytes)
> [    2.167341] TCP established hash table entries: 262144 (order: 10, 419=
4304 bytes)
> [    2.168314] TCP bind hash table entries: 65536 (order: 8, 1048576 byte=
s)
> [    2.168545] TCP: Hash tables configured (established 262144 bind 65536)
> [    2.168547] TCP reno registered
> [    2.168552] UDP hash table entries: 1024 (order: 3, 32768 bytes)
> [    2.168564] UDP-Lite hash table entries: 1024 (order: 3, 32768 bytes)
> [    2.168616] NET: Registered protocol family 1
> [    2.168626] pci 0000:00:02.0: Boot video device
> [    2.168637] pci 0000:00:14.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
> [    2.168703] pci 0000:00:14.0: PCI INT A disabled
> [    2.168718] pci 0000:00:1a.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
> [    2.187278] pci 0000:00:1a.0: PCI INT A disabled
> [    2.187306] pci 0000:00:1d.0: PCI INT A -> GSI 21 (level, low) -> IRQ =
21
> [    2.207248] pci 0000:00:1d.0: PCI INT A disabled
> [    2.207302] PCI: CLS 64 bytes, default 64
> [    2.207306] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
> [    2.207308] Placing 64MB software IO TLB between ffff880071800000 - ff=
ff880075800000
> [    2.207310] software IO TLB at phys 0x71800000 - 0x75800000
> [    2.207772] audit: initializing netlink socket (disabled)
> [    2.207778] type=3D2000 audit(1334860877.980:1): initialized
> [    2.231264] HugeTLB registered 2 MB page size, pre-allocated 0 pages
> [    2.238364] VFS: Disk quotas dquot_6.5.2
> [    2.238403] Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
> [    2.238755] fuse init (API version 7.17)
> [    2.238823] msgmni has been set to 3621
> [    2.239116] Block layer SCSI generic (bsg) driver version 0.4 loaded (=
major 253)
> [    2.239142] io scheduler noop registered
> [    2.239144] io scheduler deadline registered
> [    2.239163] io scheduler cfq registered (default)
> [    2.239245] pcieport 0000:00:01.0: setting latency timer to 64
> [    2.239270] pcieport 0000:00:01.0: irq 42 for MSI/MSI-X
> [    2.239623] pci_hotplug: PCI Hot Plug PCI Core version: 0.5
> [    2.239638] pciehp: PCI Express Hot Plug Controller Driver version: 0.4
> [    2.239674] intel_idle: MWAIT substates: 0x21120
> [    2.239676] intel_idle: does not run on family 6 model 58
> [    3.038182] ACPI: Deprecated procfs I/F for AC is loaded, please retry=
 with CONFIG_ACPI_PROCFS_POWER cleared
> [    3.205939] Refined TSC clocksource calibration: 2691.259 MHz.
> [    3.205953] Switching to clocksource tsc
> [    3.837142] ACPI: AC Adapter [AC] (off-line)
> [    3.837248] input: Lid Switch as /devices/LNXSYSTM:00/device:00/PNP0C0=
D:00/input/input0
> [    3.838001] ACPI: Lid Switch [LID0]
> [    3.838038] input: Power Button as /devices/LNXSYSTM:00/device:00/PNP0=
C0C:00/input/input1
> [    3.838041] ACPI: Power Button [PBTN]
> [    3.838068] input: Sleep Button as /devices/LNXSYSTM:00/device:00/PNP0=
C0E:00/input/input2
> [    3.838071] ACPI: Sleep Button [SBTN]
> [    3.838097] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/in=
put/input3
> [    3.838099] ACPI: Power Button [PWRF]
> [    3.845336] Monitor-Mwait will be used to enter C-1 state
> [    3.845353] Monitor-Mwait will be used to enter C-2 state
> [    3.845369] Monitor-Mwait will be used to enter C-3 state
> [    3.845384] ACPI: acpi_idle registered with cpuidle
> [    4.923839] thermal LNXTHERM:00: registered as thermal_zone0
> [    4.923841] ACPI: Thermal Zone [THM] (74 C)
> [    4.923863] ACPI: Deprecated procfs I/F for battery is loaded, please =
retry with CONFIG_ACPI_PROCFS_POWER cleared
> [    4.923869] ACPI: Battery Slot [BAT0] (battery present)
> [    4.923875] ACPI: Deprecated procfs I/F for battery is loaded, please =
retry with CONFIG_ACPI_PROCFS_POWER cleared
> [    4.923879] ACPI: Battery Slot [BAT1] (battery absent)
> [    4.923896] ERST: Table is not found!
> [    4.923897] GHES: HEST is not enabled!
> [    4.923949] Serial: 8250/16550 driver, 32 ports, IRQ sharing enabled
> [    5.136372] ACPI: Battery Slot [BAT1] (battery absent)
> [    5.286498] ACPI: Battery Slot [BAT0] (battery present)
> [    5.862680] serial 0000:00:16.3: PCI INT B -> GSI 19 (level, low) -> I=
RQ 19
> [    5.882908] 0000:00:16.3: ttyS4 at I/O 0xf0e0 (irq =3D 19) is a 16550A
> [    5.926589] Linux agpgart interface v0.103
> [    5.926661] agpgart-intel 0000:00:00.0: Intel Ivybridge Chipset
> [    5.926794] agpgart-intel 0000:00:00.0: detected gtt size: 2097152K to=
tal, 262144K mappable
> [    5.928353] agpgart-intel 0000:00:00.0: detected 65536K stolen memory
> [    5.928442] agpgart-intel 0000:00:00.0: AGP aperture is 256M @ 0xd0000=
000
> [    5.929338] brd: module loaded
> [    5.929788] loop: module loaded
> [    5.929876] ahci 0000:00:1f.2: version 3.0
> [    5.929890] ahci 0000:00:1f.2: PCI INT B -> GSI 19 (level, low) -> IRQ=
 19
> [    5.929933] ahci 0000:00:1f.2: irq 43 for MSI/MSI-X
> [    5.929954] ahci: SSS flag set, parallel bus scan disabled
> [    5.942428] ahci 0000:00:1f.2: AHCI 0001.0300 32 slots 6 ports 6 Gbps =
0x39 impl RAID mode
> [    5.942431] ahci 0000:00:1f.2: flags: 64bit ncq stag pm led clo pio sl=
um part ems sxs apst=20
> [    5.942435] ahci 0000:00:1f.2: setting latency timer to 64
> [    5.966684] scsi0 : ahci
> [    5.966735] scsi1 : ahci
> [    5.966775] scsi2 : ahci
> [    5.966815] scsi3 : ahci
> [    5.966854] scsi4 : ahci
> [    5.966894] scsi5 : ahci
> [    5.967110] ata1: SATA max UDMA/133 abar m2048@0xf7e36000 port 0xf7e36=
100 irq 43
> [    5.967112] ata2: DUMMY
> [    5.967113] ata3: DUMMY
> [    5.967115] ata4: SATA max UDMA/133 abar m2048@0xf7e36000 port 0xf7e36=
280 irq 43
> [    5.967118] ata5: SATA max UDMA/133 abar m2048@0xf7e36000 port 0xf7e36=
300 irq 43
> [    5.967121] ata6: SATA max UDMA/133 abar m2048@0xf7e36000 port 0xf7e36=
380 irq 43
> [    5.967347] Fixed MDIO Bus: probed
> [    5.967361] tun: Universal TUN/TAP device driver, 1.6
> [    5.967362] tun: (C) 1999-2004 Max Krasnyansky <maxk@qualcomm.com>
> [    5.967393] PPP generic driver version 2.4.2
> [    5.967461] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
> [    5.967476] ehci_hcd 0000:00:1a.0: PCI INT A -> GSI 16 (level, low) ->=
 IRQ 16
> [    5.967491] ehci_hcd 0000:00:1a.0: setting latency timer to 64
> [    5.967494] ehci_hcd 0000:00:1a.0: EHCI Host Controller
> [    5.967527] ehci_hcd 0000:00:1a.0: new USB bus registered, assigned bu=
s number 1
> [    5.967556] ehci_hcd 0000:00:1a.0: debug port 2
> [    5.971422] ehci_hcd 0000:00:1a.0: cache line size of 64 is not suppor=
ted
> [    5.971433] ehci_hcd 0000:00:1a.0: irq 16, io mem 0xf7e38000
> [    5.986340] ehci_hcd 0000:00:1a.0: USB 2.0 started, EHCI 1.00
> [    5.986437] hub 1-0:1.0: USB hub found
> [    5.986440] hub 1-0:1.0: 3 ports detected
> [    5.986493] ehci_hcd 0000:00:1d.0: PCI INT A -> GSI 21 (level, low) ->=
 IRQ 21
> [    5.986508] ehci_hcd 0000:00:1d.0: setting latency timer to 64
> [    5.986511] ehci_hcd 0000:00:1d.0: EHCI Host Controller
> [    5.986541] ehci_hcd 0000:00:1d.0: new USB bus registered, assigned bu=
s number 2
> [    5.986567] ehci_hcd 0000:00:1d.0: debug port 2
> [    5.990441] ehci_hcd 0000:00:1d.0: cache line size of 64 is not suppor=
ted
> [    5.990452] ehci_hcd 0000:00:1d.0: irq 21, io mem 0xf7e37000
> [    6.006311] ehci_hcd 0000:00:1d.0: USB 2.0 started, EHCI 1.00
> [    6.006401] hub 2-0:1.0: USB hub found
> [    6.006403] hub 2-0:1.0: 3 ports detected
> [    6.006448] ohci_hcd: USB 1.1 'Open' Host Controller (OHCI) Driver
> [    6.006455] uhci_hcd: USB Universal Host Controller Interface driver
> [    6.006478] xhci_hcd 0000:00:14.0: PCI INT A -> GSI 16 (level, low) ->=
 IRQ 16
> [    6.006506] xhci_hcd 0000:00:14.0: setting latency timer to 64
> [    6.006509] xhci_hcd 0000:00:14.0: xHCI Host Controller
> [    6.006545] xhci_hcd 0000:00:14.0: new USB bus registered, assigned bu=
s number 3
> [    6.006634] xhci_hcd 0000:00:14.0: cache line size of 64 is not suppor=
ted
> [    6.006637] xhci_hcd 0000:00:14.0: irq 16, io mem 0xf7e20000
> [    6.006681] xhci_hcd 0000:00:14.0: irq 44 for MSI/MSI-X
> [    6.006761] xHCI xhci_add_endpoint called for root hub
> [    6.006763] xHCI xhci_check_bandwidth called for root hub
> [    6.006779] hub 3-0:1.0: USB hub found
> [    6.006788] hub 3-0:1.0: 4 ports detected
> [    6.006829] xhci_hcd 0000:00:14.0: xHCI Host Controller
> [    6.006855] xhci_hcd 0000:00:14.0: new USB bus registered, assigned bu=
s number 4
> [    6.006910] xHCI xhci_add_endpoint called for root hub
> [    6.006912] xHCI xhci_check_bandwidth called for root hub
> [    6.006927] hub 4-0:1.0: USB hub found
> [    6.006936] hub 4-0:1.0: 4 ports detected
> [    6.062282] usbcore: registered new interface driver libusual
> [    6.062311] i8042: PNP: PS/2 Controller [PNP0303:PS2K,PNP0f13:PS2M] at=
 0x60,0x64 irq 1,12
> [    6.062629] i8042: Warning: Keylock active
> [    6.064903] serio: i8042 KBD port at 0x60,0x64 irq 1
> [    6.064907] serio: i8042 AUX port at 0x60,0x64 irq 12
> [    6.064989] mousedev: PS/2 mouse device common for all mice
> [    6.065124] rtc_cmos 00:06: RTC can wake from S4
> [    6.065218] rtc_cmos 00:06: rtc core: registered rtc_cmos as rtc0
> [    6.065246] rtc0: alarms up to one month, y3k, 242 bytes nvram, hpet i=
rqs
> [    6.065297] device-mapper: uevent: version 1.0.3
> [    6.065346] device-mapper: ioctl: 4.22.0-ioctl (2011-10-19) initialise=
d: dm-devel@redhat.com
> [    6.065471] cpuidle: using governor ladder
> [    6.065664] cpuidle: using governor menu
> [    6.065665] EFI Variables Facility v0.08 2004-May-17
> [    6.065796] TCP cubic registered
> [    6.065859] NET: Registered protocol family 10
> [    6.066148] NET: Registered protocol family 17
> [    6.066158] Registering the dns_resolver key type
> [    6.066252] PM: Hibernation image not present or could not be loaded.
> [    6.066260] registered taskstats version 1
> [    6.069887] input: AT Translated Set 2 keyboard as /devices/platform/i=
8042/serio0/input/input4
> [    6.075054]   Magic number: 8:457:696
> [    6.075166] rtc_cmos 00:06: setting system clock to 2012-04-19 18:41:2=
2 UTC (1334860882)
> [    6.076401] BIOS EDD facility v0.16 2004-Jun-25, 0 devices found
> [    6.076403] EDD information not available.
> [    6.286036] ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
> [    6.298018] usb 1-1: new high-speed USB device number 2 using ehci_hcd
> [    6.308947] ata1.00: ACPI cmd ef/10:06:00:00:00:00 (SET FEATURES) succ=
eeded
> [    6.308952] ata1.00: ACPI cmd f5/00:00:00:00:00:00 (SECURITY FREEZE LO=
CK) filtered out
> [    6.308955] ata1.00: ACPI cmd b1/c1:00:00:00:00:00 (DEVICE CONFIGURATI=
ON OVERLAY) filtered out
> [    6.318689] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by d=
evice (Stat=3D0x51 Err=3D0x04)
> [    6.339749] ata1.00: ATA-8: ST9500423AS, 0002DEM1, max UDMA/133
> [    6.339752] ata1.00: 976773168 sectors, multi 16: LBA48 NCQ (depth 31/=
32)
> [    6.385654] ata1.00: ACPI cmd ef/10:06:00:00:00:00 (SET FEATURES) succ=
eeded
> [    6.385658] ata1.00: ACPI cmd f5/00:00:00:00:00:00 (SECURITY FREEZE LO=
CK) filtered out
> [    6.385662] ata1.00: ACPI cmd b1/c1:00:00:00:00:00 (DEVICE CONFIGURATI=
ON OVERLAY) filtered out
> [    6.385966] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by d=
evice (Stat=3D0x51 Err=3D0x04)
> [    6.387025] ata1.00: configured for UDMA/133
> [    6.394100] scsi 0:0:0:0: Direct-Access     ATA      ST9500423AS      =
0002 PQ: 0 ANSI: 5
> [    6.394274] sd 0:0:0:0: [sda] 976773168 512-byte logical blocks: (500 =
GB/465 GiB)
> [    6.394277] sd 0:0:0:0: [sda] 4096-byte physical blocks
> [    6.394319] sd 0:0:0:0: Attached scsi generic sg0 type 0
> [    6.394341] sd 0:0:0:0: [sda] Write Protect is off
> [    6.394345] sd 0:0:0:0: [sda] Mode Sense: 00 3a 00 00
> [    6.394370] sd 0:0:0:0: [sda] Write cache: enabled, read cache: enable=
d, doesn't support DPO or FUA
> [    6.430640] hub 1-1:1.0: USB hub found
> [    6.430845] hub 1-1:1.0: 6 ports detected
> [    6.443211]  sda: sda1 sda2 < sda5 >
> [    6.443701] sd 0:0:0:0: [sda] Attached SCSI disk
> [    6.541646] usb 2-1: new high-speed USB device number 2 using ehci_hcd
> [    6.674184] hub 2-1:1.0: USB hub found
> [    6.674406] hub 2-1:1.0: 8 ports detected
> [    6.713478] ata4: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
> [    6.721479] ata4.00: ACPI cmd ef/10:06:00:00:00:00 (SET FEATURES) succ=
eeded
> [    6.721484] ata4.00: ACPI cmd f5/00:00:00:00:00:00 (SECURITY FREEZE LO=
CK) filtered out
> [    6.721487] ata4.00: ACPI cmd b1/c1:00:00:00:00:00 (DEVICE CONFIGURATI=
ON OVERLAY) filtered out
> [    6.726153] ata4.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by d=
evice (Stat=3D0x51 Err=3D0x04)
> [    6.731559] ata4.00: ATAPI: HL-DT-ST DVD+/-RW GU60N, A102, max UDMA/133
> [    6.745541] usb 1-1.4: new full-speed USB device number 3 using ehci_h=
cd
> [    6.746830] ata4.00: ACPI cmd ef/10:06:00:00:00:00 (SET FEATURES) succ=
eeded
> [    6.746836] ata4.00: ACPI cmd f5/00:00:00:00:00:00 (SECURITY FREEZE LO=
CK) filtered out
> [    6.746839] ata4.00: ACPI cmd b1/c1:00:00:00:00:00 (DEVICE CONFIGURATI=
ON OVERLAY) filtered out
> [    6.751513] ata4.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by d=
evice (Stat=3D0x51 Err=3D0x04)
> [    6.756931] ata4.00: configured for UDMA/133
> [    6.771324] scsi 3:0:0:0: CD-ROM            HL-DT-ST DVD+-RW GU60N    =
A102 PQ: 0 ANSI: 5
> [    6.778785] sr0: scsi3-mmc drive: 24x/8x writer dvd-ram cd/rw xa/form2=
 cdda tray
> [    6.778790] cdrom: Uniform CD-ROM driver Revision: 3.20
> [    6.778989] sr 3:0:0:0: Attached scsi CD-ROM sr0
> [    6.779090] sr 3:0:0:0: Attached scsi generic sg1 type 5
> [    6.913481] usb 1-1.5: new high-speed USB device number 4 using ehci_h=
cd
> [    7.096983] ata5: SATA link down (SStatus 0 SControl 300)
> [    7.340922] usb 2-1.8: new full-speed USB device number 3 using ehci_h=
cd
> [    7.416567] ata6: SATA link down (SStatus 0 SControl 300)
> [    7.418193] Freeing unused kernel memory: 920k freed
> [    7.418319] Write protecting the kernel read-only data: 12288k
> [    7.423225] Freeing unused kernel memory: 1608k freed
> [    7.427032] Freeing unused kernel memory: 1192k freed
> [    7.445924] udevd[538]: starting version 175
> [    7.455190] usb 2-1.8: config 0 descriptor??
> [    9.141361] [drm] Initialized drm 1.1.0 20060810
> [    9.141830] e1000e: Intel(R) PRO/1000 Network Driver - 1.5.1-k
> [    9.141833] e1000e: Copyright(c) 1999 - 2011 Intel Corporation.
> [    9.143101] sdhci: Secure Digital Host Controller Interface driver
> [    9.143105] sdhci: Copyright(c) Pierre Ossman
> [    9.143742] sdhci-pci 0000:0c:00.1: SDHCI controller found [1217:8321]=
 (rev 5)
> [    9.143770] sdhci-pci 0000:0c:00.1: PCI INT B -> GSI 16 (level, low) -=
> IRQ 16
> [    9.143825] sdhci-pci 0000:0c:00.1: Invalid iomem size. You may experi=
ence problems.
> [    9.143876] sdhci-pci 0000:0c:00.1: setting latency timer to 64
> [    9.143894] mmc0: no vmmc regulator found
> [    9.143942] Registered led device: mmc0::
> [    9.145000] mmc0: SDHCI controller on PCI [0000:0c:00.1] using DMA
> [    9.166422] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, lo=
w) -> IRQ 19
> [    9.166428] e1000e 0000:00:19.0: PCI INT A -> GSI 20 (level, low) -> I=
RQ 20
> [    9.166435] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [    9.166444] e1000e 0000:00:19.0: setting latency timer to 64
> [    9.166575] e1000e 0000:00:19.0: irq 45 for MSI/MSI-X
> [    9.194242] wmi: Mapper loaded
> [    9.245054] VGA switcheroo: detected Optimus DSM method \_SB_.PCI0.PEG=
0.VID_ handle
> [    9.245085] nouveau 0000:01:00.0: power state changed by ACPI to D0
> [    9.245089] nouveau 0000:01:00.0: power state changed by ACPI to D0
> [    9.245094] nouveau 0000:01:00.0: enabling device (0004 -> 0007)
> [    9.245101] nouveau 0000:01:00.0: PCI INT A -> GSI 16 (level, low) -> =
IRQ 16
> [    9.245106] nouveau 0000:01:00.0: setting latency timer to 64
> [    9.247894] [drm] nouveau 0000:01:00.0: Unsupported chipset 0x0e73b0a2
> [    9.249298] nouveau 0000:01:00.0: PCI INT A disabled
> [    9.249303] nouveau: probe of 0000:01:00.0 failed with error -22
> [    9.356266] e1000e 0000:00:19.0: eth0: (PCI Express:2.5GT/s:Width x1) =
d4:be:d9:18:d5:f8
> [    9.356270] e1000e 0000:00:19.0: eth0: Intel(R) PRO/1000 Network Conne=
ction
> [    9.356328] e1000e 0000:00:19.0: eth0: MAC: 10, PHY: 11, PBA No: 8011F=
F-0FF
> [    9.356385] i915 0000:00:02.0: PCI INT A -> GSI 16 (level, low) -> IRQ=
 16
> [    9.356392] i915 0000:00:02.0: setting latency timer to 64
> [    9.448109] i915 0000:00:02.0: irq 46 for MSI/MSI-X
> [    9.448115] [drm] Supports vblank timestamp caching Rev 1 (10.10.2010).
> [    9.448116] [drm] Driver supports precise vblank timestamp query.
> [    9.448373] [drm:intel_dsm_platform_mux_info] *ERROR* MUX INFO call fa=
iled
> [    9.448712] vgaarb: device changed decodes: PCI:0000:00:02.0,olddecode=
s=3Dio+mem,decodes=3Dnone:owns=3Dio+mem
> [    9.448714] vgaarb: transferring owner from PCI:0000:00:02.0 to PCI:00=
00:01:00.0
> [   10.033021] fbcon: inteldrmfb (fb0) is primary device
> [   10.033980] Console: switching to colour frame buffer device 240x67
> [   10.034008] fb0: inteldrmfb frame buffer device
> [   10.034009] drm: registered panic notifier
> [   10.340725] firewire_ohci 0000:0c:00.0: SClk is off, cannot write regi=
ster 0x0f0
> [   10.340767] firewire_ohci 0000:0c:00.0: PCI INT A disabled
> [   10.340774] firewire_ohci: probe of 0000:0c:00.0 failed with error -11
> [   11.910851] acpi device:18: registered as cooling_device8
> [   12.034713] input: Video Bus as /devices/LNXSYSTM:00/device:00/PNP0A08=
:00/device:15/LNXVIDEO:00/input/input5
> [   12.034752] ACPI: Video Device [VID] (multi-head: yes  rom: yes  post:=
 no)
> [   13.844360] acpi device:53: registered as cooling_device9
> [   13.976201] input: Video Bus as /devices/LNXSYSTM:00/device:00/PNP0A08=
:00/LNXVIDEO:01/input/input6
> [   13.976244] ACPI: Video Device [VID1] (multi-head: yes  rom: no  post:=
 no)
> [   13.976274] [drm] Initialized i915 1.6.0 20080730 for 0000:00:02.0 on =
minor 0
> [   14.475137] Btrfs loaded
> [   14.479785] xor: automatically using best checksumming function: gener=
ic_sse
> [   14.499328]    generic_sse: 10262.000 MB/sec
> [   14.499330] xor: using function: generic_sse (10262.000 MB/sec)
> [   14.499855] device-mapper: dm-raid45: initialized v0.2594b
> [   14.815577] EXT4-fs (sda1): mounted filesystem with ordered data mode.=
 Opts: (null)
> [   17.883797] ADDRCONF(NETDEV_UP): eth0: link is not ready
> [   18.084769] Adding 1970172k swap on /dev/sda5.  Priority:-1 extents:1 =
across:1970172k=20
> [   18.179953] udevd[1721]: starting version 175
> [   18.751241] lp: driver loaded but no devices found
> [   18.997452] device-mapper: multipath: version 1.3.0 loaded
> [   19.311185] EXT4-fs (sda1): re-mounted. Opts: errors=3Dremount-ro
> [   19.602384] init: flush-early-job-log main process (2263) terminated w=
ith status 1
> [   20.052164] parport_pc 00:0c: [io  0x0378-0x037b]
> [   20.052232] parport_pc 00:0c: [irq 5]
> [   20.162391] mei: module is from the staging directory, the quality is =
unknown, you have been warned.
> [   20.162578] mei 0000:00:16.0: PCI INT A -> GSI 16 (level, low) -> IRQ =
16
> [   20.162585] mei 0000:00:16.0: setting latency timer to 64
> [   20.162634] mei 0000:00:16.0: irq 47 for MSI/MSI-X
> [   20.367744] ppdev: user-space parallel port driver
> [   20.403900] parport_pc 00:0c: activated
> [   20.403903] parport_pc 00:0c: reported by Plug and Play ACPI
> [   20.404088] parport_pc 00:0c: disabled
> [   20.476021] type=3D1400 audit(1334860896.916:2): apparmor=3D"STATUS" o=
peration=3D"profile_load" name=3D"/sbin/dhclient" pid=3D2551 comm=3D"apparm=
or_parser"
> [   20.476234] type=3D1400 audit(1334860896.916:3): apparmor=3D"STATUS" o=
peration=3D"profile_load" name=3D"/usr/lib/NetworkManager/nm-dhcp-client.ac=
tion" pid=3D2551 comm=3D"apparmor_parser"
> [   20.476354] type=3D1400 audit(1334860896.916:4): apparmor=3D"STATUS" o=
peration=3D"profile_load" name=3D"/usr/lib/connman/scripts/dhclient-script"=
 pid=3D2551 comm=3D"apparmor_parser"
> [   20.615358] input: Dell WMI hotkeys as /devices/virtual/input/input7
> [   20.650282] cfg80211: Calling CRDA to update world regulatory domain
> [   20.759706] dcdbas dcdbas: Dell Systems Management Base Driver (versio=
n 5.6.0-3.2)
> [   22.114535] Bluetooth: Core ver 2.16
> [   22.114554] NET: Registered protocol family 31
> [   22.114556] Bluetooth: HCI device and connection manager initialized
> [   22.114557] Bluetooth: HCI socket layer initialized
> [   22.114558] Bluetooth: L2CAP socket layer initialized
> [   22.114561] Bluetooth: SCO socket layer initialized
> [   22.156422] Bluetooth: Generic Bluetooth USB driver ver 0.6
> [   22.156522] usbcore: registered new interface driver btusb
> [   22.397611] cfg80211: World regulatory domain updated:
> [   22.397614] cfg80211:     (start_freq - end_freq @ bandwidth), (max_an=
tenna_gain, max_eirp)
> [   22.397616] cfg80211:     (2402000 KHz - 2472000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   22.397618] cfg80211:     (2457000 KHz - 2482000 KHz @ 20000 KHz), (30=
0 mBi, 2000 mBm)
> [   22.397620] cfg80211:     (2474000 KHz - 2494000 KHz @ 20000 KHz), (30=
0 mBi, 2000 mBm)
> [   22.397621] cfg80211:     (5170000 KHz - 5250000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   22.397623] cfg80211:     (5735000 KHz - 5835000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   23.595478] Linux video capture interface: v2.00
> [   23.595512] brcmsmac 0000:03:00.0: bus 3 slot 0 func 0 irq 10
> [   23.595535] brcmsmac 0000:03:00.0: PCI INT A -> GSI 17 (level, low) ->=
 IRQ 17
> [   23.595543] brcmsmac 0000:03:00.0: setting latency timer to 64
> [   23.634249] uvcvideo: Found UVC 1.00 device Integrated Webcam (1bcf:28=
95)
> [   23.653074] input: Integrated Webcam as /devices/pci0000:00/0000:00:1a=
.0/usb1/1-1/1-1.5/1-1.5:1.0/input/input8
> [   23.653237] usbcore: registered new interface driver uvcvideo
> [   23.653240] USB Video Class driver (1.1.1)
> [   24.080358] snd_hda_intel 0000:00:1b.0: PCI INT A -> GSI 22 (level, lo=
w) -> IRQ 22
> [   24.080416] snd_hda_intel 0000:00:1b.0: irq 48 for MSI/MSI-X
> [   24.080445] snd_hda_intel 0000:00:1b.0: setting latency timer to 64
> [   24.089849] cfg80211: Updating information on frequency 2412 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089860] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089870] cfg80211: Updating information on frequency 2417 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089871] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089872] cfg80211: Updating information on frequency 2422 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089874] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089875] cfg80211: Updating information on frequency 2427 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089876] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089877] cfg80211: Updating information on frequency 2432 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089879] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089880] cfg80211: Updating information on frequency 2437 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089881] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089882] cfg80211: Updating information on frequency 2442 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089884] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089885] cfg80211: Updating information on frequency 2447 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089886] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089887] cfg80211: Updating information on frequency 2452 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089889] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089890] cfg80211: Updating information on frequency 2457 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089891] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089892] cfg80211: Updating information on frequency 2462 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089894] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089895] cfg80211: Updating information on frequency 2467 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089896] cfg80211: 2457000 KHz - 2482000 KHz @ 20000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089897] cfg80211: Updating information on frequency 2472 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089899] cfg80211: 2457000 KHz - 2482000 KHz @ 20000 KHz), (300 mBi=
, 2000 mBm)
> [   24.089900] cfg80211: Updating information on frequency 2484 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.089901] cfg80211: 2474000 KHz - 2494000 KHz @ 20000 KHz), (300 mBi=
, 2000 mBm)
> [   24.184332] input: HDA Intel PCH Dock Mic as /devices/pci0000:00/0000:=
00:1b.0/sound/card0/input9
> [   24.184418] input: HDA Intel PCH Mic as /devices/pci0000:00/0000:00:1b=
.0/sound/card0/input10
> [   24.184496] input: HDA Intel PCH Headphone as /devices/pci0000:00/0000=
:00:1b.0/sound/card0/input11
> [   24.184582] input: HDA Intel PCH Dock Line-Out as /devices/pci0000:00/=
0000:00:1b.0/sound/card0/input12
> [   24.184866] snd_hda_intel 0000:01:00.1: PCI INT B -> GSI 17 (level, lo=
w) -> IRQ 17
> [   24.184867] hda_intel: Disabling MSI
> [   24.184921] snd_hda_intel 0000:01:00.1: setting latency timer to 64
> [   24.220273] ieee80211 phy0: Selected rate control algorithm 'minstrel_=
ht'
> [   24.220706] cfg80211: Calling CRDA for country: US
> [   24.222624] cfg80211: Updating information on frequency 2412 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222627] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222628] cfg80211: Updating information on frequency 2417 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222629] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222631] cfg80211: Updating information on frequency 2422 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222632] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222633] cfg80211: Updating information on frequency 2427 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222635] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222636] cfg80211: Updating information on frequency 2432 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222637] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222638] cfg80211: Updating information on frequency 2437 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222640] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222641] cfg80211: Updating information on frequency 2442 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222642] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222643] cfg80211: Updating information on frequency 2447 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222645] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222646] cfg80211: Updating information on frequency 2452 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222647] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222648] cfg80211: Updating information on frequency 2457 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222650] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222651] cfg80211: Updating information on frequency 2462 MHz for a=
 20 MHz width channel with regulatory rule:
> [   24.222652] cfg80211: 2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi=
, 2700 mBm)
> [   24.222653] cfg80211: Disabling freq 2467 MHz
> [   24.222654] cfg80211: Disabling freq 2472 MHz
> [   24.222655] cfg80211: Disabling freq 2484 MHz
> [   24.222656] cfg80211: Regulatory domain changed to country: US
> [   24.222657] cfg80211:     (start_freq - end_freq @ bandwidth), (max_an=
tenna_gain, max_eirp)
> [   24.222658] cfg80211:     (2402000 KHz - 2472000 KHz @ 40000 KHz), (30=
0 mBi, 2700 mBm)
> [   24.222660] cfg80211:     (5170000 KHz - 5250000 KHz @ 40000 KHz), (30=
0 mBi, 1700 mBm)
> [   24.222661] cfg80211:     (5250000 KHz - 5330000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   24.222662] cfg80211:     (5490000 KHz - 5600000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   24.222663] cfg80211:     (5650000 KHz - 5710000 KHz @ 40000 KHz), (30=
0 mBi, 2000 mBm)
> [   24.222665] cfg80211:     (5735000 KHz - 5835000 KHz @ 40000 KHz), (30=
0 mBi, 3000 mBm)
> [   24.408928] init: failsafe main process (2781) killed by TERM signal
> [   25.064165] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
> [   25.064167] Bluetooth: BNEP filters: protocol multicast
> [   25.133233] Bluetooth: RFCOMM TTY layer initialized
> [   25.133235] Bluetooth: RFCOMM socket layer initialized
> [   25.133236] Bluetooth: RFCOMM ver 1.11
> [   25.133654] input: PS/2 Generic Mouse as /devices/platform/i8042/serio=
1/input/input13
> [   25.493135] HDMI status: Codec=3D0 Pin=3D4 Presence_Detect=3D0 ELD_Val=
id=3D0
> [   25.501136] HDMI status: Codec=3D0 Pin=3D5 Presence_Detect=3D0 ELD_Val=
id=3D0
> [   25.509125] HDMI status: Codec=3D0 Pin=3D6 Presence_Detect=3D0 ELD_Val=
id=3D0
> [   25.517126] HDMI status: Codec=3D0 Pin=3D7 Presence_Detect=3D0 ELD_Val=
id=3D0
> [   25.517206] input: HDA NVidia HDMI/DP,pcm=3D9 as /devices/pci0000:00/0=
000:00:01.0/0000:01:00.1/sound/card1/input14
> [   25.517328] input: HDA NVidia HDMI/DP,pcm=3D8 as /devices/pci0000:00/0=
000:00:01.0/0000:01:00.1/sound/card1/input15
> [   25.517399] input: HDA NVidia HDMI/DP,pcm=3D7 as /devices/pci0000:00/0=
000:00:01.0/0000:01:00.1/sound/card1/input16
> [   25.517495] input: HDA NVidia HDMI/DP,pcm=3D3 as /devices/pci0000:00/0=
000:00:01.0/0000:01:00.1/sound/card1/input17
> [   26.536374] type=3D1400 audit(1334860902.984:5): apparmor=3D"STATUS" o=
peration=3D"profile_replace" name=3D"/sbin/dhclient" pid=3D3345 comm=3D"app=
armor_parser"
> [   26.536621] type=3D1400 audit(1334860902.984:6): apparmor=3D"STATUS" o=
peration=3D"profile_replace" name=3D"/usr/lib/NetworkManager/nm-dhcp-client=
.action" pid=3D3345 comm=3D"apparmor_parser"
> [   26.536743] type=3D1400 audit(1334860902.984:7): apparmor=3D"STATUS" o=
peration=3D"profile_replace" name=3D"/usr/lib/connman/scripts/dhclient-scri=
pt" pid=3D3345 comm=3D"apparmor_parser"
> [   26.711854] type=3D1400 audit(1334860903.160:8): apparmor=3D"STATUS" o=
peration=3D"profile_load" name=3D"/usr/sbin/tcpdump" pid=3D3351 comm=3D"app=
armor_parser"
> [   26.931553] type=3D1400 audit(1334860903.380:9): apparmor=3D"STATUS" o=
peration=3D"profile_load" name=3D"/usr/lib/lightdm/lightdm-guest-session-wr=
apper" pid=3D3344 comm=3D"apparmor_parser"
> [   26.944526] type=3D1400 audit(1334860903.392:10): apparmor=3D"STATUS" =
operation=3D"profile_load" name=3D"/usr/lib/telepathy/mission-control-5" pi=
d=3D3348 comm=3D"apparmor_parser"
> [   26.944775] type=3D1400 audit(1334860903.392:11): apparmor=3D"STATUS" =
operation=3D"profile_load" name=3D"/usr/lib/telepathy/telepathy-*" pid=3D33=
48 comm=3D"apparmor_parser"
> [   26.950969] type=3D1400 audit(1334860903.396:12): apparmor=3D"STATUS" =
operation=3D"profile_load" name=3D"/usr/lib/cups/backend/cups-pdf" pid=3D33=
49 comm=3D"apparmor_parser"
> [   26.951250] type=3D1400 audit(1334860903.400:13): apparmor=3D"STATUS" =
operation=3D"profile_load" name=3D"/usr/sbin/cupsd" pid=3D3349 comm=3D"appa=
rmor_parser"
> [   27.007689] type=3D1400 audit(1334860903.456:14): apparmor=3D"STATUS" =
operation=3D"profile_load" name=3D"/usr/bin/evince" pid=3D3346 comm=3D"appa=
rmor_parser"
> [   27.546605] e1000e 0000:00:19.0: irq 45 for MSI/MSI-X
> [   27.602470] e1000e 0000:00:19.0: irq 45 for MSI/MSI-X
> [   27.602666] ADDRCONF(NETDEV_UP): eth0: link is not ready
> [   27.602873] ADDRCONF(NETDEV_UP): eth0: link is not ready
> [   27.654521] ieee80211 phy0: brcms_ops_config: change monitor mode: fal=
se (implement)
> [   27.654524] ieee80211 phy0: brcms_ops_config: change power-save mode: =
false (implement)
> [   27.655511] ieee80211 phy0: brcms_ops_bss_info_changed: qos enabled: f=
alse (implement)
> [   27.655646] ADDRCONF(NETDEV_UP): wlan0: link is not ready
> [   27.655956] ADDRCONF(NETDEV_UP): wlan0: link is not ready
> [   29.171235] e1000e: eth0 NIC Link is Up 100 Mbps Full Duplex, Flow Con=
trol: Rx/Tx
> [   29.171238] e1000e 0000:00:19.0: eth0: 10/100 speed: disabling TSO
> [   29.171357] ADDRCONF(NETDEV_CHANGE): eth0: link becomes ready
> [   30.326456] init: anacron main process (3431) killed by TERM signal
> [   31.129276] init: plymouth-stop pre-start process (3882) terminated wi=
th status 1
> [   39.455077] eth0: no IPv6 routers present
> [   63.920494] audit_printk_skb: 27 callbacks suppressed
> [   63.920496] type=3D1400 audit(1334860941.021:24): apparmor=3D"DENIED" =
operation=3D"open" parent=3D1 profile=3D"/usr/lib/telepathy/mission-control=
-5" name=3D"/usr/share/gvfs/remote-volume-monitors/" pid=3D5052 comm=3D"mis=
sion-control" requested_mask=3D"r" denied_mask=3D"r" fsuid=3D29999 ouid=3D0
> [  207.140869] lib80211: common routines for IEEE802.11 drivers
> [  207.140871] lib80211_crypt: registered algorithm 'NULL'
> [  207.142221] wl: module license 'MIXED/Proprietary' taints kernel.
> [  207.142223] Disabling lock debugging due to kernel taint
> [  529.879085] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, lo=
w) -> IRQ 19
> [  529.879102] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [  531.051887] firewire_ohci 0000:0c:00.0: SClk is off, cannot write regi=
ster 0x0f0
> [  531.051942] firewire_ohci 0000:0c:00.0: PCI INT A disabled
> [  531.051957] firewire_ohci: probe of 0000:0c:00.0 failed with error -11
> [  790.938419] firewire_ohci: `nomsi' invalid for parameter `quirks'
> [  797.523748] firewire_ohci: `NO_MSI' invalid for parameter `quirks'
> [  801.183399] firewire_ohci: `NOMSI' invalid for parameter `quirks'
> [  872.768693] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, lo=
w) -> IRQ 19
> [  872.768773] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [  872.822300] firewire_ohci 0000:0c:00.0: added OHCI v1.10 device as car=
d 0, 8 IR + 8 IT contexts, quirks 0x10
> [  873.321704] firewire_core: created device fw0: GUID 02932b01384fc000, =
S400
> [  873.377188] firewire_core: created device fw1: GUID 0090a9236e69e657, =
S400
> [  873.377254] firewire_core: phy config: card 0, new root=3Dffc0, gap_co=
unt=3D5
> [  873.380977] scsi6 : SBP-2 IEEE-1394
> [  873.381170] scsi7 : SBP-2 IEEE-1394
> [  874.013550] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
> [  874.030979] scsi 6:0:0:0: Direct-Access     WD       My Book          =
1028 PQ: 0 ANSI: 4
> [  874.031466] sd 6:0:0:0: Attached scsi generic sg2 type 0
> [  874.037528] sd 6:0:0:0: [sdb] 2930277168 512-byte logical blocks: (1.5=
0 TB/1.36 TiB)
> [  874.041551] sd 6:0:0:0: [sdb] Write Protect is off
> [  874.041604] sd 6:0:0:0: [sdb] Mode Sense: 10 00 00 00
> [  874.044787] sd 6:0:0:0: [sdb] Cache data unavailable
> [  874.044840] sd 6:0:0:0: [sdb] Assuming drive cache: write through
> [  874.059311] sd 6:0:0:0: [sdb] Cache data unavailable
> [  874.059363] sd 6:0:0:0: [sdb] Assuming drive cache: write through
> [  874.077556]  sdb: sdb1
> [  874.112345] sd 6:0:0:0: [sdb] Cache data unavailable
> [  874.112408] sd 6:0:0:0: [sdb] Assuming drive cache: write through
> [  874.112480] sd 6:0:0:0: [sdb] Attached SCSI disk
> [  875.990402] firewire_sbp2: fw1.1: logged in to LUN 0001 (0 retries)
> [  876.130432] scsi 7:0:0:1: Enclosure         WD       My Book Device   =
     PQ: 0 ANSI: 4
> [  876.130790] scsi 7:0:0:1: Attached scsi generic sg3 type 13
> [  876.135021] ses 7:0:0:1: Attached Enclosure device
> [  892.741487] sd 6:0:0:0: [sdb] Stopping disk
> [  892.780452] sd 6:0:0:0: [sdb] START_STOP FAILED
> [  892.780460] sd 6:0:0:0: [sdb]  Result: hostbyte=3DDID_BUS_BUSY driverb=
yte=3DDRIVER_OK
> [  892.780637] firewire_sbp2: released fw1.0, target 6:0:0
> [  892.781749] firewire_sbp2: released fw1.1, target 7:0:0



--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- =3D-=3D--
http://arcgraph.de/sr/

