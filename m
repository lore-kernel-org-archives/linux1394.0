From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 6093] New: ieee1394 storage disconnects
 abruptly
Message-Id: <20060218124355.67a9230c.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 18 12:46:01 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, "bugme-daemon@kernel-bugs.osdl.org" <bugme-daemon@bugzilla.kernel.org>, kevkim55@yahoo.com


Begin forwarded message:

Date: Sat, 18 Feb 2006 04:43:33 -0800
From: bugme-daemon@bugzilla.kernel.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 6093] New: ieee1394 storage disconnects abruptly


http://bugzilla.kernel.org/show_bug.cgi?id=6093

           Summary: ieee1394 storage disconnects abruptly
    Kernel Version: 2.6.13-15
            Status: NEW
          Severity: normal
             Owner: io_scsi@kernel-bugs.osdl.org
         Submitter: kevkim55@yahoo.com


Most recent kernel where this bug did not occur: 2.6.13-15
Distribution: SuSE 10.0
Hardware Environment: Intel P4M, Texas Instruments ieee1394 link on BenQ 
JoyBook DH3000
Software Environment:
Problem Description: External storage connected thru'  ieee1394 disconnects 
unexpectedly.

Steps to reproduce:
A Maxtor 300 gigs HD connected by means of ieee1394. Of the 11 partitions, two 
reiserfs partitions are mounted by Hotplug which triggers a custom script 
whenever the device is powered/connected. The rest are NTFS, which are 
accessed thru' autofs. 
Whenever I access this disk for say compiling a package on one of the reiserfs 
partitions or to read from or write to the command that I used be it make, cp 
or whatever just hangs. Doing a 'cat /proc/scsi/scsi' tells me that the device 
Maxtor OneTouch II is attached. But accessing device nodes under dev directory 
(/dev/sda[1-11]) fails because, these nodes get removed for a reason I don'e 
understand and thatz why I'm filing this bug report. 
The only option to get this device back online is to reboot as unloading and 
re-inserting the scsi_mod,sd_mod,ieee1394,sbp2 modules don't do the trick I 
expect nor repowering/reconnecting the device brings it online. 
This happens most of the time, if not all the time. I can tell one thing 
though, the times when the storage device worked without getting disconnected, 
there was nothing common. OK, what I'm trying to say is that this might not be 
reproducible under the exact same conditions. Sometimes it works fine but, 
most of the times it just vanishes.

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



