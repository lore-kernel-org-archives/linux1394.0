From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: clean up on crash broken
MIME-Version: 1.0
Message-Id: <200304151031.29711.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 10:32:08 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm monitoring one of two cameras using coriander (using the video1394 
driver).  After an application crash, I can't restart coriander 
(VIDEO1394_LISTEN_CHANNEL ioctl failed!) and I can no longer remove the 
video1394, ohci1394, or ieee139 kernel modules.  Unplugging all 1394 
devices doesn't help.  The error I get is:

rmmod video1394 ohci1394 ieee1394
video1394: Device or resource busy
ohci1394: Device or resource busy
ieee1394: Device or resource busy

It used to be that I could always reload the drivers to get the 1394 
system to properly reset.  But now I will have to re-boot.  This really 
makes the 1394 system useless for me.

The kernel is 2.4.20 with the (linux-2.4 branch) tarball from April 14 
running on a single Athlon.  The kernel also has the low-latency, 
premption, and O(1) patches.

-Dan



