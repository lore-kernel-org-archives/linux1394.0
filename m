From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Streaming Video to Disk
Message-ID: <Pine.LNX.4.56.0310161549400.16557@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 12:55:11 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I was just wondering if anyone could help me out with a problem I'm
having.  This may not be the appropriate forum, but I know many of you
have extensive experience with firewire cameras and streaming data from
them.

I'm using 3 firewire cameras at 640x480_yuv411 resolution at 15 fps.

What would be the best way to stream this data to disk?

Right now, I have 2 threads in a consumer/producer design using double
buffering, however after sometimes if I need to flush the buffer to disk
it takes a long time for the operating system to reschedule my threads...
thus everything hangs while the I/O is being performed and I lose images
which is a bad thing to happen....

Any ideas?

Thanks,

-- Andrew




