From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bug 2146] New: ieee1394 and/or kernel interface for hotplug is
 broken in mm-sources
Message-Id: <20040219110725.667e1ad8.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 11:13:08 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dale_d@telusplanet.net

Some problems with the new 1394 code?

Begin forwarded message:

Date: Thu, 19 Feb 2004 07:41:42 -0800
From: bugme-daemon@osdl.org
To: akpm@digeo.com
Subject: [Bug 2146] New: ieee1394 and/or kernel interface for hotplug is broken in mm-sources


http://bugme.osdl.org/show_bug.cgi?id=2146

           Summary: ieee1394 and/or kernel interface for hotplug is broken
                    in mm-sources
    Kernel Version: 2.6.x
            Status: NEW
          Severity: high
             Owner: akpm@digeo.com
         Submitter: dale_d@telusplanet.net


Distribution:Gentoo
Hardware Environment:Pentium 4
Software Environment:
Problem Description:Firewire is broken in mm-sources

Steps to reproduce:
1 plug in iPod
2 modprobe ohci1394
3 modprobe sbp2
( /dev/sda1 and /dev/sda2 get created at this point )
4 mount the iPod (/dev/sda2)
5 umount the iPod (/dev/sda2)
6 rmmod sbp2
7 rmmod ohci1394
8 repeat steps 2 and 3
( /dev/sdas1 and /dev/sda2 DO NOT Get created at this point )
9 rmmod sbp2
10 rmmod ohci1394
(system either errors or freezes at this point)

Please let me know what other information you require to fix this.  I'd really
like to run the mm-sources but I can't with the firewire in the state it is in.
   The firewire works perfectly in regualr 2.6.x kernels.

------- You are receiving this mail because: -------
You are the assignee for the bug, or are watching the assignee.



