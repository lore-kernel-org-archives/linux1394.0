Message-ID: <1068214628.3faba96411a1e@webmail.netregistry.net>
From: Dmitri Katchalov <dmitrik@users.sourceforge.net>
Subject: ohci1394 sleeping in invalid context
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  7 06:18:11 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

I'm trying to get ieee1394 working on my linux box.
I'm getting these messages in the attached kern.log
gscanbus seems to work at first. It shows reasonable info
for the host controller. But if I run it with my DV camera 
plugged in it says:

Error while reading from IEEE1394: : Resource temporarily unavailable
something is wrong here
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
<repeated many times>

I'm running -test9 kernel, ieee1394 revision 1067 fresh from CVS.
P4 w/HT, ABIT IS7 M/B, TI host controller, Sony DCR-TRV17E camera

I'm happy to investigate it further. I appreciate any suggestions.

Regards,
Dmitri

PS: Please CC: me when replying. Thanks



<modprobe ohci1394>

Nov  8 10:00:11 box kernel: raw1394: /dev/raw1394 device initialized
Nov  8 10:00:13 box kernel: ohci1394: $Rev: 1067 $ Ben Collins <bcollins@debian.org>
Nov  8 10:00:13 box kernel: ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[17] 
MMIO=[f2008000-f20087ff]  Max Packet=[2048]
Nov  8 10:00:13 box kernel: Debug: sleeping function called from invalid context
at mm/slab.c:1856
Nov  8 10:00:13 box kernel: in_atomic():1, irqs_disabled():0
Nov  8 10:00:13 box kernel: Call Trace:
Nov  8 10:00:13 box kernel:  [__might_sleep+171/201] __might_sleep+0xab/0xc9
Nov  8 10:00:13 box kernel:  [kmem_cache_alloc+464/469] kmem_cache_alloc+0x1d0/0x1d5
Nov  8 10:00:13 box kernel:  [dup_task_struct+41/218] dup_task_struct+0x29/0xda
Nov  8 10:00:13 box kernel:  [recalc_task_prio+144/426] recalc_task_prio+0x90/0x1aa
Nov  8 10:00:13 box kernel:  [copy_process+192/3524] copy_process+0xc0/0xdc4
Nov  8 10:00:13 box kernel:  [do_fork+77/375] do_fork+0x4d/0x177
Nov  8 10:00:13 box kernel:  [kernel_thread+133/143] kernel_thread+0x85/0x8f
Nov  8 10:00:13 box kernel:  [_end+945222936/1069536040]
nodemgr_host_thread+0x0/0x18e [ieee1394]
Nov  8 10:00:13 box kernel:  [kernel_thread_helper+0/11]
kernel_thread_helper+0x0/0xb
Nov  8 10:00:13 box kernel:  [_end+945224068/1069536040]
nodemgr_add_host+0x106/0x15d [ieee1394]
Nov  8 10:00:13 box kernel:  [_end+945222936/1069536040]
nodemgr_host_thread+0x0/0x18e [ieee1394]
Nov  8 10:00:13 box kernel:  [_end+945205727/1069536040]
highlevel_add_host+0x90/0x9e [ieee1394]
Nov  8 10:00:13 box kernel:  [_end+945202686/1069536040] hpsb_add_host+0x6f/0x95
[ieee1394]
Nov  8 10:00:13 box kernel:  [_end+945632088/1069536040]
ohci1394_pci_probe+0x422/0x5b1 [ohci1394]
Nov  8 10:00:13 box kernel:  [_end+945622622/1069536040]
ohci_irq_handler+0x0/0x9dc [ohci1394]
Nov  8 10:00:13 box kernel:  [pci_device_probe_static+77/94]
pci_device_probe_static+0x4d/0x5e
Nov  8 10:00:13 box kernel:  [__pci_device_probe+56/75] __pci_device_probe+0x38/0x4b
Nov  8 10:00:13 box kernel:  [pci_device_probe+44/72] pci_device_probe+0x2c/0x48
Nov  8 10:00:13 box kernel:  [bus_match+61/101] bus_match+0x3d/0x65
Nov  8 10:00:13 box kernel:  [driver_attach+89/131] driver_attach+0x59/0x83
Nov  8 10:00:13 box kernel:  [bus_add_driver+158/177] bus_add_driver+0x9e/0xb1
Nov  8 10:00:13 box kernel:  [pci_register_driver+122/154]
pci_register_driver+0x7a/0x9a
Nov  8 10:00:13 box kernel:  [_end+945128253/1069536040] ohci1394_init+0x15/0x3e
[ohci1394]
Nov  8 10:00:13 box kernel:  [sys_init_module+381/788] sys_init_module+0x17d/0x314
Nov  8 10:00:13 box kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Nov  8 10:00:13 box kernel: 
Nov  8 10:00:14 box kernel: ieee1394: Host added: ID:BUS[0-00:1023] 
GUID[00508d0000f067f0]

<Running gscanbus at this point>

Nov  8 10:07:44 box kernel: Debug: sleeping function called from invalid context
at include/asm/semaphore.h:119
Nov  8 10:07:44 box kernel: in_atomic():1, irqs_disabled():1
Nov  8 10:07:44 box kernel: Call Trace:
Nov  8 10:07:44 box kernel:  [__might_sleep+171/201] __might_sleep+0xab/0xc9
Nov  8 10:07:44 box kernel:  [_end+945201778/1069536040] hpsb_ref_host+0x27/0xd5
[ieee1394]
Nov  8 10:07:44 box kernel:  [_end+945578409/1069536040]
state_initialized+0x207/0x326 [raw1394]
Nov  8 10:07:44 box kernel:  [_end+945591085/1069536040] raw1394_write+0x0/0x125
[raw1394]
Nov  8 10:07:44 box kernel:  [_end+945574735/1069536040]
__alloc_pending_request+0x27/0x46 [raw1394]
Nov  8 10:07:44 box kernel:  [_end+945591339/1069536040]
raw1394_write+0xfe/0x125 [raw1394]
Nov  8 10:07:44 box kernel:  [_end+945591085/1069536040] raw1394_write+0x0/0x125
[raw1394]
Nov  8 10:07:44 box kernel:  [vfs_write+161/268] vfs_write+0xa1/0x10c
Nov  8 10:07:44 box kernel:  [sys_write+63/93] sys_write+0x3f/0x5d
Nov  8 10:07:44 box kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Nov  8 10:07:44 box kernel: 





