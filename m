From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 65151] firewire_ohci 0000:07:03.0: failed to read phy reg 2
Date: Wed, 25 Dec 2013 14:09:19 +0000
Message-ID: <bug-65151-52301-pgsATE7UHq@https.bugzilla.kernel.org/>
In-Reply-To: <bug-65151-52301@https.bugzilla.kernel.org/>
References: <bug-65151-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=65151

--- Comment #1 from Mikhail <mikhail.v.gavrilov@gmail.com> ---
[    1.466013] firewire_ohci 0000:07:03.0: failed to read phy reg 2
[    1.466059] CPU: 1 PID: 131 Comm: systemd-udevd Not tainted
3.12.6-300.fc20.i686+PAE #1
[    1.466061] Hardware name:                  /DQ35JO, BIOS
JOQ3510J.86A.0559.2007.0726.0425 07/26/2007
[    1.466063]  00000000 00000000 f72a5c4c c09ac931 00000067 f72a5c6c f81e0f14
f49f7064
[    1.466069]  f81e685c 00000002 f720c000 10000000 80000000 f72a5c9c f81e441c
f72a5c84
[    1.466073]  f7ef2627 00000012 00000016 f7efc500 00000000 f7efc528 f720c000
f81e6160
[    1.466078] Call Trace:
[    1.466086]  [<c09ac931>] dump_stack+0x41/0x52
[    1.466093]  [<f81e0f14>] read_phy_reg+0xa4/0xc0 [firewire_ohci]
[    1.466097]  [<f81e441c>] ohci_enable+0x37c/0x570 [firewire_ohci]
[    1.466103]  [<f7ef2627>] ? fw_compute_block_crc+0x27/0x40 [firewire_core]
[    1.466107]  [<f7ef2820>] fw_card_add+0x40/0x70 [firewire_core]
[    1.466111]  [<f81e567a>] pci_probe+0x62a/0x722 [firewire_ohci]
[    1.466116]  [<c06c391f>] pci_device_probe+0x6f/0xb0
[    1.466120]  [<c0783165>] driver_probe_device+0x105/0x380
[    1.466123]  [<c06c386e>] ? pci_match_device+0x9e/0xb0
[    1.466126]  [<c0783491>] __driver_attach+0x71/0x80
[    1.466128]  [<c0783420>] ? __device_attach+0x40/0x40
[    1.466131]  [<c07814b7>] bus_for_each_dev+0x47/0x80
[    1.466133]  [<c0782bde>] driver_attach+0x1e/0x20
[    1.466136]  [<c0783420>] ? __device_attach+0x40/0x40
[    1.466139]  [<c07827e7>] bus_add_driver+0x1d7/0x2b0
[    1.466142]  [<c0783a39>] driver_register+0x59/0xe0
[    1.466145]  [<f7e2a000>] ? 0xf7e29fff
[    1.466148]  [<c06c27c2>] __pci_register_driver+0x32/0x40
[    1.466152]  [<f7e2a04f>] fw_ohci_init+0x4f/0x1000 [firewire_ohci]
[    1.466155]  [<c04020ca>] do_one_initcall+0xca/0x190
[    1.466160]  [<c04e0c98>] ? tracepoint_module_notify+0x118/0x160
[    1.466162]  [<f7e2a000>] ? 0xf7e29fff
[    1.466167]  [<c044ab1f>] ? set_memory_nx+0x5f/0x70
[    1.466171]  [<c09aa0a9>] ? set_section_ro_nx+0x54/0x59
[    1.466174]  [<c04b8d6a>] load_module+0x1bfa/0x2300
[    1.466178]  [<c04b95d5>] SyS_finit_module+0x75/0xc0
[    1.466182]  [<c0529f3b>] ? vm_mmap_pgoff+0x7b/0xa0
[    1.466187]  [<c09b9a8d>] sysenter_do_call+0x12/0x28
[    1.466352] firewire_ohci: probe of 0000:07:03.0 failed with error -16

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



