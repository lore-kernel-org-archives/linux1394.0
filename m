Subject: Re: Patch: single framebuffer in video1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OF834461A7.2D1BB6C4-ONC1256FA5.00278C7B-C1256FA5.0029500D@philips.com>
References: <OF834461A7.2D1BB6C4-ONC1256FA5.00278C7B-C1256FA5.0029500D@philips.com>
Message-Id: <1108126049.17962.8.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 11 04:55:46 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markus.tavenrath@philips.com
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-02-11 at 08:30 +0100, markus.tavenrath@philips.com wrote:

> Thank you. I do not think that video1394 is really a cludge (as long 
> as raw-iso is not able to provide memory-mapped dma transfer). DV

No, raw iso *does* provide memory-mapped DMA transfer, but it is still
not proven as effective for digital camera applications as video1394. I
only claim video1394 is a kludge when it comes to DV and MPEG2-TS
transmission. My point was centered around the value (lack thereof) of
video1394 for transmission.

> Do you think it's possible to integrate the patch in the CVS version
> if it's working 
> with transmission too?

I am willing to accept the patch with absolutely no regard to its
stability over video1394 transmission. The only application of video1394
that we continue to support is for digital camera reception.

> If not we should apply another patch I've made to improve 
> the stability of the module. There are some parts where parameter
> checking is not 
> fully corrent (or missing) mainly in video1394_ioctl. Using wrong
> parameters it is 
> possible to produce kernel-faults (and therefore kill the process).
> Unfortunately after 
> this crash it's not possible to free the dma-buffer without rebooting
> the system :-(. 
> So it's possible to eat up the whole kernel memory by producing
> several kernel-faults... 

Feel free to send it as well.





