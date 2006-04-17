From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 6400] New: IEEE1394 related freezes on ppc64
Message-Id: <20060417123803.1b467564.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 17 12:39:02 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Begin forwarded message:

Date: Mon, 17 Apr 2006 11:58:35 -0700
From: bugme-daemon@bugzilla.kernel.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 6400] New: IEEE1394 related freezes on ppc64


http://bugzilla.kernel.org/show_bug.cgi?id=6400

           Summary: IEEE1394 related freezes on ppc64
    Kernel Version: 2.6.12
            Status: NEW
          Severity: normal
             Owner: drivers_ieee1394@kernel-bugs.osdl.org
         Submitter: ericvh@gmail.com


Most recent kernel where this bug did not occur:
Distribution: Ubuntu
Hardware Environment: ppc64 (Apple G5)
Software Environment: 
Problem Description:

I have experienced chronic freezes when using IEEE1394 on PPC64 kernels -- I
don't seem to see these problems on 32-bit x86.  When the problem occurs the
entire system freezes and I don't see anything in debug-output or syslog to clue
me into the problem.

The problem is most likely to occur when using an IEEE1394 camera (such as an
Apple iSight).  Problem seems to occur rather quickly (within 5-10 minutes of
activating the camera via GnomeMeeting or other application).

I also have witnessed the problems with IEEE1394 connected storage (such as an
iPod) -- although the problem typically takes longer to happen (3-4 hours).

Perhaps some sort of a race condition complicated by large amounts of data transfer?

I don't believe this is the same problem as Bug#6393 as I don't have the
configuration it details.

Steps to reproduce:

Connect an IEEE1394 camera, access using Gnome Meeting, wait for system to go
unresponsive (sorry I don't have a better reproduction procedure..I've had this
problem for 2 years, and held off trying to find a better way to describe or
fault isolate the problem).

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



