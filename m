Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <19666.1068706945@www59.gmx.net>
References: <1068654805.10169.119.camel@stevek.sncorp.intranet.com>
	 <19666.1068706945@www59.gmx.net>
Message-Id: <1068740134.10169.160.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 13 08:16:26 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-11-12 at 23:02, Alexander Neundorf wrote:
> > Sorry for not looking at this sooner, but I have a couple comments. 
> >  
> > 1. eth1394 needs packet-per-buffer mode. 
>  
> Oh, ok. 
>   
> > 2. Is there a reason to prefix the enumerations with "RAW1394" 
> > considering that this is not specific, nor limited to the raw1394 
> > driver? 
>  
> I considered it specific, if it isn't, ok. Your suggestion ? 

Since you had to change eth1394, it's not specific to raw1394 anymore.
How about "HPSB_ISO" for the prefix?  That would match the enumerations
in iso.h that are before your addition.

>   
> > 3. I would also suggest removing the "OHCI" part of the 
> > "RAW1394_DMA_OHCI_BUFFERFILL" and "RAW1394_DMA_OHCI_PACKET_PER_BUFFER" 
> > names.  I have a low level driver for TI's GP2Lynx link-layer chip that 
> > implements both packet-per-buffer and buffer-fill modes even though that 
> > chip is FIFO based rather than DMA based.  If someone adds rawiso 
> > capability to PCILynx, I believe that they can simulate buffer-fill 
> > capabilities in the driver for programs that prefer buffer-fill.  The 
> > only thing that is truly OHCI specific is receiving multiple channels on 
> > a single context. 
>  
> Well, I already sent similar patches to this list some time ago, and I
> thought there was the conclusion that 
> the lynx chip supports only one mode, that's why I explicitly included the
> OHCI in the other two mode 
> names. 

Sorry I didn't pay attention sooner.  Changes to eth1394 catch my eye
better than changes to rawiso.

> So, how should they be named ? 

I would just remove the "OHCI" part.  With the suggestion from 2 they
would become "HPSB_ISO_DMA_BUFFERFILL" and
HPSB_ISO_DMA_PACKET_PER_BUFFER".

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





