Message-ID: <3E54387D.1050502@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: DMA question
References: <3E52EC63.6020101@cs.unc.edu> <20030218225408.A1121@morpheus>
In-Reply-To: <20030218225408.A1121@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 18:08:06 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

We're doing some research on using graphics hardware to perform image 
processing.   We'll have several (at least 2) PointGrey 1394 cameras 
attached to a single machine, and we'll want to get video from the 
cameras to the video card with as little overhead as possible.

Basically, we have some algorithms that are able to perform stereo 
reconstruction on graphics hardware.  We are putting together a demo for 
CVPR, and we'd like to keep the processor as idle as possible, while 
doing stereo reconstruction in real-time.  So, the ideal solution would 
be a DMA from the 1394 interface straight to the texture memory on the 
video card.

-j

Dan Maas wrote:

>* Justin Hensley (hensley@cs.unc.edu) wrote:
>  
>
>>Is it possible to supply video1394 with the location of it's memory 
>>buffer?  Basically, I'd like to DMA straight from 1394 into a buffer 
>>allocated with glXAllocMemoryNV() for use with NVIDIA's 
>>NV_pixel_data_range extension.  I'm doing some work using the video card 
>>to perform processing, and don't want the processor to waste time 
>>copying buffers.
>>    
>>
>
>This is theoretically possible but not currently implemented. I have
>been thinking about zero-copy DMA for rawiso (our new generic
>isochronous API). It may be a while before I have time to work on it
>again though...
>
>Just curious, are you using video1394 to transmit DV, or something
>else?
>
>Regards,
>Dan
>
>
>-------------------------------------------------------
>This SF.net email is sponsored by: SlickEdit Inc. Develop an edge.
>The most comprehensive and flexible code editor you can use.
>Code faster. C/C++, C#, Java, HTML, XML, many more. FREE 30-Day Trial.
>www.slickedit.com/sourceforge
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>  
>




