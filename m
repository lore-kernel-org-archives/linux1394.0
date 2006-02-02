From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 5998] New: oops on mount "kernel access of bad
 area, sig: 11 [#1]"
Message-Id: <20060202150719.0dafc8ae.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 15:06:02 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Thu, 2 Feb 2006 15:03:45 -0800
From: bugme-daemon@bugzilla.kernel.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 5998] New: oops on mount "kernel access of bad area, sig: 11 [#1]"


http://bugzilla.kernel.org/show_bug.cgi?id=5998

           Summary: oops on mount "kernel access of bad area, sig: 11 [#1]"
    Kernel Version: 2.6.15-rc5
            Status: NEW
          Severity: normal
             Owner: drivers_ieee1394@kernel-bugs.osdl.org
         Submitter: johnstul@us.ibm.com


Most recent kernel where this bug did not occur: unknown
Distribution: Ubuntu
Hardware Environment: ppc32 Apple Mac mini
Problem Description:

After over 10 days of uptime, mounting and unmounting my external firewire
hardddrive for backups, I got the following OOPs today when trying to mount the
drive. I've seen problems where the cable gets bumped loose and I'll see
something similar, however I have not been able to verify if the cable was
secure when this occured.  The mount command is still hung, but the box seems to
be running fine.

ieee1394: sbp2: aborting sbp2 command
sd 0:0:0:0: 
        command: cdb[0]=0x28: 28 00 09 27 c0 03 00 00 02 00
ieee1394: sbp2: aborting sbp2 command
sd 0:0:0:0: 
        command: cdb[0]=0x0: 00 00 00 00 00 00
Oops: kernel access of bad area, sig: 11 [#1]
PREEMPT 
NIP: C0023FF8 LR: C0023FF8 SP: EFC0FEB0 REGS: efc0fe00 TRAP: 0300    Not tainted
MSR: 00001032 EE: 0 PR: 0 FP: 0 ME: 1 IR/DR: 11
DAR: 00000000, DSISR: 40000000
TASK = c134b230[317] 'scsi_eh_0' THREAD: efc0e000
Last syscall: -1 
GPR00: 00000000 EFC0FEB0 C134B230 00000001 C05BDE28 FFFFFFFF C0650000 C0664E84 
GPR08: 00040000 00000001 C13DF400 EFC0E000 C0650000 00000000 00000000 00000000 
GPR16: 00000000 C02EF5A0 C06070EC C0586F7C C06070EC C0586F7C C06070EC C0650000 
GPR24: 00000003 C13EE204 C13EE268 00000001 00009032 00000000 C13EE1C0 C02EF440 
NIP [c0023ff8] complete+0x28/0x90
LR [c0023ff8] complete+0x28/0x90
Call trace:
 [c02ef45c] scsi_eh_done+0x1c/0x30
 [c03248b8] sbp2scsi_abort+0x158/0x170
 [c02efbcc] scsi_send_eh_cmnd+0x10c/0x1a0
 [c02efce8] scsi_eh_tur+0x88/0xe0
 [c02f0930] scsi_error_handler+0x450/0xa10
 [c00437e8] kthread+0x108/0x110
 [c0007534] kernel_thread+0x44/0x60
note: scsi_eh_0[317] exited with preempt_count 1


Steps to reproduce: Not easily reproduced.

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



