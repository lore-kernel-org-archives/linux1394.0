From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 6393] New: sbp2 + ohci1394 with phys_dma=0 may
 freeze system
Message-Id: <20060415150939.5c4c53bc.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 15 15:11:02 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefan-r-bz@s5r6.in-berlin.de, "bugme-daemon@kernel-bugs.osdl.org" <bugme-daemon@bugzilla.kernel.org>


Begin forwarded message:

Date: Sat, 15 Apr 2006 15:05:13 -0700
From: bugme-daemon@bugzilla.kernel.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 6393] New: sbp2 + ohci1394 with phys_dma=0 may freeze system


http://bugzilla.kernel.org/show_bug.cgi?id=6393

           Summary: sbp2 + ohci1394 with phys_dma=0 may freeze system
    Kernel Version: probably all, including 2.6.16, .15, .14...
            Status: NEW
          Severity: normal
             Owner: stefan-r-bz@s5r6.in-berlin.de
         Submitter: stefan-r-bz@s5r6.in-berlin.de


Most recent kernel where this bug did not occur: none known
Distribution: Mandrake 10.1
Hardware Environment: i386
Software Environment: Linus' kernel, linux1394.org drivers
Problem Description: System may lock up when SBP-2 disks are accessed without
using physical DMA on the 1394 host adapter.

Steps to reproduce: Compile sbp2 with CONFIG_IEEE1394_SBP2_PHYS_DMA=y, load
ohci1394 with "modprobe ohci1394 phys_dma=0", mount and access SBP-2 disk. Does
not necessarily happen with all combinations of disks and host adapters.

This bug's severity is set to "normal" instead of "high" because the mentioned
setting is rather uncommon.

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



