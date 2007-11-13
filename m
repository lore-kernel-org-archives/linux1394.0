From: Peter Antoniac <theSeinfeld@users.sourceforge.net>
Subject: Memory bandwidth
Date: Tue, 13 Nov 2007 10:54:57 +0200
MIME-Version: 1.0
Message-Id: <200711131054.57522.theSeinfeld@users.sourceforge.net>
Reply-To: theSeinfeld@users.sourceforge.net
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>, linux1394-devel@lists.sourceforge.net

Hi,

I have a practical questions for the linux people. Is there any way that we 
can measure the system memory bandwidth when using the libdc? I mean, 
something to tell me at each moment how much memory is read/write in the 
application/libraries. I know that you have the strace/ltrace and there is 
also valgrind for the heap, but is there any tool that could give you some 
human readable data in a easy to set up environment? I know that we have the 
DMA and that the Firewire bus will choke before the DDR2 will :), but I would 
like to have some experimental measurements available...

Thank you...

Cheers,
Peter
-- 
 Peter Antoniac, PhD
 https://launchpad.net/~theseinfeld
 GIT/CS a C+++ UL+++$ w--- PGP++ e++++



