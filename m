Subject: video1394 module, libdc1394 and bad images
From: Martin Peris <marpemar@iti.upv.es>
Date: Fri, 19 Jan 2007 10:20:53 +0100
Message-Id: <1169198453.7201.29.camel@obus>
Mime-Version: 1.0
Reply-To: marpemar@iti.upv.es
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello every one!

I have a problem, I am using libdc1394 in order to transfer images from
3 identical cameras of 6.6Mpixels at the same time.

If any one of you are familiar with libdc1394 would know that there is 2
kind of capture calls: dc1394_capture and dc1394_capture_dma. The
difference I think is obvious.

The problem is that when I retrieve the images with the call to
dc1394_capture_dma some times I get wrong images (you can get an example
of this by downloading this file:  http://www.megaupload.com/?d=3D69X8TE36

But when I use dc1394_capture the images are right but it is a lot
slower than dc1394_capture_dma and more over if I try to get images from
the 3 cameras at a time the call to dc1394_capture hangs.

Investigating a bit I arrived to the conclusion that the firewire loses
some packages.

When the camera starts to send a frame the first packet of the frame has
a control bit on the header set to 1 that allows us to identify that the
frame starts there. With the dc1394_capture call all the packets are
sent to the libdc1394 function _dc1394_video_iso_handler. This function
when receives the first packet of a frame sets a buffer_offset counter
to 0 and when this counter arrives to the size of the image then sets a
variable indicating that a frame is available, but if for any reason
some packets are lost and a packet with the control bit set arrives
before the frame is complete just restarts de buffer_offset counter to 0
so I allways get a good image.

But this behavior can not be acheived with the dc1394_capture_dma call
because it calls to the functions in video1394 module. Tracking back the
calls I found out that the function ohci1394_init_iso_tasklet is called
from the function alloc_dma_is_ctx in video1394 module, since
ohci1394_init_iso_tasklet just registers a kernel tasklet_struct that
wakes up a function when the dma transfer is complete I can not have
access to the data packets received. Because those packets are handled
directly from the hardware, I mean, the hardware sends each packet
stright forward to the dma allocated memory and send a signal when the
size of dma buffer is reached.

Can any one confirm that the last paragrah is true?

Thank you very much!

--------------------------------------------------------------------
Martin Peris Martorell       Instituto Tecnol=C3=B3gico de Inform=C3=A1tica
Email: marpemar@iti.upv.es       Universidad Polit=C3=A9cnica de Valencia
Extension: 77242                Camino de Vera s/n 46071 Valencia
--------------------------------------------------------------------
=20=20




