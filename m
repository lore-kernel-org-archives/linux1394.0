From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 2553] New: Loading Firewire driver causes
 badness
Message-Id: <20040420201130.3280b57f.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 20 20:14:13 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Tue, 20 Apr 2004 19:56:44 -0700
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 2553] New: Loading Firewire driver causes badness


http://bugme.osdl.org/show_bug.cgi?id=2553

           Summary: Loading Firewire driver causes badness
    Kernel Version: linux-2.6.5-mm6
            Status: NEW
          Severity: blocking
             Owner: platform_i386@kernel-bugs.osdl.org
         Submitter: gerrynjr@nfnnet.org


Distribution:
Gentoo Linux
Hardware Environment:
AthlonXp 1800+
768 megs ram
Abit NF7-S v2 (Nforce2)
Software Environment:
gcc version 3.3.2
linux-2.6.5-mm6
Problem Description:

Steps to reproduce:
load module, watch badness occur:
Apr 20 22:29:49 screamer kernel: Badness in get_phy_reg at
drivers/ieee1394/ohci1394.c:238
Apr 20 22:29:49 screamer kernel: Call Trace:
Apr 20 22:29:49 screamer kernel:  [<c02bd956>] get_phy_reg+0x116/0x120
Apr 20 22:29:49 screamer kernel:  [<c01066a4>] do_IRQ+0xb4/0x130
Apr 20 22:29:49 screamer kernel:  [<c02be69c>] ohci_devctl+0x5c/0x5d0
Apr 20 22:29:49 screamer kernel:  [<c0104a34>] common_interrupt+0x18/0x20
Apr 20 22:29:49 screamer kernel:  [<c010f354>] delay_tsc+0x14/0x40
Apr 20 22:29:49 screamer kernel:  [<c02c0788>] ohci_irq_handler+0x568/0x810
Apr 20 22:29:49 screamer kernel:  [<c0122610>] do_timer+0xe0/0xf0
Apr 20 22:29:49 screamer kernel:  [<c01062ea>] handle_IRQ_event+0x3a/0x70
Apr 20 22:29:49 screamer kernel:  [<c0106681>] do_IRQ+0x91/0x130
Apr 20 22:29:49 screamer kernel:  [<c0104a34>] common_interrupt+0x18/0x20
Apr 20 22:29:49 screamer kernel:  [<c02bd9ed>] set_phy_reg+0x8d/0x120
Apr 20 22:29:49 screamer kernel:  [<c0273446>] as_put_request+0x76/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02b3ec0>] delayed_reset_bus+0x0/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02be6b6>] ohci_devctl+0x76/0x5d0
Apr 20 22:29:49 screamer kernel:  [<c02bc6b7>] csr1212_fill_cache+0x97/0x100
Apr 20 22:29:49 screamer kernel:  [<c02b3ec0>] delayed_reset_bus+0x0/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02b135c>] hpsb_reset_bus+0x3c/0x40
Apr 20 22:29:49 screamer kernel:  [<c02b3f74>] delayed_reset_bus+0xb4/0xd0
Apr 20 22:29:49 screamer kernel:  [<c0122424>] run_timer_softirq+0xd4/0x1d0
Apr 20 22:29:49 screamer kernel:  [<c0122610>] do_timer+0xe0/0xf0
Apr 20 22:29:49 screamer kernel:  [<c011e27d>] __do_softirq+0x7d/0x80
Apr 20 22:29:49 screamer kernel:  [<c011e2a6>] do_softirq+0x26/0x30
Apr 20 22:29:49 screamer kernel:  [<c01066ed>] do_IRQ+0xfd/0x130
Apr 20 22:29:49 screamer kernel:  [<c0104a34>] common_interrupt+0x18/0x20
Apr 20 22:29:49 screamer kernel:  [<c0102053>] default_idle+0x23/0x30
Apr 20 22:29:49 screamer kernel:  [<c01020bc>] cpu_idle+0x2c/0x40
Apr 20 22:29:49 screamer kernel:  [<c04fe84d>] start_kernel+0x16d/0x190
Apr 20 22:29:49 screamer kernel:  [<c04fe4a0>] unknown_bootoption+0x0/0x120
Apr 20 22:29:49 screamer kernel:
Apr 20 22:29:49 screamer kernel: Badness in set_phy_reg at
drivers/ieee1394/ohci1394.c:267
Apr 20 22:29:49 screamer kernel: Call Trace:
Apr 20 22:29:49 screamer kernel:  [<c02bda78>] set_phy_reg+0x118/0x120
Apr 20 22:29:49 screamer kernel:  [<c01066a4>] do_IRQ+0xb4/0x130
Apr 20 22:29:49 screamer kernel:  [<c02be6b6>] ohci_devctl+0x76/0x5d0
Apr 20 22:29:49 screamer kernel:  [<c010f354>] delay_tsc+0x14/0x40
Apr 20 22:29:49 screamer kernel:  [<c02c0788>] ohci_irq_handler+0x568/0x810
Apr 20 22:29:49 screamer kernel:  [<c0122610>] do_timer+0xe0/0xf0
Apr 20 22:29:49 screamer kernel:  [<c01062ea>] handle_IRQ_event+0x3a/0x70
Apr 20 22:29:49 screamer kernel:  [<c0106681>] do_IRQ+0x91/0x130
Apr 20 22:29:49 screamer kernel:  [<c0104a34>] common_interrupt+0x18/0x20
Apr 20 22:29:49 screamer kernel:  [<c02bd9ed>] set_phy_reg+0x8d/0x120
Apr 20 22:29:49 screamer kernel:  [<c0273446>] as_put_request+0x76/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02b3ec0>] delayed_reset_bus+0x0/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02be6b6>] ohci_devctl+0x76/0x5d0
Apr 20 22:29:49 screamer kernel:  [<c02bc6b7>] csr1212_fill_cache+0x97/0x100
Apr 20 22:29:49 screamer kernel:  [<c02b3ec0>] delayed_reset_bus+0x0/0xd0
Apr 20 22:29:49 screamer kernel:  [<c02b135c>] hpsb_reset_bus+0x3c/0x40
Apr 20 22:29:49 screamer kernel:  [<c02b3f74>] delayed_reset_bus+0xb4/0xd0
Apr 20 22:29:49 screamer kernel:  [<c0122424>] run_timer_softirq+0xd4/0x1d0
Apr 20 22:29:49 screamer kernel:  [<c0122610>] do_timer+0xe0/0xf0
Apr 20 22:29:49 screamer kernel:  [<c011e27d>] __do_softirq+0x7d/0x80
Apr 20 22:29:49 screamer kernel:  [<c011e2a6>] do_softirq+0x26/0x30
Apr 20 22:29:49 screamer kernel:  [<c01066ed>] do_IRQ+0xfd/0x130
Apr 20 22:29:49 screamer kernel:  [<c0104a34>] common_interrupt+0x18/0x20
Apr 20 22:29:49 screamer kernel:  [<c0102053>] default_idle+0x23/0x30
Apr 20 22:29:49 screamer kernel:  [<c01020bc>] cpu_idle+0x2c/0x40
Apr 20 22:29:49 screamer kernel:  [<c04fe84d>] start_kernel+0x16d/0x190
Apr 20 22:29:49 screamer kernel:  [<c04fe4a0>] unknown_bootoption+0x0/0x120

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



