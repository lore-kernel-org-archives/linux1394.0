From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with
 external firewire hard drive
Message-Id: <20040411122134.30858beb.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 11 12:22:05 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Sun, 11 Apr 2004 04:58:20 -0700
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 2493] New: hard freeze on heavy load with external firewire hard drive


http://bugme.osdl.org/show_bug.cgi?id=2493

           Summary: hard freeze on heavy load with external firewire hard
                    drive
    Kernel Version: 2.6.4 and 2.6.4
            Status: NEW
          Severity: high
             Owner: andmike@us.ibm.com
         Submitter: thomas@undata.org


Distribution:
Gentoo

Hardware Environment:
Toshiba Satellite 3000-512 laptop
Pentium III 1Ghz
512Mb ram
Maxtor 5000DV 160Gb external firewire drive
Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller

Software Environment:
Vanilla linux kernels 2.6.4 and 2.6.5
All drives formatted with reiserfs

Problem Description:
The system freezes totally (unresponsive to mouse, keyboard and network events)
when putting heavy load on an external firewire drive (reiserfs)

Steps to reproduce:
Impose a heavy load on the drive (emerging huge softwares on gentoo, editing
large multimedia files, etc...)

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



