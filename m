From: "P P" <frikindor3@hotmail.com>
Subject: VIDEO1394_LISTEN_WAIT_BUFFER Problem
Mime-Version: 1.0
Message-ID: <Law11-F87xKjtgZe0J6000159c6@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 09:16:17 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, I'm working on a Point Grey's Dragonfly digital camera, black and white 
in a research projet to detect and track shapes in realtime.

I'm trying to configure the dma transmission using the minimum possible 
buffers because I need real time processing and no delay in the reception of 
the frames, but when I set the dma buffers to 1 or 2, I always get de 
VIDEO1394_LISTEN_WAIT_BUFFER ioctl failed.

When I made ONLY capture and draw frame, I have no problem even with high 
number of  buffers, but when I put the postprocessing, the high number (3 or 
more) of buffers translates to delay (which I can't accept due that realtime 
is needed), and if I put 2 buffers I get the ioctl crash after 2 or 3 
seconds. And I'm not able to get it work with only one buffer.

Any suggestion??

I tested working without DMA, but the frame rate dropped to 20 fps, and I 
need the 30 fps of the camera.

_________________________________________________________________
MSN 8 with e-mail virus protection service: 2 months FREE* 
http://join.msn.com/?page=features/virus




