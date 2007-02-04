Message-ID: <45C5AB92.4080103@s5r6.in-berlin.de>
Date: Sun, 04 Feb 2007 10:46:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: video1394 module, libdc1394 and bad images
References: <1169198453.7201.29.camel@obus>
In-Reply-To: <1169198453.7201.29.camel@obus>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: marpemar@iti.upv.es
Cc: linux1394-devel@lists.sourceforge.net

Martin Peris wrote on 2007-01-19:
> I have a problem, I am using libdc1394 in order to transfer images from
> 3 identical cameras of 6.6Mpixels at the same time.

What are the versions of libraries and kernel, and what hardware do you
use? (FireWire controller, mainboard, CPU)

> If any one of you are familiar with libdc1394 would know that there is 2
> kind of capture calls: dc1394_capture and dc1394_capture_dma. The
> difference I think is obvious.
> 
> The problem is that when I retrieve the images with the call to
> dc1394_capture_dma some times I get wrong images (you can get an example
> of this by downloading this file:  http://www.megaupload.com/?d=69X8TE36
> 
> But when I use dc1394_capture the images are right but it is a lot
> slower than dc1394_capture_dma and more over if I try to get images from
> the 3 cameras at a time the call to dc1394_capture hangs.
> 
> Investigating a bit I arrived to the conclusion that the firewire loses
> some packages.
> 
> When the camera starts to send a frame the first packet of the frame has
> a control bit on the header set to 1 that allows us to identify that the
> frame starts there. With the dc1394_capture call all the packets are
> sent to the libdc1394 function _dc1394_video_iso_handler. This function
> when receives the first packet of a frame sets a buffer_offset counter
> to 0 and when this counter arrives to the size of the image then sets a
> variable indicating that a frame is available, but if for any reason
> some packets are lost and a packet with the control bit set arrives
> before the frame is complete just restarts de buffer_offset counter to 0
> so I allways get a good image.
> 
> But this behavior can not be acheived with the dc1394_capture_dma call
> because it calls to the functions in video1394 module. Tracking back the
> calls I found out that the function ohci1394_init_iso_tasklet is called
> from the function alloc_dma_is_ctx in video1394 module, since
> ohci1394_init_iso_tasklet just registers a kernel tasklet_struct that
> wakes up a function when the dma transfer is complete I can not have
> access to the data packets received. Because those packets are handled
> directly from the hardware, I mean, the hardware sends each packet
> stright forward to the dma allocated memory and send a signal when the
> size of dma buffer is reached.
> 
> Can any one confirm that the last paragrah is true?

There are different ways how OHCI controllers fill the buffers but I
didn't memorize which one video1394 uses. You could have look into the
OHCI 1.1 specification which is linked from www.linux1394.org.
-- 
Stefan Richter
-=====-=-=== --=- --=--
http://arcgraph.de/sr/



