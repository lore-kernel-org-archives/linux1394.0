Subject: Re: critical trigger
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY8-F16gXdoLqixxvo00003d53@hotmail.com>
References: <BAY8-F16gXdoLqixxvo00003d53@hotmail.com>
Message-Id: <1068932948.32372.87.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 13:55:30 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: pat leang <pkleang@hotmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-11-13 at 13:18, pat leang wrote:
> Say I'm using the trigger mode for a particular camera, and that I have 2 
> dma buffers set up.  1 buffer will be used internally for video1394 to fill 
> up, and I guess the other will be the working buffer for me to use.  If the 

correct

> next set of triggers occur before the new image is able to be put into the 
> working buffer, does the function call dc1394_dma_single_capture(..) just 
> keep returning the same image in the working buffer or does it wait for a 
> new image?  If it keeps returning the same image, is there a way to know 
> that the image has been returned and processed before?

In general, dc1394_dma_single_capture() waits/blocks, and does not
return an existing ready frame.

> I want to set it up so that when I make the call 
> dc1394_dma_single_capture(..), I don't want it to return with what is 
> already in the working buffer at that time, but the contents of the buffer 
> corresponding to the next trigger event that will occur.  This way, I will 
> know that the image corresponds with the current trigger event, and not from 
> a past event.  This is for real-time processing, and I want to be able to 
> time-stamp each triggered image.

I do not have any experience with trigger mode. It sounds like you want
to call dc1394_dma_single_capture() before sending a trigger. Is that
not possible now?






