Subject: SMP issues, solid hang
From: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Message-Id: <1086994479.5940.19.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 11 15:55:11 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Still trying to track down some SMP issues.. I get a solid hang
switching video modes in Coriander, works fine with 1 processor.  The
latest I tried was 2.6.7-rc2, the same thing has been happening since
2.4.21.

I'm getting no debug info out of the kernel, even on a serial console..
leads me to believe it's an interrupt issue.. perhaps the bus reset
logic or the interrupt handler?

Any suggestions for debugging or where to insert some extra locks or
prints?




