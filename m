From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error in
 cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory
 outside" object was overwritten
Message-Id: <20060221040511.35b69d26.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 04:08:01 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Looks like something scribbled on the 512-byte buffer which
sd_revalidate_disk() uses.


Begin forwarded message:

Date: Tue, 21 Feb 2006 03:58:32 -0800
From: bugme-daemon@bugzilla.kernel.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error in cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory outside" object was overwritten


http://bugzilla.kernel.org/show_bug.cgi?id=6114

           Summary: Initio sbp2 causes: "slab error in
                    cache_free_debugcheck(): cache `size-512(DMA)': double
                    free, or memory outside"
    Kernel Version: 2.6.16-rc4
            Status: NEW
          Severity: high
             Owner: drivers_ieee1394@kernel-bugs.osdl.org
         Submitter: bk@suse.de


Most recent kernel where this bug did not occur: needs more testing, maybe
2.6.14 but could not 

Oldest kernel where this bug occurs:

Three different machines (maybe more):
One i386 with CONFIG_IEEE1394_VERBOSEDEBUG: 2.6.15 and all of 2.6.16-rc[1234]
Two x86_64 without CONFIG_IEEE1394_VERBOSEDEBUG off: all of 2.6.16-rc[1234]

Distribution: SuSE 10.1-beta4

Hardware Environment:
i386 and x86_64

Software Environment:
gcc version 4.1.0 20060210 (prerelease) (SUSE Linux)
GNU assembler version 2.16.91.0.5

Problem Description:

partition scan from sbp2 with slab debugging leads to double free message

example dmesg ouptput (excerpt) - differs strongly:

ACPI: PCI Interrupt 0000:06:09.1[B] -> Link [LNKB] -> GSI 10 (level, low) -> IRQ 10
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[b8003000-b80037ff]  Max
Packet=[2048]  IR/IT contexts=[4/4]
...
SCSI subsystem initialized
ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
ieee1394: sbp2: Try serialize_io=0 for better performance
spurious 8259A interrupt: IRQ7.
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0010100500000000]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi0 : SBP-2 IEEE-1394
ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: Initio    Model: 6L200P0           Rev: 2.35
  Type:   Direct-Access                      ANSI SCSI revision: 00
SCSI device sda: 398297088 512-byte hdwr sectors (203928 MB)
sda: Write Protect is off
sda: Mode Sense: 86 0b 00 02
sda: got wrong page
sda: assuming drive cache: write through
slab error in cache_free_debugcheck(): cache `size-512(DMA)': double free, or
memory outside object was overwritten
 [<c014c1a6>] cache_free_debugcheck+0xbf/0x192
 [<e10d3818>] sd_revalidate_disk+0xbab/0xc97 [sd_mod]
 [<c014c623>] kfree+0x3c/0x6c
 [<e10d3818>] sd_revalidate_disk+0xbab/0xc97 [sd_mod]
 [<c01aaeb6>] idr_get_new_above_int+0x10c/0x1cf
 [<e10d3b87>] sd_probe+0x283/0x31e [sd_mod]
 [<c01832dc>] sysfs_new_dirent+0x19/0x58
 [<c020aed6>] __device_attach+0x0/0x5
 [<c020ae8d>] driver_probe_device+0x42/0x8b
 [<c020a8b5>] bus_for_each_drv+0x39/0x60
 [<c020af30>] device_attach+0x55/0x65
 [<c020aed6>] __device_attach+0x0/0x5
 [<c020a7d3>] bus_add_device+0x27/0xd0
 [<c0209d8e>] device_add+0xd0/0x12e
 [<e112fb99>] scsi_sysfs_add_sdev+0x2a/0x1e0 [scsi_mod]
 [<e112e5e1>] scsi_probe_and_add_lun+0x62c/0x806 [scsi_mod]
 [<e112e6da>] scsi_probe_and_add_lun+0x725/0x806 [scsi_mod]
 [<c0209de5>] device_add+0x127/0x12e
 [<e112f251>] __scsi_add_device+0x54/0x81 [scsi_mod]
 [<e10cc0d3>] sbp2_max_speed_and_size+0xaf/0xb7 [sbp2]
 [<e112f289>] scsi_add_device+0xb/0x1c [scsi_mod]
 [<e10cd3d6>] sbp2_probe+0x3da/0x430 [sbp2]
 [<c020aed6>] __device_attach+0x0/0x5
 [<c020ae8d>] driver_probe_device+0x42/0x8b
 [<c020a8b5>] bus_for_each_drv+0x39/0x60
 [<c020af30>] device_attach+0x55/0x65
 [<c020aed6>] __device_attach+0x0/0x5
 [<c020a7d3>] bus_add_device+0x27/0xd0
 [<c0209d8e>] device_add+0xd0/0x12e
 [<e0e52f27>] nodemgr_register_device+0x78/0x12b [ieee1394]
 [<c013d853>] kzalloc+0x11/0x3a
 [<e0e533af>] nodemgr_process_unit_directory+0x32b/0x340 [ieee1394]
 [<e0e536df>] nodemgr_probe_ne+0x168/0x3e0 [ieee1394]
 [<e0e5410b>] nodemgr_host_thread+0x7b4/0x906 [ieee1394]
 [<e0e53957>] nodemgr_host_thread+0x0/0x906 [ieee1394]
 [<c0101005>] kernel_thread_helper+0x5/0xb
c009ec80: redzone 1: 0x170fc2a5, redzone 2: 0x0.
SCSI device sda: 398297088 512-byte hdwr sectors (203928 MB)
sda: Write Protect is off
sda: Mode Sense: 86 0b 00 02
sda: got wrong page
sda: assuming drive cache: write through
slab error in cache_free_debugcheck(): cache `size-512(DMA)': double free, or
memory outside
 object was overwritten
 [<c014c1a6>] cache_free_debugcheck+0xbf/0x192
 [<e10d3818>] sd_revalidate_disk+0xbab/0xc97 [sd_mod]
 [<c014c623>] kfree+0x3c/0x6c
 [<e10d3818>] sd_revalidate_disk+0xbab/0xc97 [sd_mod]
 [<c0164197>] ifind+0x5b/0x8b
 [<c017eac5>] rescan_partitions+0x69/0x195
....
backtraces vary sometimes a bit, mat not even be caused by spb2 but SCSI, ...

Steps to reproduce:

1) Compile and install kernel with CONFIG_DEBUG_SLAB=y

2) have a Initio SBP2 disk conneced with having loaded/loading sbp2 and sd_mod,
or plug in SBP2 disk while these drivers are loaded, both work relabily

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



