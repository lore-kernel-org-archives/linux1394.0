Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <4692.1068638246@www8.gmx.net>
References: <4692.1068638246@www8.gmx.net>
Message-Id: <1068654805.10169.119.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 08:36:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Sorry for not looking at this sooner, but I have a couple comments.

1. eth1394 needs packet-per-buffer mode.

2. Is there a reason to prefix the enumerations with "RAW1394"
considering that this is not specific, nor limited to the raw1394
driver?

3. I would also suggest removing the "OHCI" part of the
"RAW1394_DMA_OHCI_BUFFERFILL" and "RAW1394_DMA_OHCI_PACKET_PER_BUFFER"
names.  I have a low level driver for TI's GP2Lynx link-layer chip that
implements both packet-per-buffer and buffer-fill modes even though that
chip is FIFO based rather than DMA based.  If someone adds rawiso
capability to PCILynx, I believe that they can simulate buffer-fill
capabilities in the driver for programs that prefer buffer-fill.  The
only thing that is truly OHCI specific is receiving multiple channels on
a single context.

Sorry if some of this sounds a little nit-picky, but I thought I sharer
them anyway.

On Wed, 2003-11-12 at 03:57, Alexander Neundorf wrote:
> > Hi Alex - The patch looks good. I'd say go ahead and apply it.  
> >   
> > Regards,  
> > Dan  
>   
> :-)  
>   
> Well, I have no svn access here, so somebody else has to do it for me.  
>   
> And I forgot a small change in eth1394.c to make it compile, patch attached.
>  
>   
> Bye  
> Alex  
>   
>   
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





