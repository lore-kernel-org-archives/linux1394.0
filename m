From: "pat leang" <pkleang@hotmail.com>
Subject: critical trigger
Mime-Version: 1.0
Message-ID: <BAY8-F16gXdoLqixxvo00003d53@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 13 10:20:06 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Say I'm using the trigger mode for a particular camera, and that I have 2 
dma buffers set up.  1 buffer will be used internally for video1394 to fill 
up, and I guess the other will be the working buffer for me to use.  If the 
next set of triggers occur before the new image is able to be put into the 
working buffer, does the function call dc1394_dma_single_capture(..) just 
keep returning the same image in the working buffer or does it wait for a 
new image?  If it keeps returning the same image, is there a way to know 
that the image has been returned and processed before?

I want to set it up so that when I make the call 
dc1394_dma_single_capture(..), I don't want it to return with what is 
already in the working buffer at that time, but the contents of the buffer 
corresponding to the next trigger event that will occur.  This way, I will 
know that the image corresponds with the current trigger event, and not from 
a past event.  This is for real-time processing, and I want to be able to 
time-stamp each triggered image.

Thank you for any help.

_________________________________________________________________
>From Beethoven to the Rolling Stones, your favorite music is always playing 
on MSN Radio Plus. No ads, no talk. Trial month FREE!  
http://join.msn.com/?page=offers/premiumradio




