From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20031203180008.GA15070@indigita.com>
Subject: Re: ISO rx modes patch breaks backwards compatibility
Message-ID: <7000.1070521314@www64.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  3 23:03:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

> On Wed, Dec 03, 2003 at 08:14:00AM +0100, Alexander Neundorf wrote: 
... 
> In what way was it broken?  It worked for me and I am using it.  I 
> don't doubt you, I'm just curious. 
>  
> What does irq_interval!=1 && dma_mode==PACKET_PER_BUFFER_MODE mean? 
 
Well, receive in packet_per_buffer mode but don't create an irq for every
packet. That's what I am using 
here for receiving iso data from a camera, and for me it's the only way to
do it reliable. 
 
> Why not make the test be 
>    
>   if ((irq_interval==1 && iso->dma_mode == 0 /* backwards compat */ 
>        || iso->dma_mode == HPSB_ISO_DMA_PACKET_PER_BUFFER) 
>       && iso->channel != -1) { 
>     recv->dma_mode = PACKET_PER_BUFFER_MODE; 
>   } else { 
>     recv->dma_mode = BUFFER_FILL_MODE; 
>   } 
>  
> with 
>  
> enum raw1394_iso_dma_recv_mode { 
> 	HPSB_ISO_DMA_DEFAULT = -1, 
> 	HPSB_ISO_DMA_BUFFERFILL = 1, 
> 	HPSB_ISO_DMA_PACKET_PER_BUFFER = 2 
> }; 
>  
> as old callers will pass dma_mode == 0 and that will leave no room for 
> confusion.  I'd be happy to turn this into a patch if the idea is 
> acceptable. 
 
> I don't mind an ifdef; change the libraw1394 api all you want.  That 
> gets caught at compile time.  I mind that my binary that used to work, 
> now hangs now with no indication that the abi changed. 
>  
> If you had changed the size of struct raw1394_iso_status then at least 
> the ioctl would have changed numbers and I'd get an error.  I don't 
> think that's a good idea in this case however since most callers won't 
> notice the change unless they wanted packet per buffer which the above 
> should fix. 
 
I don't have any strong opinions on that, I only need to be able to chose
packet_per_buffer mode with 
irq_interval>1. This was not possible with the old api. Also the
irq-interval calculation for bufferfill mode 
didn't work as expected. 
 
I'd like to hear other opinions on this too. Dan ? Ben ? 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





