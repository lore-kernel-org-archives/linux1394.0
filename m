From: Andrew Morton <akpm@osdl.org>
Subject: Fw: [Bugme-new] [Bug 4172] New: video camera not recognized in 2.6;
 works in 2.4
Message-Id: <20050205145203.3c2f52d2.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  5 14:54:21 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: michael.elbaum@weizmann.ac.il


Begin forwarded message:

Date: Sat, 5 Feb 2005 14:46:04 -0800
From: bugme-daemon@osdl.org
To: bugme-new@lists.osdl.org
Subject: [Bugme-new] [Bug 4172] New: video camera not recognized in 2.6; works in 2.4


http://bugme.osdl.org/show_bug.cgi?id=4172

           Summary: video camera not recognized in 2.6; works in 2.4
    Kernel Version: 2.6
            Status: NEW
          Severity: normal
             Owner: bcollins@debian.org
         Submitter: michael.elbaum@weizmann.ac.il


Distribution: Gentoo
Hardware Environment: IBM Thinkpad T42, HP Omnibook 6100
Software Environment: Gnome
Problem Description: 

When I plug in a digital video camera (JVC GR-DVL9800) it appears on the bus
when using a 2.4 kernel, but not in 2.6 (neither devfs nor udev). I get an error
in /var/log/messages:
Feb  4 16:32:24 localhost ohci1394: fw-host0: SelfID received, but NodeID
invalid (probably new bus reset occurred): 0000FFC0

I recorded all sorts of information around that, and I'll attach it as a file.
The kernel seems to recognize my FW card alright (from firewiredirect) but not
the camera. I'd expect the camera itself, but in 2.4 it works perfectly, at
least as root. I can use kino, dvcont, or whatever there.

I tried the stock kernel 2.6.10 to make sure it's not a Gentoo issue.


Steps to reproduce:

------- You are receiving this mail because: -------
You are on the CC list for the bug, or are watching someone who is.



