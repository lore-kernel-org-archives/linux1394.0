Message-ID: <3E239E77.12A306E@verizon.net>
From: "Randy.Dunlap" <randy.dunlap@verizon.net>
MIME-Version: 1.0
Subject: loading sbp2 hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 13 21:24:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-devel@lists.sourceforge.net

Hi,

Linux 2.5.57 on a P4 UP, 1 GB RAM, 845 chipset.
SIIG OHCI 1394 PCI adapter.
AcomData HD40 external hard drive (Firewire/USB),
using as Firewire.

Load ieee1394.ko: good.
Load ohci1394.ko: good I think.  Is this significant: ?

ieee1394: Host is IRM but not root, resetting
ieee1394: Node added: ID:BUS[00:1023]  GUID[00063a27d4000013] 
[Unknown] (DMI)
ieee1394: Host added: ID:BUS[01:1023]  GUID[000108003800701c] 
[Unknown] (Linux OHCI-1394)

Load sbp2.ko:
scsi HBA driver IEEE-1394 SBP-2 protocol driver didn't set a release
method, please fix the template
ieee1394: sbp2: Logged into SBP-2 device

but insmod never exits and I don't get a prompt back.
Alt-SysRq-T for insmod, knodemgr, and scsi_eh_2 follow.
Also, when loading ohci1394.ko, there is a Debug warning of
"Debug: sleeping function called from illegal context at
include/asm/semaphore.h:119".

Any ideas or suggestions?


ohci1394: $Rev: 675 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[ff9fe800-ff9fefff] 
Max Packet=[2048]

Debug: sleeping function called from illegal context at
include/asm/semaphore.h:119
Call Trace:
 [__might_sleep+70/80] __might_sleep+0x46/0x50
 [<c0114ed6>] __might_sleep+0x46/0x50
 [<f89bc0f8>] .LC1+0x0/0x7643f08 [ieee1394]
 [<f89b7dd9>] highlevel_host_reset+0x19/0x7648240 [ieee1394]
 [<f89bc0f8>] .LC1+0x0/0x7643f08 [ieee1394]
 [<f89b5917>] hpsb_selfid_complete+0x117/0x764a800 [ieee1394]
 [<f89c61dd>] ohci_irq_handler+0x51d/0xfffe8384 [ohci1394]
 [handle_IRQ_event+45/96] handle_IRQ_event+0x2d/0x60
 [<c010a29d>] handle_IRQ_event+0x2d/0x60
 [do_IRQ+171/272] do_IRQ+0xab/0x110
 [<c010a43b>] do_IRQ+0xab/0x110
 [common_interrupt+24/32] common_interrupt+0x18/0x20
 [<c0108f4c>] common_interrupt+0x18/0x20
 [do_softirq+69/176] do_softirq+0x45/0xb0
 [<c0119a05>] do_softirq+0x45/0xb0
 [do_IRQ+251/272] do_IRQ+0xfb/0x110
 [<c010a48b>] do_IRQ+0xfb/0x110
 [common_interrupt+24/32] common_interrupt+0x18/0x20
 [<c0108f4c>] common_interrupt+0x18/0x20
 [<f89c4131>] set_phy_reg+0x81/0xfffe9f94 [ohci1394]
 [<f89c4c71>] ohci_devctl+0x101/0xfffe94d4 [ohci1394]
 [<f89bb04d>] nodemgr_add_host+0x9d/0x7645050 [ieee1394]
 [<f89bad40>] nodemgr_host_thread+0x0/0x76452c0 [ieee1394]
 [<f89b78b6>] hpsb_add_host+0x36/0x7648780 [ieee1394]
 [<f89c7b66>] ohci1394_pci_probe+0x496/0xfffe6974 [ohci1394]
 [sysfs_create_dir+145/192] sysfs_create_dir+0x91/0xc0
 [<c01670a1>] sysfs_create_dir+0x91/0xc0
 [<f89caae8>] ohci1394_pci_driver+0x28/0xfffe3584 [ohci1394]
 [pci_device_probe+66/96] pci_device_probe+0x42/0x60
 [<c01d7722>] pci_device_probe+0x42/0x60
 [<f89caa74>] ohci1394_pci_tbl+0x0/0xfffe35d0 [ohci1394]
 [<f89caac0>] ohci1394_pci_driver+0x0/0xfffe3584 [ohci1394]
 [<f89caae8>] ohci1394_pci_driver+0x28/0xfffe3584 [ohci1394]
 [bus_match+53/96] bus_match+0x35/0x60
 [<c01e1ef5>] bus_match+0x35/0x60
 [driver_attach+55/128] driver_attach+0x37/0x80
 [<c01e1fc7>] driver_attach+0x37/0x80
 [<f89caae8>] ohci1394_pci_driver+0x28/0xfffe3584 [ohci1394]
 [bus_add_driver+166/240] bus_add_driver+0xa6/0xf0
 [<c01e22d6>] bus_add_driver+0xa6/0xf0
 [<f89caae8>] ohci1394_pci_driver+0x28/0xfffe3584 [ohci1394]
 [<f89cab60>] +0x0/0xfffe34e4 [ohci1394]
 [pci_register_driver+72/96] pci_register_driver+0x48/0x60
 [<c01d7838>] pci_register_driver+0x48/0x60
 [<f89caae8>] ohci1394_pci_driver+0x28/0xfffe3584 [ohci1394]
 [<f89ae011>] 0xf89ae011
 [<f89caac0>] ohci1394_pci_driver+0x0/0xfffe3584 [ohci1394]
 [sys_init_module+101/416] sys_init_module+0x65/0x1a0
 [<c01267e5>] sys_init_module+0x65/0x1a0
 [<f89cab60>] +0x0/0xfffe34e4 [ohci1394]
 [sys_init_module+261/416] sys_init_module+0x105/0x1a0
 [<c0126885>] sys_init_module+0x105/0x1a0
 [syscall_call+7/11] syscall_call+0x7/0xb
 [<c0108ddf>] syscall_call+0x7/0xb

ieee1394: Host is IRM but not root, resetting
scsi HBA driver IEEE-1394 SBP-2 protocol driver didn't set a release
method, please fix the template
ieee1394: sbp2: Logged into SBP-2 device

knodemgrd     S 00000046     0  2100      1          2107  1792
(L-TLB)
Call Trace:
 [__down_interruptible+147/240] __down_interruptible+0x93/0xf0
 [<c0107ef3>] __down_interruptible+0x93/0xf0
 [default_wake_function+0/64] default_wake_function+0x0/0x40
 [<c0113e70>] default_wake_function+0x0/0x40
 [<f89c2570>] nodemgr_serialize+0x0/0x763da90 [ieee1394]
 [__down_failed_interruptible+10/16]
__down_failed_interruptible+0xa/0x10
 [<c0107fa6>] __down_failed_interruptible+0xa/0x10
 [<f89bb2f2>] .text.lock.nodemgr+0x5f/0x7644d6d [ieee1394]
 [<f89bc1d7>] .LC1+0x0/0x7643e29 [ieee1394]
 [<f89bad40>] nodemgr_host_thread+0x0/0x76452c0 [ieee1394]
 [kernel_thread_helper+5/16] kernel_thread_helper+0x5/0x10
 [<c0107175>] kernel_thread_helper+0x5/0x10

insmod        D 00000086     0  2106   2062                    
(NOTLB)
Call Trace:
 [__down+110/192] __down+0x6e/0xc0
 [<c0107e0e>] __down+0x6e/0xc0
 [default_wake_function+0/64] default_wake_function+0x0/0x40
 [<c0113e70>] default_wake_function+0x0/0x40
 [__down_failed+11/20] __down_failed+0xb/0x14
 [<c0107f93>] __down_failed+0xb/0x14
 [<f89af5bf>] .text.lock.sbp2+0x5/0x16 [sbp2]
 [<f89af61a>] .LC1+0x0/0x9a [sbp2]
 [<f89ada36>] sbp2_start_device+0x2b6/0x2d0 [sbp2]
 [kmalloc+205/368] kmalloc+0xcd/0x170
 [<c012d90d>] kmalloc+0xcd/0x170
 [<f89c2594>] unit_directory_list+0x0/0x763da6c [ieee1394]
 [<f89b1c40>] sbp2_driver+0x0/0x24 [sbp2]
 [<f89ad529>] sbp2_probe+0x19/0x20 [sbp2]
 [<f89ba7f7>] hpsb_register_protocol+0x87/0x7645890 [ieee1394]
 [<f89b1c80>] scsi_driver_template+0x0/0x80 [sbp2]
 [<f89ad4d6>] sbp2_init+0x56/0x60 [sbp2]
 [<f89b1c40>] sbp2_driver+0x0/0x24 [sbp2]
 [<f89b1c20>] sbp2_ops+0x0/0x20 [sbp2]
 [<f89af4a8>] sbp2scsi_detect+0x8/0x20 [sbp2]
 [scsi_register_host+59/144] scsi_register_host+0x3b/0x90
 [<c023e56b>] scsi_register_host+0x3b/0x90
 [<f89b1c80>] scsi_driver_template+0x0/0x80 [sbp2]
 [<f89b1d00>] +0x0/0x160 [sbp2]
 [<f89af590>] sbp2_module_init+0x50/0x7a [sbp2]
 [<f89b1c80>] scsi_driver_template+0x0/0x80 [sbp2]
 [sys_init_module+261/416] sys_init_module+0x105/0x1a0
 [<c0126885>] sys_init_module+0x105/0x1a0
 [syscall_call+7/11] syscall_call+0x7/0xb
 [<c0108ddf>] syscall_call+0x7/0xb

scsi_eh_2     S 00000046     0  2107      1                2100
(L-TLB)
Call Trace:
 [__down_interruptible+147/240] __down_interruptible+0x93/0xf0
 [<c0107ef3>] __down_interruptible+0x93/0xf0
 [default_wake_function+0/64] default_wake_function+0x0/0x40
 [<c0113e70>] default_wake_function+0x0/0x40
 [__wake_up+21/48] __wake_up+0x15/0x30
 [<c0113f25>] __wake_up+0x15/0x30
 [__down_failed_interruptible+10/16]
__down_failed_interruptible+0xa/0x10
 [<c0107fa6>] __down_failed_interruptible+0xa/0x10
 [.text.lock.scsi_error+65/85] .text.lock.scsi_error+0x41/0x55
 [<c02413cc>] .text.lock.scsi_error+0x41/0x55
 [scsi_error_handler+0/384] scsi_error_handler+0x0/0x180
 [<c0241020>] scsi_error_handler+0x0/0x180
 [kernel_thread_helper+5/16] kernel_thread_helper+0x5/0x10
 [<c0107175>] kernel_thread_helper+0x5/0x10


Thanks,
~Randy



