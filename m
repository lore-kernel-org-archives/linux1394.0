From: "pat leang" <pkleang@hotmail.com>
Subject: Re: critical trigger
Mime-Version: 1.0
Message-ID: <BAY8-F82eHc0JIquPdb00010cc8@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 23:35:15 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

Yes, I call dc1394_dma_single_capture() before sending the trigger, and it 
seems to work fine.  However, I will be doing this over 30 fps over several 
hours.  Will it ever get out of synchronization or phase, in which case, the 
image returned is one from the buffer and not the one corresponding to the 
next trigger event?  I just want to make sure that when 
dc1394_dma_single_capture() is called, it will return the image 
corresponding to the next trigger event, and will not care what is in the 
current buffer.  If this is the case, then I guess the num_dma_buffers 
should be irrelevant under trigger control.  If it does look at the buffer, 
then it would be possible to be out of synchonization, the return image 
would be a past image, and there would be no way to know when that image was 
captured.  I want to be able to ignore all buffers and return only the next 
triggered image.
-pat


>From: Dan Dennedy <dan@dennedy.org>
>To: pat leang <pkleang@hotmail.com>
>CC: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
>Subject: Re: critical trigger
>Date: Sat, 15 Nov 2003 16:49:08 -0500
>
>On Thu, 2003-11-13 at 13:18, pat leang wrote:
> > Say I'm using the trigger mode for a particular camera, and that I have 
>2
> > dma buffers set up.  1 buffer will be used internally for video1394 to 
>fill
> > up, and I guess the other will be the working buffer for me to use.  If 
>the
>
>correct
>
> > next set of triggers occur before the new image is able to be put into 
>the
> > working buffer, does the function call dc1394_dma_single_capture(..) 
>just
> > keep returning the same image in the working buffer or does it wait for 
>a
> > new image?  If it keeps returning the same image, is there a way to know
> > that the image has been returned and processed before?
>
>In general, dc1394_dma_single_capture() waits/blocks, and does not
>return an existing ready frame.
>
> > I want to set it up so that when I make the call
> > dc1394_dma_single_capture(..), I don't want it to return with what is
> > already in the working buffer at that time, but the contents of the 
>buffer
> > corresponding to the next trigger event that will occur.  This way, I 
>will
> > know that the image corresponds with the current trigger event, and not 
>from
> > a past event.  This is for real-time processing, and I want to be able 
>to
> > time-stamp each triggered image.
>
>I do not have any experience with trigger mode. It sounds like you want
>to call dc1394_dma_single_capture() before sending a trigger. Is that
>not possible now?
>
>
>

_________________________________________________________________
Great deals on high-speed Internet access as low as $26.95.  
https://broadband.msn.com (Prices may vary by service area.)




