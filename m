From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20031116091426.B5746@morpheus>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <8841.1069069275@www66.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 17 03:43:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: kinnebergsteve@acmsystems.com, linux1394-devel@lists.sourceforge.net

> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote: 
> > Since you had to change eth1394, it's not specific to raw1394 anymore. 
> > How about "HPSB_ISO" for the prefix?  That would match the enumerations 
> > in iso.h that are before your addition. 
>  
> It probably should use HPSB_ISO on the kernel side, and RAW1394_ISO 
> for the raw1394 library API. 
>  
> > I would just remove the "OHCI" part.  With the suggestion from 2 they 
> > would become "HPSB_ISO_DMA_BUFFERFILL" and 
> > HPSB_ISO_DMA_PACKET_PER_BUFFER". 
>  
> Fine with me. The distinction is that BUFFER_FILL receives N *bytes* 
> of data at a time, whereas PACKET_PER_BUFFER receives N *packets* of 
> data at a time. BUFFER_FILL is better for high-bandwidth streaming 
> applications, and PACKET_PER_BUFFER is better for low-traffic, 
> non-streaming applications. 
>  
> OHCI has the minor caveat that only BUFFER_FILL mode is allowed for 
> multi-channel reception. If you are receiving multiple channels on one 
> DMA context, you can't use PACKET_PER_BUFFER. 
>  
> I'm not sure what PCILynx offers in this area, but I hope it can 
> support one if not both modes. 
>  
> Alex, I'm not sure whether your patch included this, but as long as we 
 
No, it doesn't. 
 
> are breaking the raw1394_iso_init() APIs, I would prefer if we also 
> changed the meaning of "irq_interval" so that in PACKET_PER_BUFFER 
> mode, it indicates the number of *packets* between interrupts, but in 
> BUFFER_FILL mode it indicates the number of *bytes* between 
> interrupts. (this may require some slight changes to the ohci1394.c 
> reception code, which I can help you with). 
 
Yes, this would be very nice :-), 
maybe even within this or the next week ? 
 
Bye 
Alex 
  

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




