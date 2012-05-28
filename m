Date: Mon, 28 May 2012 12:21:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access
	failure in SClk domain
Message-ID: <20120528122131.0d7a6edc@stein>
In-Reply-To: <20120528093900.21d5cfc5@stein>
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
	<4FC25F00.3040409@ladisch.de> <20120528020632.48b4db20@stein>
	<20120528093900.21d5cfc5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

On May 28 Stefan Richter wrote:
[having a remote phy plugged in before requesting to enable the local
phy--link interface]
> so far is the only known, reproducible way to get the PHY-link interface
> operational.
> 
> --------
> 
> Apparently there are more ways:
> https://bugzilla.kernel.org/show_bug.cgi?id=43247#c5
> "If the OS has entered the suspend mode, the 1394 device can work after
> the OS resume" with Fedora 16 kernel 3.3.y.
> 
> If I understand correctly, even suspend -> resume -> power off -> power on
> -> plug in 1394 device gets it to work.

Corrections:
  - The latter sequence does not work (or at least does not work
    repeatedly).
  - Like we have seen in some earlier discussion, the issue may not
    be black-or-white PHY-link interface off-or-on, because /some/
    DMAs actually do work in the situations where a remote node is
    not fully accessible.

Quoting bugzilla below.

======================================================================

https://bugzilla.kernel.org/show_bug.cgi?id=43247

--- Comment #10 from jennifer <jennifer.li@o2micro.com>  2012-05-28 08:54:28 ---
(In reply to comment #5)
> -Update information-
> 
> If the OS has entered the suspend mode, the 1394 device can work after the OS
> resume.
> OS: Fedora 16
> Kernel: 3.3.5 or 3.3.7
> 
> Steps:
> 1. Suspend
> 2. Resume.
> 3. Plug in the 1394 device and the 1394 device is workable.
>  

Sorry, this process was wrong. When we power off and restart the notebook, the
1394 device still unrecognized.
> Steps:
> 1. Suspend
> 2. Resume.
> 3. Power off the notebook
> 4. Power on the notebook
> 5. Enter Fedora 16 and plug in 1394 device. The 1394 device is work.  

I have get the messages from Fedora16+3.3.7kernel. Please see the messages
file. 

Message Test process:
1. Boot into Fedora16+3.3.7kernel
2. Plug in the 1394 Harddisk
3. 1394 HD was unrecognized.
4. Plug out the 1394 HD.
5. Suspend
6. Resume
7. Plug in the 1394 Harddisk
8. 1394 HD was recognized.
9. Eject the 1394 HD.
10. Plug in the SD card and copy file to SD card.

--- Comment #11 from jennifer <jennifer.li@o2micro.com>  2012-05-28 08:55:48 ---
Created an attachment (id=73443)
 --> (https://bugzilla.kernel.org/attachment.cgi?id=73443)  

======================================================================

I am including  attachment 73443 filtered through "grep kernel:" for
convenience of the list subscribers.

Again, the particular mode of how the 1394 disk is not recognized is
puzzling:  The stack gets as far as
[  100.208826] firewire_core: created device fw1: GUID 0030e001e0019305, S400
[  100.208831] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  100.242822] scsi6 : SBP-2 IEEE-1394
which means that the phy--link interface actually is operational, but
then there is nothing following up --- not even a login timeout message
from firewire-sbp2.

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

May 28 16:33:14 localhost kernel: Kernel logging (proc) stopped.
May 28 16:34:03 localhost kernel: imklog 5.8.5, log source = /proc/kmsg started.
May 28 16:34:03 localhost kernel: [    0.000000] Initializing cgroup subsys cpuset
May 28 16:34:03 localhost kernel: [    0.000000] Initializing cgroup subsys cpu
May 28 16:34:03 localhost kernel: [    0.000000] Linux version 3.3.7 (root@localhost.localdomain) (gcc version 4.6.3 20120306 (Red Hat 4.6.3-2) (GCC) ) #1 SMP Fri May 25 14:13:52 CST 2012
May 28 16:34:03 localhost kernel: [    0.000000] BIOS-provided physical RAM map:
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000000000000 - 000000000009a800 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 000000000009a800 - 00000000000a0000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000000e0000 - 0000000000100000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000000100000 - 0000000020000000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000020000000 - 0000000020200000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000020200000 - 0000000040000000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000040000000 - 0000000040200000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000040200000 - 00000000caa85000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000caa85000 - 00000000caac9000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000caac9000 - 00000000cadb7000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000cadb7000 - 00000000cade7000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000cade7000 - 00000000cafe7000 (ACPI NVS)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000cafe7000 - 00000000cafff000 (ACPI data)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000cafff000 - 00000000cb000000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000cb800000 - 00000000cfa00000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000fed1c000 - 00000000fed20000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 00000000ffc00000 - 00000000ffc20000 (reserved)
May 28 16:34:03 localhost kernel: [    0.000000]  BIOS-e820: 0000000100000000 - 000000012f000000 (usable)
May 28 16:34:03 localhost kernel: [    0.000000] Notice: NX (Execute Disable) protection cannot be enabled: non-PAE kernel!
May 28 16:34:03 localhost kernel: [    0.000000] DMI 2.6 present.
May 28 16:34:03 localhost kernel: [    0.000000] last_pfn = 0xcb000 max_arch_pfn = 0x100000
May 28 16:34:03 localhost kernel: [    0.000000] x86 PAT enabled: cpu 0, old 0x7040600070406, new 0x7010600070106
May 28 16:34:03 localhost kernel: [    0.000000] total RAM covered: 4000M
May 28 16:34:03 localhost kernel: [    0.000000] Found optimal setting for mtrr clean up
May 28 16:34:03 localhost kernel: [    0.000000]  gran_size: 64K 	chunk_size: 32M 	num_reg: 8  	lose cover RAM: 0G
May 28 16:34:03 localhost kernel: [    0.000000] found SMP MP-table at [c00f2010] f2010
May 28 16:34:03 localhost kernel: [    0.000000] init_memory_mapping: 0000000000000000-00000000373fe000
May 28 16:34:03 localhost kernel: [    0.000000] RAMDISK: 360b0000 - 37050000
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: RSDP 000fe300 00024 (v02 DELL  )
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: XSDT caffde18 00074 (v01 DELL    CBX3    06222004 MSFT 00010013)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: FACP caf87d98 000F4 (v04 DELL    CBX3    06222004 MSFT 00010013)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI Warning: 32/64 FACS address mismatch in FADT - two FACS tables! (20120111/tbfadt-378)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI Warning: 32/64X FACS address mismatch in FADT - 0xCAFE4E40/0x00000000CAFE4D40, using 32 (20120111/tbfadt-502)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: DSDT caf7e018 0864E (v02 INT430 SYSFexxx 00001001 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: FACS cafe4e40 00040
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: APIC caffcf18 000CC (v02 DELL    CBX3    06222004 MSFT 00010013)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: TCPA cafe5d18 00032 (v02                 00000000      00000000)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: MCFG cafe5c98 0003C (v01 DELL   SNDYBRDG 06222004 MSFT 00000097)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: HPET cafe5c18 00038 (v01 A M I   PCHHPET 06222004 AMI. 00000003)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: BOOT cafe5b98 00028 (v01 DELL   CBX3     06222004 AMI  00010013)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: SSDT caf7d818 007C2 (v01  PmRef  Cpu0Ist 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: SSDT caf7c018 00996 (v01  PmRef    CpuPm 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: DMAR caf87c18 000E8 (v01 INTEL      SNB  00000001 INTL 00000001)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: SLIC caf88a18 00176 (v03 DELL    CBX3    06222004 MSFT 00010013)
May 28 16:34:03 localhost kernel: [    0.000000] 2364MB HIGHMEM available.
May 28 16:34:03 localhost kernel: [    0.000000] 883MB LOWMEM available.
May 28 16:34:03 localhost kernel: [    0.000000]   mapped low ram: 0 - 373fe000
May 28 16:34:03 localhost kernel: [    0.000000]   low ram: 0 - 373fe000
May 28 16:34:03 localhost kernel: [    0.000000] Zone PFN ranges:
May 28 16:34:03 localhost kernel: [    0.000000]   DMA      0x00000010 -> 0x00001000
May 28 16:34:03 localhost kernel: [    0.000000]   Normal   0x00001000 -> 0x000373fe
May 28 16:34:03 localhost kernel: [    0.000000]   HighMem  0x000373fe -> 0x000cb000
May 28 16:34:03 localhost kernel: [    0.000000] Movable zone start PFN for each node
May 28 16:34:03 localhost kernel: [    0.000000] Early memory PFN ranges
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x00000010 -> 0x0000009a
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x00000100 -> 0x00020000
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x00020200 -> 0x00040000
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x00040200 -> 0x000caa85
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x000caac9 -> 0x000cadb7
May 28 16:34:03 localhost kernel: [    0.000000]     0: 0x000cafff -> 0x000cb000
May 28 16:34:03 localhost kernel: [    0.000000] Using APIC driver default
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: PM-Timer IO Port: 0x408
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x01] lapic_id[0x00] enabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x02] lapic_id[0x02] enabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x03] lapic_id[0x01] enabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x04] lapic_id[0x03] enabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x05] lapic_id[0x04] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x06] lapic_id[0x05] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x07] lapic_id[0x06] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x08] lapic_id[0x07] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x09] lapic_id[0x08] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0a] lapic_id[0x09] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0b] lapic_id[0x0a] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0c] lapic_id[0x0b] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0d] lapic_id[0x0c] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0e] lapic_id[0x0d] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x0f] lapic_id[0x0e] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: LAPIC (acpi_id[0x10] lapic_id[0x0f] disabled)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: IOAPIC (id[0x02] address[0xfec00000] gsi_base[0])
May 28 16:34:03 localhost kernel: [    0.000000] IOAPIC[0]: apic_id 2, version 32, address 0xfec00000, GSI 0-23
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
May 28 16:34:03 localhost kernel: [    0.000000] Using ACPI (MADT) for SMP configuration information
May 28 16:34:03 localhost kernel: [    0.000000] ACPI: HPET id: 0x8086a701 base: 0xfed00000
May 28 16:34:03 localhost kernel: [    0.000000] SMP: Allowing 16 CPUs, 12 hotplug CPUs
May 28 16:34:03 localhost kernel: [    0.000000] PM: Registered nosave memory: 000000000009a000 - 000000000009b000
May 28 16:34:03 localhost kernel: [    0.000000] PM: Registered nosave memory: 000000000009b000 - 00000000000a0000
May 28 16:34:03 localhost kernel: [    0.000000] PM: Registered nosave memory: 00000000000a0000 - 00000000000e0000
May 28 16:34:03 localhost kernel: [    0.000000] PM: Registered nosave memory: 00000000000e0000 - 0000000000100000
May 28 16:34:03 localhost kernel: [    0.000000] PM: Registered nosave memory: 0000000020000000 - 0000000020200000
May 28 16:34:03 localhost kernel: [    0.000000] Allocating PCI resources starting at cfa00000 (gap: cfa00000:2f31c000)
May 28 16:34:03 localhost kernel: [    0.000000] Booting paravirtualized kernel on bare hardware
May 28 16:34:03 localhost kernel: [    0.000000] setup_percpu: NR_CPUS:32 nr_cpumask_bits:32 nr_cpu_ids:16 nr_node_ids:1
May 28 16:34:03 localhost kernel: [    0.000000] PERCPU: Embedded 13 pages/cpu @f731b000 s31040 r0 d22208 u53248
May 28 16:34:03 localhost kernel: [    0.000000] Built 1 zonelists in Zone order, mobility grouping on.  Total pages: 823197
May 28 16:34:03 localhost kernel: [    0.000000] Kernel command line: BOOT_IMAGE=/vmlinuz-3.3.7 root=/dev/mapper/VolGroup-lv_root ro rd.md=0 rd.dm=0 rd.lvm.lv=VolGroup/lv_swap KEYTABLE=us quiet SYSFONT=latarcyrheb-sun16 rhgb rd.lvm.lv=VolGroup/lv_root rd.luks=0 LANG=en_US.UTF-8
May 28 16:34:03 localhost kernel: [    0.000000] PID hash table entries: 4096 (order: 2, 16384 bytes)
May 28 16:34:03 localhost kernel: [    0.000000] Dentry cache hash table entries: 131072 (order: 7, 524288 bytes)
May 28 16:34:03 localhost kernel: [    0.000000] Inode-cache hash table entries: 65536 (order: 6, 262144 bytes)
May 28 16:34:03 localhost kernel: [    0.000000] Initializing CPU#0
May 28 16:34:03 localhost kernel: [    0.000000] xsave/xrstor: enabled xstate_bv 0x7, cntxt size 0x340
May 28 16:34:03 localhost kernel: [    0.000000] allocated 6651776 bytes of page_cgroup
May 28 16:34:03 localhost kernel: [    0.000000] please try 'cgroup_disable=memory' option if you don't want memory cgroups
May 28 16:34:03 localhost kernel: [    0.000000] Initializing HighMem for node 0 (000373fe:000cb000)
May 28 16:34:03 localhost kernel: [    0.000000] Memory: 3259028k/3325952k available (5327k kernel code, 59748k reserved, 2572k data, 616k init, 2416088k highmem)
May 28 16:34:03 localhost kernel: [    0.000000] virtual kernel memory layout:
May 28 16:34:03 localhost kernel: [    0.000000]     fixmap  : 0xffa96000 - 0xfffff000   (5540 kB)
May 28 16:34:03 localhost kernel: [    0.000000]     pkmap   : 0xff400000 - 0xff800000   (4096 kB)
May 28 16:34:03 localhost kernel: [    0.000000]     vmalloc : 0xf7bfe000 - 0xff3fe000   ( 120 MB)
May 28 16:34:03 localhost kernel: [    0.000000]     lowmem  : 0xc0000000 - 0xf73fe000   ( 883 MB)
May 28 16:34:03 localhost kernel: [    0.000000]       .init : 0xc0bb7000 - 0xc0c51000   ( 616 kB)
May 28 16:34:03 localhost kernel: [    0.000000]       .data : 0xc0933cdf - 0xc0bb6e40   (2572 kB)
May 28 16:34:03 localhost kernel: [    0.000000]       .text : 0xc0400000 - 0xc0933cdf   (5327 kB)
May 28 16:34:03 localhost kernel: [    0.000000] Checking if this processor honours the WP bit even in supervisor mode...Ok.
May 28 16:34:03 localhost kernel: [    0.000000] SLUB: Genslabs=15, HWalign=64, Order=0-3, MinObjects=0, CPUs=16, Nodes=1
May 28 16:34:03 localhost kernel: [    0.000000] Hierarchical RCU implementation.
May 28 16:34:03 localhost kernel: [    0.000000] NR_IRQS:2304 nr_irqs:808 16
May 28 16:34:03 localhost kernel: [    0.000000] Extended CMOS year: 2000
May 28 16:34:03 localhost kernel: [    0.000000] Console: colour VGA+ 80x25
May 28 16:34:03 localhost kernel: [    0.000000] console [tty0] enabled
May 28 16:34:03 localhost kernel: [    0.000000] Fast TSC calibration using PIT
May 28 16:34:03 localhost kernel: [    0.001000] Detected 2494.072 MHz processor.
May 28 16:34:03 localhost kernel: [    0.000002] Calibrating delay loop (skipped), value calculated using timer frequency.. 4988.14 BogoMIPS (lpj=2494072)
May 28 16:34:03 localhost kernel: [    0.000005] pid_max: default: 32768 minimum: 301
May 28 16:34:03 localhost kernel: [    0.000030] Security Framework initialized
May 28 16:34:03 localhost kernel: [    0.000035] SELinux:  Initializing.
May 28 16:34:03 localhost kernel: [    0.000079] Mount-cache hash table entries: 512
May 28 16:34:03 localhost kernel: [    0.000196] Initializing cgroup subsys cpuacct
May 28 16:34:03 localhost kernel: [    0.000198] Initializing cgroup subsys memory
May 28 16:34:03 localhost kernel: [    0.000204] Initializing cgroup subsys devices
May 28 16:34:03 localhost kernel: [    0.000206] Initializing cgroup subsys freezer
May 28 16:34:03 localhost kernel: [    0.000208] Initializing cgroup subsys net_cls
May 28 16:34:03 localhost kernel: [    0.000209] Initializing cgroup subsys blkio
May 28 16:34:03 localhost kernel: [    0.000213] Initializing cgroup subsys perf_event
May 28 16:34:03 localhost kernel: [    0.000235] CPU: Physical Processor ID: 0
May 28 16:34:03 localhost kernel: [    0.000236] CPU: Processor Core ID: 0
May 28 16:34:03 localhost kernel: [    0.000240] ENERGY_PERF_BIAS: Set to 'normal', was 'performance'
May 28 16:34:03 localhost kernel: [    0.000240] ENERGY_PERF_BIAS: View and update with x86_energy_perf_policy(8)
May 28 16:34:03 localhost kernel: [    0.000243] mce: CPU supports 7 MCE banks
May 28 16:34:03 localhost kernel: [    0.000254] CPU0: Thermal monitoring enabled (TM1)
May 28 16:34:03 localhost kernel: [    0.000259] using mwait in idle threads.
May 28 16:34:03 localhost kernel: [    0.001277] ACPI: Core revision 20120111
May 28 16:34:03 localhost kernel: [    0.006393] ftrace: allocating 21854 entries in 43 pages
May 28 16:34:03 localhost kernel: [    0.017807] Overriding APIC driver with bigsmp
May 28 16:34:03 localhost kernel: [    0.017810] Enabling APIC mode:  Physflat.  Using 1 I/O APICs
May 28 16:34:03 localhost kernel: [    0.018049] Leaving ESR disabled.
May 28 16:34:03 localhost kernel: [    0.018229] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
May 28 16:34:03 localhost kernel: [    0.028217] CPU0: Intel(R) Core(TM) i5-2520M CPU @ 2.50GHz stepping 07
May 28 16:34:03 localhost kernel: [    0.129204] Performance Events: PEBS fmt1+, SandyBridge events, Intel PMU driver.
May 28 16:34:03 localhost kernel: [    0.129208] PEBS disabled due to CPU errata.
May 28 16:34:03 localhost kernel: [    0.129211] ... version:                3
May 28 16:34:03 localhost kernel: [    0.129212] ... bit width:              48
May 28 16:34:03 localhost kernel: [    0.129213] ... generic registers:      4
May 28 16:34:03 localhost kernel: [    0.129214] ... value mask:             0000ffffffffffff
May 28 16:34:03 localhost kernel: [    0.129215] ... max period:             000000007fffffff
May 28 16:34:03 localhost kernel: [    0.129216] ... fixed-purpose events:   3
May 28 16:34:03 localhost kernel: [    0.129217] ... event mask:             000000070000000f
May 28 16:34:03 localhost kernel: [    0.129409] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:34:03 localhost kernel: [    0.129479] Booting Node   0, Processors  #1
May 28 16:34:03 localhost kernel: [    0.139687] Initializing CPU#1
May 28 16:34:03 localhost kernel: [    0.140473] Leaving ESR disabled.
May 28 16:34:03 localhost kernel: [    0.160574] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:34:03 localhost kernel: [    0.160638]  #2
May 28 16:34:03 localhost kernel: [    0.170964] Initializing CPU#2
May 28 16:34:03 localhost kernel: [    0.171732] Leaving ESR disabled.
May 28 16:34:03 localhost kernel: [    0.191834] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:34:03 localhost kernel: [    0.191905]  #3
May 28 16:34:03 localhost kernel: [    0.202212] Initializing CPU#3
May 28 16:34:03 localhost kernel: [    0.202999] Leaving ESR disabled.
May 28 16:34:03 localhost kernel: [    0.223098] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:34:03 localhost kernel: [    0.223121] Brought up 4 CPUs
May 28 16:34:03 localhost kernel: [    0.223123] Total of 4 processors activated (19952.57 BogoMIPS).
May 28 16:34:03 localhost kernel: [    0.226421] devtmpfs: initialized
May 28 16:34:03 localhost kernel: [    0.226542] PM: Registering ACPI NVS region at cade7000 (2097152 bytes)
May 28 16:34:03 localhost kernel: [    0.227318] atomic64 test passed for i586+ platform with CX8 and with SSE
May 28 16:34:03 localhost kernel: [    0.227347] RTC time: 16:33:35, date: 05/28/12
May 28 16:34:03 localhost kernel: [    0.227380] NET: Registered protocol family 16
May 28 16:34:03 localhost kernel: [    0.227512] ACPI FADT declares the system doesn't support PCIe ASPM, so disable it
May 28 16:34:03 localhost kernel: [    0.227514] ACPI: bus type pci registered
May 28 16:34:03 localhost kernel: [    0.227573] PCI: MMCONFIG for domain 0000 [bus 00-3f] at [mem 0xf8000000-0xfbffffff] (base 0xf8000000)
May 28 16:34:03 localhost kernel: [    0.227576] PCI: not using MMCONFIG
May 28 16:34:03 localhost kernel: [    0.227627] PCI: PCI BIOS revision 2.10 entry at 0xfce72, last bus=17
May 28 16:34:03 localhost kernel: [    0.227628] PCI: Using configuration type 1 for base access
May 28 16:34:03 localhost kernel: [    0.227635] dmi type 0xB1 record - unknown flag
May 28 16:34:03 localhost kernel: [    0.228417] bio: create slab <bio-0> at 0
May 28 16:34:03 localhost kernel: [    0.228477] ACPI: Added _OSI(Module Device)
May 28 16:34:03 localhost kernel: [    0.228478] ACPI: Added _OSI(Processor Device)
May 28 16:34:03 localhost kernel: [    0.228480] ACPI: Added _OSI(3.0 _SCP Extensions)
May 28 16:34:03 localhost kernel: [    0.228481] ACPI: Added _OSI(Processor Aggregator Device)
May 28 16:34:03 localhost kernel: [    0.236110] [Firmware Bug]: ACPI: BIOS _OSI(Linux) query ignored
May 28 16:34:03 localhost kernel: [    0.269345] ACPI: SSDT cadd7718 0067C (v01  PmRef  Cpu0Cst 00003001 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.269639] ACPI: Dynamic OEM Table Load:
May 28 16:34:03 localhost kernel: [    0.269642] ACPI: SSDT   (null) 0067C (v01  PmRef  Cpu0Cst 00003001 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.272241] ACPI: SSDT cadd8a98 00303 (v01  PmRef    ApIst 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.272563] ACPI: Dynamic OEM Table Load:
May 28 16:34:03 localhost kernel: [    0.272565] ACPI: SSDT   (null) 00303 (v01  PmRef    ApIst 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.275113] ACPI: SSDT cadd6d98 00119 (v01  PmRef    ApCst 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.275396] ACPI: Dynamic OEM Table Load:
May 28 16:34:03 localhost kernel: [    0.275398] ACPI: SSDT   (null) 00119 (v01  PmRef    ApCst 00003000 INTL 20090903)
May 28 16:34:03 localhost kernel: [    0.296053] ACPI: Interpreter enabled
May 28 16:34:03 localhost kernel: [    0.296059] ACPI: (supports S0 S3 S4 S5)
May 28 16:34:03 localhost kernel: [    0.296077] ACPI: Using IOAPIC for interrupt routing
May 28 16:34:03 localhost kernel: [    0.296092] PCI: MMCONFIG for domain 0000 [bus 00-3f] at [mem 0xf8000000-0xfbffffff] (base 0xf8000000)
May 28 16:34:03 localhost kernel: [    0.296434] PCI: MMCONFIG at [mem 0xf8000000-0xfbffffff] reserved in ACPI motherboard resources
May 28 16:34:03 localhost kernel: [    0.296436] PCI: Using MMCONFIG for extended config space
May 28 16:34:03 localhost kernel: [    0.434113] ACPI: EC: GPE = 0x10, I/O: command/status = 0x934, data = 0x930
May 28 16:34:03 localhost kernel: [    0.439862] ACPI: No dock devices found.
May 28 16:34:03 localhost kernel: [    0.439868] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
May 28 16:34:03 localhost kernel: [    0.440164] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-3e])
May 28 16:34:03 localhost kernel: [    0.440640] pci_root PNP0A08:00: host bridge window [io  0x0000-0x0cf7]
May 28 16:34:03 localhost kernel: [    0.440642] pci_root PNP0A08:00: host bridge window [io  0x0d00-0xffff]
May 28 16:34:03 localhost kernel: [    0.440644] pci_root PNP0A08:00: host bridge window [mem 0x000a0000-0x000bffff]
May 28 16:34:03 localhost kernel: [    0.440647] pci_root PNP0A08:00: host bridge window [mem 0xcfa00000-0xfeafffff]
May 28 16:34:03 localhost kernel: [    0.440649] pci_root PNP0A08:00: host bridge window [mem 0xfed40000-0xfed44fff]
May 28 16:34:03 localhost kernel: [    0.440677] PCI host bridge to bus 0000:00
May 28 16:34:03 localhost kernel: [    0.440679] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7]
May 28 16:34:03 localhost kernel: [    0.440680] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff]
May 28 16:34:03 localhost kernel: [    0.440682] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff]
May 28 16:34:03 localhost kernel: [    0.440684] pci_bus 0000:00: root bus resource [mem 0xcfa00000-0xfeafffff]
May 28 16:34:03 localhost kernel: [    0.440686] pci_bus 0000:00: root bus resource [mem 0xfed40000-0xfed44fff]
May 28 16:34:03 localhost kernel: [    0.442441] pci 0000:00:1c.0: PCI bridge to [bus 01-01]
May 28 16:34:03 localhost kernel: [    0.445892] pci 0000:00:1c.1: PCI bridge to [bus 02-02]
May 28 16:34:03 localhost kernel: [    0.445980] pci 0000:00:1c.2: PCI bridge to [bus 03-08]
May 28 16:34:03 localhost kernel: [    0.448818] pci 0000:00:1c.5: PCI bridge to [bus 09-09]
May 28 16:34:03 localhost kernel: [    0.450786] pci 0000:00:1c.6: PCI bridge to [bus 0a-11]
May 28 16:34:03 localhost kernel: [    0.451197]  pci0000:00: Requesting ACPI _OSC control (0x1d)
May 28 16:34:03 localhost kernel: [    0.451229]  pci0000:00: ACPI _OSC request failed (AE_ERROR), returned control mask: 0x1d
May 28 16:34:03 localhost kernel: [    0.451230] ACPI _OSC control for PCIe not granted, disabling ASPM
May 28 16:34:03 localhost kernel: [    0.454055] ACPI: PCI Interrupt Link [LNKA] (IRQs 1 3 4 5 6 7 10 12 14 15) *11
May 28 16:34:03 localhost kernel: [    0.454095] ACPI: PCI Interrupt Link [LNKB] (IRQs 1 3 4 5 6 7 11 12 14 15) *10
May 28 16:34:03 localhost kernel: [    0.454132] ACPI: PCI Interrupt Link [LNKC] (IRQs 1 3 4 *5 6 7 10 12 14 15)
May 28 16:34:03 localhost kernel: [    0.454168] ACPI: PCI Interrupt Link [LNKD] (IRQs 1 3 4 5 6 7 *11 12 14 15)
May 28 16:34:03 localhost kernel: [    0.454205] ACPI: PCI Interrupt Link [LNKE] (IRQs 1 3 4 5 6 7 10 12 14 15) *0, disabled.
May 28 16:34:03 localhost kernel: [    0.454241] ACPI: PCI Interrupt Link [LNKF] (IRQs 1 3 4 5 6 7 11 12 14 15) *0, disabled.
May 28 16:34:03 localhost kernel: [    0.454278] ACPI: PCI Interrupt Link [LNKG] (IRQs 1 *3 4 5 6 7 10 12 14 15)
May 28 16:34:03 localhost kernel: [    0.454314] ACPI: PCI Interrupt Link [LNKH] (IRQs 1 3 4 5 6 7 11 12 14 15) *0, disabled.
May 28 16:34:03 localhost kernel: [    0.454378] vgaarb: device added: PCI:0000:00:02.0,decodes=io+mem,owns=io+mem,locks=none
May 28 16:34:03 localhost kernel: [    0.454384] vgaarb: loaded
May 28 16:34:03 localhost kernel: [    0.454385] vgaarb: bridge control possible 0000:00:02.0
May 28 16:34:03 localhost kernel: [    0.454451] SCSI subsystem initialized
May 28 16:34:03 localhost kernel: [    0.454512] usbcore: registered new interface driver usbfs
May 28 16:34:03 localhost kernel: [    0.454522] usbcore: registered new interface driver hub
May 28 16:34:03 localhost kernel: [    0.454538] usbcore: registered new device driver usb
May 28 16:34:03 localhost kernel: [    0.454580] PCI: Using ACPI for IRQ routing
May 28 16:34:03 localhost kernel: [    0.455614] NetLabel: Initializing
May 28 16:34:03 localhost kernel: [    0.455616] NetLabel:  domain hash size = 128
May 28 16:34:03 localhost kernel: [    0.455617] NetLabel:  protocols = UNLABELED CIPSOv4
May 28 16:34:03 localhost kernel: [    0.455625] NetLabel:  unlabeled traffic allowed by default
May 28 16:34:03 localhost kernel: [    0.455636] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0, 0, 0, 0, 0, 0
May 28 16:34:03 localhost kernel: [    0.455641] hpet0: 8 comparators, 64-bit 14.318180 MHz counter
May 28 16:34:03 localhost kernel: [    0.457658] Switching to clocksource hpet
May 28 16:34:03 localhost kernel: [    0.463367] pnp: PnP ACPI init
May 28 16:34:03 localhost kernel: [    0.463381] ACPI: bus type pnp registered
May 28 16:34:03 localhost kernel: [    0.463891] system 00:03: [mem 0xfed00000-0xfed003ff] has been reserved
May 28 16:34:03 localhost kernel: [    0.463989] system 00:05: [io  0x0680-0x069f] has been reserved
May 28 16:34:03 localhost kernel: [    0.463991] system 00:05: [io  0x1000-0x100f] has been reserved
May 28 16:34:03 localhost kernel: [    0.463993] system 00:05: [io  0xffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.463995] system 00:05: [io  0xffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.463997] system 00:05: [io  0x0400-0x047f] has been reserved
May 28 16:34:03 localhost kernel: [    0.463999] system 00:05: [io  0x0500-0x057f] has been reserved
May 28 16:34:03 localhost kernel: [    0.464000] system 00:05: [io  0x164e-0x164f] has been reserved
May 28 16:34:03 localhost kernel: [    0.508954] system 00:0a: [mem 0xfed1c000-0xfed1ffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508956] system 00:0a: [mem 0xfed10000-0xfed17fff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508958] system 00:0a: [mem 0xfed18000-0xfed18fff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508960] system 00:0a: [mem 0xfed19000-0xfed19fff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508962] system 00:0a: [mem 0xf8000000-0xfbffffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508964] system 00:0a: [mem 0xfed20000-0xfed3ffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508966] system 00:0a: [mem 0xfed90000-0xfed93fff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508968] system 00:0a: [mem 0xfed45000-0xfed8ffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.508970] system 00:0a: [mem 0xff000000-0xffffffff] could not be reserved
May 28 16:34:03 localhost kernel: [    0.508972] system 00:0a: [mem 0xfee00000-0xfeefffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.588670] system 00:0c: [mem 0x20000000-0x201fffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.588672] system 00:0c: [mem 0x40000000-0x401fffff] has been reserved
May 28 16:34:03 localhost kernel: [    0.588681] pnp: PnP ACPI: found 13 devices
May 28 16:34:03 localhost kernel: [    0.588683] ACPI: ACPI bus type pnp unregistered
May 28 16:34:03 localhost kernel: [    0.625132] pci 0000:00:1c.0: PCI bridge to [bus 01-01]
May 28 16:34:03 localhost kernel: [    0.625149] pci 0000:00:1c.1: PCI bridge to [bus 02-02]
May 28 16:34:03 localhost kernel: [    0.625156] pci 0000:00:1c.1:   bridge window [mem 0xe3c00000-0xe3cfffff]
May 28 16:34:03 localhost kernel: [    0.625168] pci 0000:00:1c.2: PCI bridge to [bus 03-08]
May 28 16:34:03 localhost kernel: [    0.625172] pci 0000:00:1c.2:   bridge window [io  0x6000-0x6fff]
May 28 16:34:03 localhost kernel: [    0.625178] pci 0000:00:1c.2:   bridge window [mem 0xe3100000-0xe3afffff]
May 28 16:34:03 localhost kernel: [    0.625184] pci 0000:00:1c.2:   bridge window [mem 0xe1100000-0xe1afffff 64bit pref]
May 28 16:34:03 localhost kernel: [    0.625193] pci 0000:00:1c.5: PCI bridge to [bus 09-09]
May 28 16:34:03 localhost kernel: [    0.625199] pci 0000:00:1c.5:   bridge window [mem 0xe3b00000-0xe3bfffff]
May 28 16:34:03 localhost kernel: [    0.625208] pci 0000:00:1c.6: PCI bridge to [bus 0a-11]
May 28 16:34:03 localhost kernel: [    0.625211] pci 0000:00:1c.6:   bridge window [io  0x2000-0x5fff]
May 28 16:34:03 localhost kernel: [    0.625217] pci 0000:00:1c.6:   bridge window [mem 0xe2000000-0xe30fffff]
May 28 16:34:03 localhost kernel: [    0.625222] pci 0000:00:1c.6:   bridge window [mem 0xe0000000-0xe10fffff 64bit pref]
May 28 16:34:03 localhost kernel: [    0.625313] NET: Registered protocol family 2
May 28 16:34:03 localhost kernel: [    0.625350] IP route cache hash table entries: 32768 (order: 5, 131072 bytes)
May 28 16:34:03 localhost kernel: [    0.625412] TCP established hash table entries: 131072 (order: 8, 1048576 bytes)
May 28 16:34:03 localhost kernel: [    0.625620] TCP bind hash table entries: 65536 (order: 7, 524288 bytes)
May 28 16:34:03 localhost kernel: [    0.625711] TCP: Hash tables configured (established 131072 bind 65536)
May 28 16:34:03 localhost kernel: [    0.625712] TCP reno registered
May 28 16:34:03 localhost kernel: [    0.625715] UDP hash table entries: 512 (order: 2, 16384 bytes)
May 28 16:34:03 localhost kernel: [    0.625719] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes)
May 28 16:34:03 localhost kernel: [    0.625778] NET: Registered protocol family 1
May 28 16:34:03 localhost kernel: [    0.626093] Unpacking initramfs...
May 28 16:34:03 localhost kernel: [    0.919735] Freeing initrd memory: 16000k freed
May 28 16:34:03 localhost kernel: [    0.921759] DMAR: Host address width 36
May 28 16:34:03 localhost kernel: [    0.921762] DMAR: DRHD base: 0x000000fed90000 flags: 0x0
May 28 16:34:03 localhost kernel: [    0.921779] IOMMU 0: reg_base_addr fed90000 ver 1:0 cap c0000020e60262 ecap f0101a
May 28 16:34:03 localhost kernel: [    0.921781] DMAR: DRHD base: 0x000000fed91000 flags: 0x1
May 28 16:34:03 localhost kernel: [    0.921786] IOMMU 1: reg_base_addr fed91000 ver 1:0 cap c9008020660262 ecap f0105a
May 28 16:34:03 localhost kernel: [    0.921787] DMAR: RMRR base: 0x000000cadc6000 end: 0x000000cadd5fff
May 28 16:34:03 localhost kernel: [    0.921790] DMAR: RMRR base: 0x000000cb800000 end: 0x000000cf9fffff
May 28 16:34:03 localhost kernel: [    0.921798] Simple Boot Flag at 0xf3 set to 0x1
May 28 16:34:03 localhost kernel: [    0.922313] apm: BIOS not found.
May 28 16:34:03 localhost kernel: [    0.924578] audit: initializing netlink socket (disabled)
May 28 16:34:03 localhost kernel: [    0.924586] type=2000 audit(1338222815.754:1): initialized
May 28 16:34:03 localhost kernel: [    0.941522] highmem bounce pool size: 64 pages
May 28 16:34:03 localhost kernel: [    0.941526] HugeTLB registered 4 MB page size, pre-allocated 0 pages
May 28 16:34:03 localhost kernel: [    0.942922] VFS: Disk quotas dquot_6.5.2
May 28 16:34:03 localhost kernel: [    0.942967] Dquot-cache hash table entries: 1024 (order 0, 4096 bytes)
May 28 16:34:03 localhost kernel: [    0.943349] msgmni has been set to 1677
May 28 16:34:03 localhost kernel: [    0.943755] alg: No test for stdrng (krng)
May 28 16:34:03 localhost kernel: [    0.943761] NET: Registered protocol family 38
May 28 16:34:03 localhost kernel: [    0.943794] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 253)
May 28 16:34:03 localhost kernel: [    0.943815] io scheduler noop registered
May 28 16:34:03 localhost kernel: [    0.943817] io scheduler deadline registered
May 28 16:34:03 localhost kernel: [    0.943823] io scheduler cfq registered (default)
May 28 16:34:03 localhost kernel: [    0.944235] pci_hotplug: PCI Hot Plug PCI Core version: 0.5
May 28 16:34:03 localhost kernel: [    0.944251] pciehp: PCI Express Hot Plug Controller Driver version: 0.4
May 28 16:34:03 localhost kernel: [    0.944253] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
May 28 16:34:03 localhost kernel: [    0.944442] acpiphp: Slot [1] registered
May 28 16:34:03 localhost kernel: [    0.945138] ACPI: AC Adapter [AC] (on-line)
May 28 16:34:03 localhost kernel: [    0.945444] input: Lid Switch as /devices/LNXSYSTM:00/device:00/PNP0C0D:00/input/input0
May 28 16:34:03 localhost kernel: [    0.945942] ACPI: Lid Switch [LID]
May 28 16:34:03 localhost kernel: [    0.945974] input: Power Button as /devices/LNXSYSTM:00/device:00/PNP0C0C:00/input/input1
May 28 16:34:03 localhost kernel: [    0.945977] ACPI: Power Button [PBTN]
May 28 16:34:03 localhost kernel: [    0.946006] input: Sleep Button as /devices/LNXSYSTM:00/device:00/PNP0C0E:00/input/input2
May 28 16:34:03 localhost kernel: [    0.946008] ACPI: Sleep Button [SBTN]
May 28 16:34:03 localhost kernel: [    0.946037] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
May 28 16:34:03 localhost kernel: [    0.946039] ACPI: Power Button [PWRF]
May 28 16:34:03 localhost kernel: [    1.117918] thermal LNXTHERM:00: registered as thermal_zone0
May 28 16:34:03 localhost kernel: [    1.117920] ACPI: Thermal Zone [THM] (25 C)
May 28 16:34:03 localhost kernel: [    1.117938] GHES: HEST is not enabled!
May 28 16:34:03 localhost kernel: [    1.117949] isapnp: Scanning for PnP cards...
May 28 16:34:03 localhost kernel: [    1.126765] ACPI: Battery Slot [BAT0] (battery present)
May 28 16:34:03 localhost kernel: [    1.474457] isapnp: No Plug & Play device found
May 28 16:34:03 localhost kernel: [    1.474535] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
May 28 16:34:03 localhost kernel: [    1.475029] Non-volatile memory driver v1.3
May 28 16:34:03 localhost kernel: [    1.475031] Linux agpgart interface v0.103
May 28 16:34:03 localhost kernel: [    1.475114] agpgart-intel 0000:00:00.0: Intel Sandybridge Chipset
May 28 16:34:03 localhost kernel: [    1.475170] agpgart-intel 0000:00:00.0: detected gtt size: 2097152K total, 262144K mappable
May 28 16:34:03 localhost kernel: [    1.476029] agpgart-intel 0000:00:00.0: detected 65536K stolen memory
May 28 16:34:03 localhost kernel: [    1.476136] agpgart-intel 0000:00:00.0: AGP aperture is 256M @ 0xd0000000
May 28 16:34:03 localhost kernel: [    1.476838] loop: module loaded
May 28 16:34:03 localhost kernel: [    1.476961] ahci: SSS flag set, parallel bus scan disabled
May 28 16:34:03 localhost kernel: [    1.487435] ahci 0000:00:1f.2: AHCI 0001.0300 32 slots 6 ports 6 Gbps 0x3b impl SATA mode
May 28 16:34:03 localhost kernel: [    1.487438] ahci 0000:00:1f.2: flags: 64bit ncq sntf stag pm led clo pio slum part ems sxs apst 
May 28 16:34:03 localhost kernel: [    1.495790] scsi0 : ahci
May 28 16:34:03 localhost kernel: [    1.495855] scsi1 : ahci
May 28 16:34:03 localhost kernel: [    1.495910] scsi2 : ahci
May 28 16:34:03 localhost kernel: [    1.495963] scsi3 : ahci
May 28 16:34:03 localhost kernel: [    1.496017] scsi4 : ahci
May 28 16:34:03 localhost kernel: [    1.496070] scsi5 : ahci
May 28 16:34:03 localhost kernel: [    1.496396] ata1: SATA max UDMA/133 abar m2048@0xe3d20000 port 0xe3d20100 irq 40
May 28 16:34:03 localhost kernel: [    1.496399] ata2: SATA max UDMA/133 abar m2048@0xe3d20000 port 0xe3d20180 irq 40
May 28 16:34:03 localhost kernel: [    1.496400] ata3: DUMMY
May 28 16:34:03 localhost kernel: [    1.496403] ata4: SATA max UDMA/133 abar m2048@0xe3d20000 port 0xe3d20280 irq 40
May 28 16:34:03 localhost kernel: [    1.496406] ata5: SATA max UDMA/133 abar m2048@0xe3d20000 port 0xe3d20300 irq 40
May 28 16:34:03 localhost kernel: [    1.496409] ata6: SATA max UDMA/133 abar m2048@0xe3d20000 port 0xe3d20380 irq 40
May 28 16:34:03 localhost kernel: [    1.496471] Fixed MDIO Bus: probed
May 28 16:34:03 localhost kernel: [    1.496519] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
May 28 16:34:03 localhost kernel: [    1.496543] ehci_hcd 0000:00:1a.0: EHCI Host Controller
May 28 16:34:03 localhost kernel: [    1.496596] ehci_hcd 0000:00:1a.0: new USB bus registered, assigned bus number 1
May 28 16:34:03 localhost kernel: [    1.496616] ehci_hcd 0000:00:1a.0: debug port 2
May 28 16:34:03 localhost kernel: [    1.500519] ehci_hcd 0000:00:1a.0: irq 16, io mem 0xe3d50000
May 28 16:34:03 localhost kernel: [    1.506375] ehci_hcd 0000:00:1a.0: USB 2.0 started, EHCI 1.00
May 28 16:34:03 localhost kernel: [    1.506417] usb usb1: New USB device found, idVendor=1d6b, idProduct=0002
May 28 16:34:03 localhost kernel: [    1.506418] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
May 28 16:34:03 localhost kernel: [    1.506420] usb usb1: Product: EHCI Host Controller
May 28 16:34:03 localhost kernel: [    1.506422] usb usb1: Manufacturer: Linux 3.3.7 ehci_hcd
May 28 16:34:03 localhost kernel: [    1.506423] usb usb1: SerialNumber: 0000:00:1a.0
May 28 16:34:03 localhost kernel: [    1.506512] hub 1-0:1.0: USB hub found
May 28 16:34:03 localhost kernel: [    1.506516] hub 1-0:1.0: 2 ports detected
May 28 16:34:03 localhost kernel: [    1.506577] ehci_hcd 0000:00:1d.0: EHCI Host Controller
May 28 16:34:03 localhost kernel: [    1.506612] ehci_hcd 0000:00:1d.0: new USB bus registered, assigned bus number 2
May 28 16:34:03 localhost kernel: [    1.506631] ehci_hcd 0000:00:1d.0: debug port 2
May 28 16:34:03 localhost kernel: [    1.510517] ehci_hcd 0000:00:1d.0: irq 17, io mem 0xe3d30000
May 28 16:34:03 localhost kernel: [    1.516363] ehci_hcd 0000:00:1d.0: USB 2.0 started, EHCI 1.00
May 28 16:34:03 localhost kernel: [    1.516397] usb usb2: New USB device found, idVendor=1d6b, idProduct=0002
May 28 16:34:03 localhost kernel: [    1.516399] usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
May 28 16:34:03 localhost kernel: [    1.516400] usb usb2: Product: EHCI Host Controller
May 28 16:34:03 localhost kernel: [    1.516402] usb usb2: Manufacturer: Linux 3.3.7 ehci_hcd
May 28 16:34:03 localhost kernel: [    1.516403] usb usb2: SerialNumber: 0000:00:1d.0
May 28 16:34:03 localhost kernel: [    1.516484] hub 2-0:1.0: USB hub found
May 28 16:34:03 localhost kernel: [    1.516487] hub 2-0:1.0: 2 ports detected
May 28 16:34:03 localhost kernel: [    1.516533] ohci_hcd: USB 1.1 'Open' Host Controller (OHCI) Driver
May 28 16:34:03 localhost kernel: [    1.516541] uhci_hcd: USB Universal Host Controller Interface driver
May 28 16:34:03 localhost kernel: [    1.516580] usbcore: registered new interface driver usbserial
May 28 16:34:03 localhost kernel: [    1.516586] USB Serial support registered for generic
May 28 16:34:03 localhost kernel: [    1.516593] usbcore: registered new interface driver usbserial_generic
May 28 16:34:03 localhost kernel: [    1.516594] usbserial: USB Serial Driver core
May 28 16:34:03 localhost kernel: [    1.516632] i8042: PNP: PS/2 Controller [PNP0303:PS2K,PNP0f13:PS2M] at 0x60,0x64 irq 1,12
May 28 16:34:03 localhost kernel: [    1.516848] i8042: Warning: Keylock active
May 28 16:34:03 localhost kernel: [    1.518044] serio: i8042 KBD port at 0x60,0x64 irq 1
May 28 16:34:03 localhost kernel: [    1.518049] serio: i8042 AUX port at 0x60,0x64 irq 12
May 28 16:34:03 localhost kernel: [    1.518119] mousedev: PS/2 mouse device common for all mice
May 28 16:34:03 localhost kernel: [    1.518308] rtc_cmos 00:06: RTC can wake from S4
May 28 16:34:03 localhost kernel: [    1.518441] rtc_cmos 00:06: rtc core: registered rtc_cmos as rtc0
May 28 16:34:03 localhost kernel: [    1.518468] rtc0: alarms up to one year, y3k, 242 bytes nvram, hpet irqs
May 28 16:34:03 localhost kernel: [    1.518534] device-mapper: uevent: version 1.0.3
May 28 16:34:03 localhost kernel: [    1.518599] device-mapper: ioctl: 4.22.0-ioctl (2011-10-19) initialised: dm-devel@redhat.com
May 28 16:34:03 localhost kernel: [    1.518697] cpuidle: using governor ladder
May 28 16:34:03 localhost kernel: [    1.518797] cpuidle: using governor menu
May 28 16:34:03 localhost kernel: [    1.519033] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input4
May 28 16:34:03 localhost kernel: [    1.519224] EFI Variables Facility v0.08 2004-May-17
May 28 16:34:03 localhost kernel: [    1.519309] usbcore: registered new interface driver usbhid
May 28 16:34:03 localhost kernel: [    1.519310] usbhid: USB HID core driver
May 28 16:34:03 localhost kernel: [    1.519368] ip_tables: (C) 2000-2006 Netfilter Core Team
May 28 16:34:03 localhost kernel: [    1.519395] TCP cubic registered
May 28 16:34:03 localhost kernel: [    1.519397] Initializing XFRM netlink socket
May 28 16:34:03 localhost kernel: [    1.519488] NET: Registered protocol family 10
May 28 16:34:03 localhost kernel: [    1.519606] Mobile IPv6
May 28 16:34:03 localhost kernel: [    1.519609] NET: Registered protocol family 17
May 28 16:34:03 localhost kernel: [    1.519617] Registering the dns_resolver key type
May 28 16:34:03 localhost kernel: [    1.519631] Using IPI No-Shortcut mode
May 28 16:34:03 localhost kernel: [    1.519741] registered taskstats version 1
May 28 16:34:03 localhost kernel: [    1.520440]   Magic number: 12:823:591
May 28 16:34:03 localhost kernel: [    1.520530] rtc_cmos 00:06: setting system clock to 2012-05-28 16:33:36 UTC (1338222816)
May 28 16:34:03 localhost kernel: [    1.521218] Initializing network drop monitor service
May 28 16:34:03 localhost kernel: [    1.801139] ata1: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
May 28 16:34:03 localhost kernel: [    1.808056] usb 1-1: new high-speed USB device number 2 using ehci_hcd
May 28 16:34:03 localhost kernel: [    1.839474] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
May 28 16:34:03 localhost kernel: [    1.840029] ata1.00: ATA-8: Hitachi HTS542512K9SA00, BB2OC33P, max UDMA/133
May 28 16:34:03 localhost kernel: [    1.840039] ata1.00: 234441648 sectors, multi 16: LBA48 NCQ (depth 31/32), AA
May 28 16:34:03 localhost kernel: [    1.879411] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
May 28 16:34:03 localhost kernel: [    1.879977] ata1.00: configured for UDMA/133
May 28 16:34:03 localhost kernel: [    1.880469] scsi 0:0:0:0: Direct-Access     ATA      Hitachi HTS54251 BB2O PQ: 0 ANSI: 5
May 28 16:34:03 localhost kernel: [    1.880880] sd 0:0:0:0: Attached scsi generic sg0 type 0
May 28 16:34:03 localhost kernel: [    1.881010] sd 0:0:0:0: [sda] 234441648 512-byte logical blocks: (120 GB/111 GiB)
May 28 16:34:03 localhost kernel: [    1.881326] sd 0:0:0:0: [sda] Write Protect is off
May 28 16:34:03 localhost kernel: [    1.881557] sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
May 28 16:34:03 localhost kernel: [    1.921935] Refined TSC clocksource calibration: 2494.333 MHz.
May 28 16:34:03 localhost kernel: [    1.921939] Switching to clocksource tsc
May 28 16:34:03 localhost kernel: [    1.922331] usb 1-1: New USB device found, idVendor=8087, idProduct=0024
May 28 16:34:03 localhost kernel: [    1.922336] usb 1-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
May 28 16:34:03 localhost kernel: [    1.922804] hub 1-1:1.0: USB hub found
May 28 16:34:03 localhost kernel: [    1.922950] hub 1-1:1.0: 6 ports detected
May 28 16:34:03 localhost kernel: [    1.932847]  sda: sda1 sda2 sda3
May 28 16:34:03 localhost kernel: [    1.933736] sd 0:0:0:0: [sda] Attached SCSI disk
May 28 16:34:03 localhost kernel: [    2.025811] usb 2-1: new high-speed USB device number 2 using ehci_hcd
May 28 16:34:03 localhost kernel: [    2.140132] usb 2-1: New USB device found, idVendor=8087, idProduct=0024
May 28 16:34:03 localhost kernel: [    2.140141] usb 2-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
May 28 16:34:03 localhost kernel: [    2.140688] hub 2-1:1.0: USB hub found
May 28 16:34:03 localhost kernel: [    2.140953] hub 2-1:1.0: 6 ports detected
May 28 16:34:03 localhost kernel: [    2.185612] ata2: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
May 28 16:34:03 localhost kernel: [    2.187740] ata2.00: ATAPI: HL-DT-STDVD+/-RW GT32N, A203, max UDMA/100
May 28 16:34:03 localhost kernel: [    2.191270] ata2.00: configured for UDMA/100
May 28 16:34:03 localhost kernel: [    2.194403] scsi 1:0:0:0: CD-ROM            HL-DT-ST DVD+-RW GT32N    A203 PQ: 0 ANSI: 5
May 28 16:34:03 localhost kernel: [    2.198357] sr0: scsi3-mmc drive: 24x/24x writer dvd-ram cd/rw xa/form2 cdda tray
May 28 16:34:03 localhost kernel: [    2.198364] cdrom: Uniform CD-ROM driver Revision: 3.20
May 28 16:34:03 localhost kernel: [    2.198974] sr 1:0:0:0: Attached scsi generic sg1 type 5
May 28 16:34:03 localhost kernel: [    2.416477] usb 2-1.1: new low-speed USB device number 3 using ehci_hcd
May 28 16:34:03 localhost kernel: [    2.475934] input: DualPoint Stick as /devices/platform/i8042/serio1/input/input5
May 28 16:34:03 localhost kernel: [    2.489032] input: AlpsPS/2 ALPS DualPoint TouchPad as /devices/platform/i8042/serio1/input/input6
May 28 16:34:03 localhost kernel: [    2.497861] usb 2-1.1: New USB device found, idVendor=046d, idProduct=c521
May 28 16:34:03 localhost kernel: [    2.497871] usb 2-1.1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
May 28 16:34:03 localhost kernel: [    2.497877] usb 2-1.1: Product: USB Receiver
May 28 16:34:03 localhost kernel: [    2.497882] usb 2-1.1: Manufacturer: Logitech
May 28 16:34:03 localhost kernel: [    2.503199] ata4: SATA link down (SStatus 0 SControl 300)
May 28 16:34:03 localhost kernel: [    2.503853] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.1/2-1.1:1.0/input/input7
May 28 16:34:03 localhost kernel: [    2.504176] generic-usb 0003:046D:C521.0001: input,hidraw0: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:00:1d.0-1.1/input0
May 28 16:34:03 localhost kernel: [    2.510692] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:1d.0/usb2/2-1/2-1.1/2-1.1:1.1/input/input8
May 28 16:34:03 localhost kernel: [    2.511003] generic-usb 0003:046D:C521.0002: input,hiddev0,hidraw1: USB HID v1.11 Device [Logitech USB Receiver] on usb-0000:00:1d.0-1.1/input1
May 28 16:34:03 localhost kernel: [    2.807821] ata5: SATA link down (SStatus 0 SControl 300)
May 28 16:34:03 localhost kernel: [    3.112423] ata6: SATA link down (SStatus 0 SControl 300)
May 28 16:34:03 localhost kernel: [    3.112738] Freeing unused kernel memory: 616k freed
May 28 16:34:03 localhost kernel: [    3.113055] Write protecting the kernel text: 5328k
May 28 16:34:03 localhost kernel: [    3.113174] Write protecting the kernel read-only data: 2092k
May 28 16:34:03 localhost kernel: [    3.263820] [drm] Initialized drm 1.1.0 20060810
May 28 16:34:03 localhost kernel: [    3.285357] [drm] Supports vblank timestamp caching Rev 1 (10.10.2010).
May 28 16:34:03 localhost kernel: [    3.285361] [drm] Driver supports precise vblank timestamp query.
May 28 16:34:03 localhost kernel: [    3.285441] vgaarb: device changed decodes: PCI:0000:00:02.0,olddecodes=io+mem,decodes=io+mem:owns=io+mem
May 28 16:34:03 localhost kernel: [    3.841991] fbcon: inteldrmfb (fb0) is primary device
May 28 16:34:03 localhost kernel: [    4.217544] Console: switching to colour frame buffer device 170x48
May 28 16:34:03 localhost kernel: [    4.227129] fb0: inteldrmfb frame buffer device
May 28 16:34:03 localhost kernel: [    4.227133] drm: registered panic notifier
May 28 16:34:03 localhost kernel: [    4.491690] acpi device:36: registered as cooling_device4
May 28 16:34:03 localhost kernel: [    4.539682] input: Video Bus as /devices/LNXSYSTM:00/device:00/PNP0A08:00/LNXVIDEO:00/input/input9
May 28 16:34:03 localhost kernel: [    4.539899] ACPI: Video Device [VID] (multi-head: yes  rom: no  post: no)
May 28 16:34:03 localhost kernel: [    4.539964] [drm] Initialized i915 1.6.0 20080730 for 0000:00:02.0 on minor 0
May 28 16:34:03 localhost kernel: [    4.878337] sdhci: Secure Digital Host Controller Interface driver
May 28 16:34:03 localhost kernel: [    4.878339] sdhci: Copyright(c) Pierre Ossman
May 28 16:34:03 localhost kernel: [    4.923142] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
May 28 16:34:03 localhost kernel: [    4.923163] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
May 28 16:34:03 localhost kernel: [    4.923217] sdhci-pci 0000:09:00.1: SDHCI controller found [1217:8321] (rev 5)
May 28 16:34:03 localhost kernel: [    4.923294] sdhci-pci 0000:09:00.1: Invalid iomem size. You may experience problems.
May 28 16:34:03 localhost kernel: [    4.924976] mmc0: SDHCI controller on PCI [0000:09:00.1] using DMA
May 28 16:34:03 localhost kernel: [    5.423463] firewire_core: created device fw0: GUID 01bf46c1474fc000, S400
May 28 16:34:03 localhost kernel: [    5.544149] EXT4-fs (dm-1): mounted filesystem with ordered data mode. Opts: (null)
May 28 16:34:03 localhost kernel: [    5.739103] EXT4-fs (dm-1): mounted filesystem with ordered data mode. Opts: (null)
May 28 16:34:03 localhost kernel: [    6.388432] type=1404 audit(1338222821.372:2): enforcing=1 old_enforcing=0 auid=4294967295 ses=4294967295
May 28 16:34:03 localhost kernel: [    6.583509] type=1403 audit(1338222821.567:3): policy loaded auid=4294967295 ses=4294967295
May 28 16:34:03 localhost kernel: [   12.751315] EXT4-fs (dm-1): re-mounted. Opts: (null)
May 28 16:34:03 localhost kernel: [   14.582069] microcode: CPU0 sig=0x206a7, pf=0x10, revision=0x15
May 28 16:34:03 localhost kernel: [   14.592698] dcdbas dcdbas: Dell Systems Management Base Driver (version 5.6.0-3.2)
May 28 16:34:03 localhost kernel: [   14.785976] input: PC Speaker as /devices/platform/pcspkr/input/input10
May 28 16:34:03 localhost kernel: [   14.855748] iTCO_vendor_support: vendor-support=0
May 28 16:34:03 localhost kernel: [   14.986040] parport_pc 00:08: activated
May 28 16:34:03 localhost kernel: [   14.986044] parport_pc 00:08: reported by Plug and Play ACPI
May 28 16:34:03 localhost kernel: [   14.986121] parport_pc 00:08: disabled
May 28 16:34:03 localhost kernel: [   14.994342] wmi: Mapper loaded
May 28 16:34:03 localhost kernel: [   15.016978] ppdev: user-space parallel port driver
May 28 16:34:03 localhost kernel: [   15.039084] cfg80211: Calling CRDA to update world regulatory domain
May 28 16:34:03 localhost kernel: [   15.112080] HDMI status: Codec=3 Pin=5 Presence_Detect=0 ELD_Valid=0
May 28 16:34:03 localhost kernel: [   15.112120] HDMI status: Codec=3 Pin=6 Presence_Detect=0 ELD_Valid=0
May 28 16:34:03 localhost kernel: [   15.112159] HDMI status: Codec=3 Pin=7 Presence_Detect=0 ELD_Valid=0
May 28 16:34:03 localhost kernel: [   15.112219] input: HDA Intel PCH HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:1b.0/sound/card0/input11
May 28 16:34:03 localhost kernel: [   15.112301] input: HDA Intel PCH HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:1b.0/sound/card0/input12
May 28 16:34:03 localhost kernel: [   15.112350] input: HDA Intel PCH HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:1b.0/sound/card0/input13
May 28 16:34:03 localhost kernel: [   15.112401] input: HDA Intel PCH Dock Mic as /devices/pci0000:00/0000:00:1b.0/sound/card0/input14
May 28 16:34:03 localhost kernel: [   15.112504] input: HDA Intel PCH Mic as /devices/pci0000:00/0000:00:1b.0/sound/card0/input15
May 28 16:34:03 localhost kernel: [   15.112550] input: HDA Intel PCH Headphone as /devices/pci0000:00/0000:00:1b.0/sound/card0/input16
May 28 16:34:03 localhost kernel: [   15.112596] input: HDA Intel PCH Dock Line Out as /devices/pci0000:00/0000:00:1b.0/sound/card0/input17
May 28 16:34:03 localhost kernel: [   15.112910] ACPI Warning: 0x00007040-0x0000705f SystemIO conflicts with Region \_SB_.PCI0.SBUS.SMBI 1 (20120111/utaddress-251)
May 28 16:34:03 localhost kernel: [   15.112917] ACPI: If an ACPI driver is available for this device, you should use it instead of the native driver
May 28 16:34:03 localhost kernel: [   15.123957] input: Dell WMI hotkeys as /devices/virtual/input/input18
May 28 16:34:03 localhost kernel: [   15.136279] microcode: CPU0 updated to revision 0x17, date = 2011-04-07
May 28 16:34:03 localhost kernel: [   15.136360] microcode: CPU1 sig=0x206a7, pf=0x10, revision=0x15
May 28 16:34:03 localhost kernel: [   15.140292] microcode: CPU1 updated to revision 0x17, date = 2011-04-07
May 28 16:34:03 localhost kernel: [   15.140337] microcode: CPU2 sig=0x206a7, pf=0x10, revision=0x15
May 28 16:34:03 localhost kernel: [   15.143647] microcode: CPU2 updated to revision 0x17, date = 2011-04-07
May 28 16:34:03 localhost kernel: [   15.143933] microcode: CPU3 sig=0x206a7, pf=0x10, revision=0x15
May 28 16:34:03 localhost kernel: [   15.148018] microcode: CPU3 updated to revision 0x17, date = 2011-04-07
May 28 16:34:03 localhost kernel: [   15.148548] microcode: Microcode Update Driver: v2.00 <tigran@aivazian.fsnet.co.uk>, Peter Oruba
May 28 16:34:03 localhost kernel: [   15.190773] cfg80211: World regulatory domain updated:
May 28 16:34:03 localhost kernel: [   15.190776] cfg80211:   (start_freq - end_freq @ bandwidth), (max_antenna_gain, max_eirp)
May 28 16:34:03 localhost kernel: [   15.190779] cfg80211:   (2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi, 2000 mBm)
May 28 16:34:03 localhost kernel: [   15.190781] cfg80211:   (2457000 KHz - 2482000 KHz @ 20000 KHz), (300 mBi, 2000 mBm)
May 28 16:34:03 localhost kernel: [   15.190784] cfg80211:   (2474000 KHz - 2494000 KHz @ 20000 KHz), (300 mBi, 2000 mBm)
May 28 16:34:03 localhost kernel: [   15.190786] cfg80211:   (5170000 KHz - 5250000 KHz @ 40000 KHz), (300 mBi, 2000 mBm)
May 28 16:34:03 localhost kernel: [   15.190788] cfg80211:   (5735000 KHz - 5835000 KHz @ 40000 KHz), (300 mBi, 2000 mBm)
May 28 16:34:03 localhost kernel: [   15.497817] iTCO_wdt: Intel TCO WatchDog Timer Driver v1.07
May 28 16:34:03 localhost kernel: [   15.497896] iTCO_wdt: Found a Cougar Point TCO device (Version=2, TCOBASE=0x0460)
May 28 16:34:03 localhost kernel: [   15.498041] iTCO_wdt: initialized. heartbeat=30 sec (nowayout=0)
May 28 16:34:03 localhost kernel: [   15.598935] tg3.c:v3.122 (December 7, 2011)
May 28 16:34:03 localhost kernel: [   15.613413] tg3 0000:0a:00.0: eth0: Tigon3 [partno(BCM95761) rev 5761100] (PCI Express) MAC address d0:67:e5:31:63:d8
May 28 16:34:03 localhost kernel: [   15.613416] tg3 0000:0a:00.0: eth0: attached PHY is 5761 (10/100/1000Base-T Ethernet) (WireSpeed[1], EEE[0])
May 28 16:34:03 localhost kernel: [   15.613418] tg3 0000:0a:00.0: eth0: RXcsums[1] LinkChgREG[0] MIirq[0] ASF[0] TSOcap[1]
May 28 16:34:03 localhost kernel: [   15.613420] tg3 0000:0a:00.0: eth0: dma_rwctrl[76180000] dma_mask[64-bit]
May 28 16:34:03 localhost kernel: [   25.531650] Intel(R) Wireless WiFi Link AGN driver for Linux, in-tree:d
May 28 16:34:03 localhost kernel: [   25.531652] Copyright(c) 2003-2011 Intel Corporation
May 28 16:34:03 localhost kernel: [   25.531766] iwlwifi 0000:02:00.0: pci_resource_len = 0x00002000
May 28 16:34:03 localhost kernel: [   25.531768] iwlwifi 0000:02:00.0: pci_resource_base = f7d54000
May 28 16:34:03 localhost kernel: [   25.531769] iwlwifi 0000:02:00.0: HW Revision ID = 0x34
May 28 16:34:03 localhost kernel: [   25.532183] iwlwifi 0000:02:00.0: CONFIG_IWLWIFI_DEBUG enabled
May 28 16:34:03 localhost kernel: [   25.532184] iwlwifi 0000:02:00.0: CONFIG_IWLWIFI_DEBUGFS enabled
May 28 16:34:03 localhost kernel: [   25.532185] iwlwifi 0000:02:00.0: CONFIG_IWLWIFI_DEVICE_TRACING disabled
May 28 16:34:03 localhost kernel: [   25.532187] iwlwifi 0000:02:00.0: CONFIG_IWLWIFI_DEVICE_TESTMODE disabled
May 28 16:34:03 localhost kernel: [   25.532188] iwlwifi 0000:02:00.0: CONFIG_IWLWIFI_P2P disabled
May 28 16:34:03 localhost kernel: [   25.532218] iwlwifi 0000:02:00.0: Detected Intel(R) Centrino(R) Advanced-N 6205 AGN, REV=0xB0
May 28 16:34:03 localhost kernel: [   25.532357] iwlwifi 0000:02:00.0: L1 Enabled; Disabling L0S
May 28 16:34:03 localhost kernel: [   25.549372] iwlwifi 0000:02:00.0: device EEPROM VER=0x715, CALIB=0x6
May 28 16:34:03 localhost kernel: [   25.549374] iwlwifi 0000:02:00.0: Device SKU: 0x1F0
May 28 16:34:03 localhost kernel: [   25.549375] iwlwifi 0000:02:00.0: Valid Tx ant: 0x3, Valid Rx ant: 0x3
May 28 16:34:03 localhost kernel: [   25.549393] iwlwifi 0000:02:00.0: Tunable channels: 13 802.11bg, 24 802.11a channels
May 28 16:34:03 localhost kernel: [   25.549484] iwlwifi 0000:02:00.0: RF_KILL bit toggled to disable radio.
May 28 16:34:03 localhost kernel: [   25.552681] iwlwifi 0000:02:00.0: loaded firmware version 17.168.5.3 build 42301
May 28 16:34:03 localhost kernel: [   25.561946] cfg80211: Calling CRDA for country: TW
May 28 16:34:03 localhost kernel: [   25.564403] cfg80211: Regulatory domain changed to country: TW
May 28 16:34:03 localhost kernel: [   25.564406] cfg80211:   (start_freq - end_freq @ bandwidth), (max_antenna_gain, max_eirp)
May 28 16:34:03 localhost kernel: [   25.564409] cfg80211:   (2402000 KHz - 2472000 KHz @ 40000 KHz), (300 mBi, 2700 mBm)
May 28 16:34:03 localhost kernel: [   25.564412] cfg80211:   (5270000 KHz - 5330000 KHz @ 40000 KHz), (300 mBi, 1700 mBm)
May 28 16:34:03 localhost kernel: [   25.564414] cfg80211:   (5735000 KHz - 5815000 KHz @ 40000 KHz), (300 mBi, 3000 mBm)
May 28 16:34:03 localhost kernel: [   25.665647] Adding 5373948k swap on /dev/mapper/VolGroup-lv_swap.  Priority:0 extents:1 across:5373948k 
May 28 16:34:03 localhost kernel: [   25.892747] EXT4-fs (sda2): mounted filesystem with ordered data mode. Opts: (null)
May 28 16:34:03 localhost kernel: [   26.788664] EXT4-fs (dm-2): mounted filesystem with ordered data mode. Opts: (null)
May 28 16:34:03 localhost kernel: [   27.366226] ip6_tables: (C) 2000-2006 Netfilter Core Team
May 28 16:34:03 localhost kernel: [   27.373462] nf_conntrack version 0.5.0 (16384 buckets, 65536 max)
May 28 16:34:03 localhost kernel: [   27.402422] type=1400 audit(1338194042.412:4): avc:  denied  { read } for  pid=919 comm="audispd" name="online" dev="sysfs" ino=40 scontext=system_u:system_r:audisp_t:s0 tcontext=system_u:object_r:sysfs_t:s0 tclass=file
May 28 16:34:03 localhost kernel: [   28.135891] ADDRCONF(NETDEV_UP): p6p1: link is not ready
May 28 16:34:03 localhost kernel: [   28.152115] 8021q: 802.1Q VLAN Support v1.8
May 28 16:34:03 localhost kernel: [   28.247823] netlink: 12 bytes leftover after parsing attributes.
May 28 16:34:03 localhost kernel: [   28.248497] netlink: 12 bytes leftover after parsing attributes.
May 28 16:34:03 localhost kernel: [   28.248847] netlink: 12 bytes leftover after parsing attributes.
May 28 16:34:06 localhost kernel: [   31.733125] tg3 0000:0a:00.0: p6p1: Link is up at 1000 Mbps, full duplex
May 28 16:34:06 localhost kernel: [   31.733135] tg3 0000:0a:00.0: p6p1: Flow control is on for TX and on for RX
May 28 16:34:06 localhost kernel: [   31.733387] ADDRCONF(NETDEV_CHANGE): p6p1: link becomes ready
May 28 16:34:18 localhost kernel: [   42.974412] fuse init (API version 7.18)
May 28 16:34:22 localhost kernel: [   47.055220] lp: driver loaded but no devices found
May 28 16:34:33 localhost kernel: [   57.977960] TCP lp registered
May 28 16:35:15 localhost kernel: [  100.208826] firewire_core: created device fw1: GUID 0030e001e0019305, S400
May 28 16:35:15 localhost kernel: [  100.208831] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
May 28 16:35:15 localhost kernel: [  100.242822] scsi6 : SBP-2 IEEE-1394
May 28 16:35:23 localhost kernel: [  108.287219] tg3 0000:0a:00.0: wake-up capability enabled by ACPI
May 28 16:35:24 localhost kernel: [  109.584873] PM: Syncing filesystems ... done.
May 28 16:35:36 localhost kernel: [  109.817462] Freezing user space processes ... (elapsed 0.01 seconds) done.
May 28 16:35:36 localhost kernel: [  109.828227] Freezing remaining freezable tasks ... (elapsed 0.01 seconds) done.
May 28 16:35:36 localhost kernel: [  109.839311] Suspending console(s) (use no_console_suspend to debug)
May 28 16:35:36 localhost kernel: [  109.839492] sd 0:0:0:0: [sda] Synchronizing SCSI cache
May 28 16:35:36 localhost kernel: [  109.839610] sd 0:0:0:0: [sda] Stopping disk
May 28 16:35:36 localhost kernel: [  110.378583] PM: suspend of devices complete after 539.900 msecs
May 28 16:35:36 localhost kernel: [  110.389614] ehci_hcd 0000:00:1d.0: wake-up capability enabled by ACPI
May 28 16:35:36 localhost kernel: [  110.400540] ehci_hcd 0000:00:1a.0: wake-up capability enabled by ACPI
May 28 16:35:36 localhost kernel: [  110.411527] PM: late suspend of devices complete after 32.986 msecs
May 28 16:35:36 localhost kernel: [  110.411695] ACPI: Preparing to enter system sleep state S3
May 28 16:35:36 localhost kernel: [  110.493512] PM: Saving platform NVS memory
May 28 16:35:36 localhost kernel: [  110.495176] Disabling non-boot CPUs ...
May 28 16:35:36 localhost kernel: [  110.496926] CPU 1 is now offline
May 28 16:35:36 localhost kernel: [  110.498669] CPU 2 is now offline
May 28 16:35:36 localhost kernel: [  110.500172] CPU 3 is now offline
May 28 16:35:36 localhost kernel: [  110.500465] Extended CMOS year: 2000
May 28 16:35:36 localhost kernel: [  110.500711] ACPI: Low-level resume complete
May 28 16:35:36 localhost kernel: [  110.500749] PM: Restoring platform NVS memory
May 28 16:35:36 localhost kernel: [  110.501361] Extended CMOS year: 2000
May 28 16:35:36 localhost kernel: [  110.501904] microcode: CPU0 updated to revision 0x17, date = 2011-04-07
May 28 16:35:36 localhost kernel: [  110.501906] Enabling non-boot CPUs ...
May 28 16:35:36 localhost kernel: [  110.502019] Booting Node 0 Processor 1 APIC 0x2
May 28 16:35:36 localhost kernel: [  110.512297] Initializing CPU#1
May 28 16:35:36 localhost kernel: [  110.513112] Leaving ESR disabled.
May 28 16:35:36 localhost kernel: [  110.513140] Calibrating delay loop (skipped) already calibrated this CPU
May 28 16:35:36 localhost kernel: [  110.533372] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:35:36 localhost kernel: [  110.533900] microcode: CPU1 updated to revision 0x17, date = 2011-04-07
May 28 16:35:36 localhost kernel: [  110.533918] CPU1 is up
May 28 16:35:36 localhost kernel: [  110.533975] Booting Node 0 Processor 2 APIC 0x1
May 28 16:35:36 localhost kernel: [  110.544154] Initializing CPU#2
May 28 16:35:36 localhost kernel: [  110.544968] Leaving ESR disabled.
May 28 16:35:36 localhost kernel: [  110.544996] Calibrating delay loop (skipped) already calibrated this CPU
May 28 16:35:36 localhost kernel: [  110.565220] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:35:36 localhost kernel: [  110.565708] microcode: CPU2 updated to revision 0x17, date = 2011-04-07
May 28 16:35:36 localhost kernel: [  110.565726] CPU2 is up
May 28 16:35:36 localhost kernel: [  110.565776] Booting Node 0 Processor 3 APIC 0x3
May 28 16:35:36 localhost kernel: [  110.576054] Initializing CPU#3
May 28 16:35:36 localhost kernel: [  110.576869] Leaving ESR disabled.
May 28 16:35:36 localhost kernel: [  110.576897] Calibrating delay loop (skipped) already calibrated this CPU
May 28 16:35:36 localhost kernel: [  110.597210] NMI watchdog enabled, takes one hw-pmu counter.
May 28 16:35:36 localhost kernel: [  110.597664] microcode: CPU3 updated to revision 0x17, date = 2011-04-07
May 28 16:35:36 localhost kernel: [  110.597683] CPU3 is up
May 28 16:35:36 localhost kernel: [  110.600928] ACPI: Waking up from system sleep state S3
May 28 16:35:36 localhost kernel: [  110.729035] ehci_hcd 0000:00:1a.0: wake-up capability disabled by ACPI
May 28 16:35:36 localhost kernel: [  110.729431] ehci_hcd 0000:00:1d.0: wake-up capability disabled by ACPI
May 28 16:35:36 localhost kernel: [  110.730746] PM: early resume of devices complete after 7.467 msecs
May 28 16:35:36 localhost kernel: [  110.731057] iwlwifi 0000:02:00.0: RF_KILL bit toggled to disable radio.
May 28 16:35:36 localhost kernel: [  110.782079] firewire_core: skipped bus generations, destroying all nodes
May 28 16:35:36 localhost kernel: [  110.785954] tg3 0000:0a:00.0: wake-up capability disabled by ACPI
May 28 16:35:36 localhost kernel: [  111.046561] ata6: SATA link down (SStatus 0 SControl 300)
May 28 16:35:36 localhost kernel: [  111.050543] ata5: SATA link down (SStatus 0 SControl 300)
May 28 16:35:36 localhost kernel: [  111.052540] ata4: SATA link down (SStatus 0 SControl 300)
May 28 16:35:36 localhost kernel: [  111.054540] ata2: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
May 28 16:35:36 localhost kernel: [  111.057955] ata2.00: configured for UDMA/100
May 28 16:35:36 localhost kernel: [  111.141530] usb 2-1.1: reset low-speed USB device number 3 using ehci_hcd
May 28 16:35:36 localhost kernel: [  111.282275] firewire_core: rediscovered device fw0
May 28 16:35:36 localhost kernel: [  111.456032] ata1: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
May 28 16:35:36 localhost kernel: [  111.494318] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
May 28 16:35:36 localhost kernel: [  111.545245] ata1.00: ACPI cmd 00/00:00:00:00:00:a0 (NOP) rejected by device (Stat=0x51 Err=0x04)
May 28 16:35:36 localhost kernel: [  111.545764] ata1.00: configured for UDMA/133
May 28 16:35:36 localhost kernel: [  111.545872] sd 0:0:0:0: [sda] Starting disk
May 28 16:35:36 localhost kernel: [  111.546335] Extended CMOS year: 2000
May 28 16:35:36 localhost kernel: [  111.957509] PM: resume of devices complete after 1228.327 msecs
May 28 16:35:36 localhost kernel: [  111.957577] Restarting tasks ... done.
May 28 16:35:36 localhost kernel: [  111.995881] video LNXVIDEO:00: Restoring backlight state
May 28 16:35:36 localhost kernel: [  112.223787] ADDRCONF(NETDEV_UP): p6p1: link is not ready
May 28 16:35:39 localhost kernel: [  115.255622] tg3 0000:0a:00.0: p6p1: Link is up at 1000 Mbps, full duplex
May 28 16:35:39 localhost kernel: [  115.255627] tg3 0000:0a:00.0: p6p1: Flow control is on for TX and on for RX
May 28 16:35:39 localhost kernel: [  115.257207] ADDRCONF(NETDEV_CHANGE): p6p1: link becomes ready
May 28 16:35:46 localhost kernel: [  122.148430] scsi7 : SBP-2 IEEE-1394
May 28 16:35:46 localhost kernel: [  122.148499] firewire_core: created device fw2: GUID 0030e001e0019305, S400
May 28 16:35:46 localhost kernel: [  122.148504] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
May 28 16:35:46 localhost kernel: [  122.389592] firewire_sbp2: fw2.0: logged in to LUN 0000 (0 retries)
May 28 16:35:46 localhost kernel: [  122.392352] scsi 7:0:0:0: Direct-Access     ST325031 8AS              CC44 PQ: 0 ANSI: 4
May 28 16:35:46 localhost kernel: [  122.392655] sd 7:0:0:0: Attached scsi generic sg2 type 0
May 28 16:35:46 localhost kernel: [  122.394143] sd 7:0:0:0: [sdb] 488397168 512-byte logical blocks: (250 GB/232 GiB)
May 28 16:35:46 localhost kernel: [  122.395301] sd 7:0:0:0: [sdb] Write Protect is off
May 28 16:35:46 localhost kernel: [  122.396132] sd 7:0:0:0: [sdb] Cache data unavailable
May 28 16:35:46 localhost kernel: [  122.396136] sd 7:0:0:0: [sdb] Assuming drive cache: write through
May 28 16:35:46 localhost kernel: [  122.399949] sd 7:0:0:0: [sdb] Cache data unavailable
May 28 16:35:46 localhost kernel: [  122.399953] sd 7:0:0:0: [sdb] Assuming drive cache: write through
May 28 16:35:46 localhost kernel: [  122.400476]  sdb: sdb1 sdb2
May 28 16:35:46 localhost kernel: [  122.404661] sd 7:0:0:0: [sdb] Cache data unavailable
May 28 16:35:46 localhost kernel: [  122.404665] sd 7:0:0:0: [sdb] Assuming drive cache: write through
May 28 16:35:46 localhost kernel: [  122.404668] sd 7:0:0:0: [sdb] Attached SCSI disk
May 28 16:35:54 localhost kernel: [  130.404516] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
May 28 16:35:54 localhost kernel: [  130.404630] firewire_sbp2: released fw1.0, target 6:0:0
May 28 16:36:20 localhost kernel: [  156.816918] sd 7:0:0:0: [sdb] Stopping disk
May 28 16:36:21 localhost kernel: [  156.846253] sd 7:0:0:0: [sdb] START_STOP FAILED
May 28 16:36:21 localhost kernel: [  156.846257] sd 7:0:0:0: [sdb]  Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
May 28 16:36:21 localhost kernel: [  156.846377] firewire_sbp2: released fw2.0, target 7:0:0
May 28 16:36:34 localhost kernel: [  170.415230] mmc0: new high speed SDHC card at address 2901
May 28 16:36:34 localhost kernel: [  170.467037] mmcblk0: mmc0:2901 SV32G 30.2 GiB 
May 28 16:36:34 localhost kernel: [  170.468591]  mmcblk0: p1

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

-- 
Stefan Richter
-=====-===-- -=-= ===--
http://arcgraph.de/sr/



