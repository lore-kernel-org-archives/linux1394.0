From: "pat leang" <pkleang@hotmail.com>
Subject: clearing buffer when triggering
Mime-Version: 1.0
Message-ID: <BAY8-F104PETR3oK7R100051156@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 19 17:30:03 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here is what I've noticed with triggering an ohci compliant camera.  I use 
dma, format7, with the trigger on.  After setting everything up and turning 
on the trigger modem if the trigger events occur before 
dc1394_dma_multi_capture(..) is called, then the triggered images are stored 
into the buffer.  When the dc1394_dma_multi_capture(...) function is then 
called, it will return immediately with an image from the buffer.  However, 
if no trigger events occur before the dc1394_dma_multi_capture(...) function 
is called, then when it is called, it will wait indefinitely for the new 
image.

What I want to do is whenever the dc1394_dma_multi_capture(...) function is 
called, it will disregard whatever is in the buffer and will always wait for 
a new image at the next trigger event.

Does anyone know how to do this?  Or possibly clear the buffer, and make 
dc1394_dma_multi_capture(...) think that nothing is in the buffer?

Thanks for any help.

_________________________________________________________________
It�s our best dial-up Internet access offer: 6 months @$9.95/month. Get it 
now!  http://join.msn.com/?page=dept/dialup




