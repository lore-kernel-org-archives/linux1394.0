Subject: dv1394 receive integrity restored
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1035647798.700.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 09:04:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I have updated dv1394 as promised to fix issues with capture as a result
of the move to interrupt handler tasklets. Please test it. It does
reduce IRQ rate by 1/250   (250 = MAX_PACKETS/2). It allocates internal
buffers equal to the number of frames initialized * MAX_PACKETS managed
by scatter/gather DMA. This means that with standard read/write ops on
the file descriptor interface there is an internal buffer of 1000
packets. Capture functionality improves not only due to increased
buffering but also because it is not dependent upon receiving every IRQ
for every packet. Finally, an added integrity check is that it verifies
every packet is received using the dbc field, which is a continuity
counter. If it is not continuous, then it increments
status.dropped_frames. This is not the ideal way to return the
information, but it does not change the interface and it does taint the
frame (or too many frames?) so a capture program can inform the operator
and abort if necessary.

Ben, I would like to get this tested and put into kernel 2.4.20. The
current verion of 2.4.20-pre includes a faulty dv1394 for reception.
That really bothers me, and it is the primary reason I worked on this;
otherwise, I would just be helping with rawiso.

There is still a remaining issue that I faced prior to my work. After
reloading the module, it oopses as soon as DMA starts, both for receive
and transmit operations. I will work on debugging this as well, but I
have to setup a new box that I can safely destroy because earlier in the
week I lost my X11/bin directory on my primary workstation!





