Message-ID: <3DB54DC5.9030205@softwarekombinat.de>
From: Norbert Wagner <nw@softwarekombinat.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Best way to iso receive in kernel space?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 06:19:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I currently write a driver for an IEEE1394-based frame grabber, and I just 
finished (more or less) it's V4L2 - interface.
To have something to show at all, I use a highlevel-iso-handler (registered via 
   hpsb_register_highlevel()) to get iso packages and combine them to video fields.

Well, I think the time has come to change to DMA transfer, but I am not sure 
about how to start on this. The dv1394 and video1394 modules seem to directly 
use ohci1394, but I wonder if there is (or at least should be) a way to do iso 
transfer without using the lowlevel stuff?

Is the new rawiso - interface someone mentioned on the list something I might be 
able to use? ( Didn't have a look at it by now )

What is the overall state of iso management in the IEEE1394 subsystem? Is it 
expected to change in the near future?

I would really appreciate your comments, as I don't really know where to start.

The driver will be part of my diplom thesis, so if there is anything in the area 
of iso transfer, dv1394<->v4l2 (...) waiting for contribution, I would be happy 
to do so. 'Just need someone to turn my head into the right direction...

Thank's in advance,
Norbert Wagner







