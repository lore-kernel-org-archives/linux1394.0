Subject: Re: VIDEO1394_LISTEN_WAIT_BUFFER Problem
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Law11-F87xKjtgZe0J6000159c6@hotmail.com>
References: <Law11-F87xKjtgZe0J6000159c6@hotmail.com>
Message-Id: <1058378220.548.32.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 10:58:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: P P <frikindor3@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-07-16 at 12:15, P P wrote:
> Hi, I'm working on a Point Grey's Dragonfly digital camera, black and white 
> in a research projet to detect and track shapes in realtime.
> 
> I'm trying to configure the dma transmission using the minimum possible 
> buffers because I need real time processing and no delay in the reception of 
> the frames, but when I set the dma buffers to 1 or 2, I always get de 
> VIDEO1394_LISTEN_WAIT_BUFFER ioctl failed.

The number of buffers has no direct impact on the latency. video1394
does not wait until all the buffers are filled and then start returning
the tail of a circular queue. Rather, it returns asap with as many
"ready" frames as possible. The key to minimizing latency is how you
process the returned buffers. video1394 always tells how many frames are
available upon return from VIDEO1394_LISTEN_WAIT_BUFFER. You can skip
(video1394_wait.buffer - 1) frames and only process the last, most
recent frame.

> When I made ONLY capture and draw frame, I have no problem even with high 
> number of  buffers, but when I put the postprocessing, the high number (3 or 
> more) of buffers translates to delay (which I can't accept due that realtime 
> is needed), and if I put 2 buffers I get the ioctl crash after 2 or 3 
> seconds. And I'm not able to get it work with only one buffer.

One buffer will never work; 2 is the minimum because video1394 must be
filling one frame internally while your application has a different
frame. 2 buffers works for me. Does it work for you with libdc1394
examples?

My suggestion is to use two threads: one to read from video1394 and
another to process the image. Make sure upon return from
VIDEO1394_LISTEN_WAIT_BUFFER, you advance a "next available frame"
pointer using video1394_wait.buffer.





