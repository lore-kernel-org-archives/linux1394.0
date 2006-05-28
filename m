Subject: poll interface for video1394
From: David Moore <dcm@MIT.EDU>
Message-Id: <1148845663.3820.6.camel@pisces.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 28 12:48:03 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I notice that the video1394 driver does not implement the "poll" file
operation, which would allow user-space code to use select() or poll()
to determine if a new frame of video is available for dequeuing.  This
would be especially convenient to use in a toolkit such as gtk+, which
already has its own main loop, and is thus not convenient to have a
blocking ioctl, or to have to constantly poll the status with an ioctl.

Is there any particular reason why the poll file operation is not
implemented?  If I were to write a patch to video1394 to add such
support, would it be welcomed?

I considered just using raw1394's iso support to accomplish the same
thing, but it looks to me like that would still require me to assemble
the iso packets into frames in userspace unlike video1394 which does it
in the DMA domain.

Thanks,

David




