From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <1068654805.10169.119.camel@stevek.sncorp.intranet.com>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <19666.1068706945@www59.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 23:03:14 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: dmaas@maasdigital.com, linux1394-devel@lists.sourceforge.net

> Sorry for not looking at this sooner, but I have a couple comments. 
>  
> 1. eth1394 needs packet-per-buffer mode. 
 
Oh, ok. 
  
> 2. Is there a reason to prefix the enumerations with "RAW1394" 
> considering that this is not specific, nor limited to the raw1394 
> driver? 
 
I considered it specific, if it isn't, ok. Your suggestion ? 
  
> 3. I would also suggest removing the "OHCI" part of the 
> "RAW1394_DMA_OHCI_BUFFERFILL" and "RAW1394_DMA_OHCI_PACKET_PER_BUFFER" 
> names.  I have a low level driver for TI's GP2Lynx link-layer chip that 
> implements both packet-per-buffer and buffer-fill modes even though that 
> chip is FIFO based rather than DMA based.  If someone adds rawiso 
> capability to PCILynx, I believe that they can simulate buffer-fill 
> capabilities in the driver for programs that prefer buffer-fill.  The 
> only thing that is truly OHCI specific is receiving multiple channels on 
> a single context. 
 
Well, I already sent similar patches to this list some time ago, and I
thought there was the conclusion that 
the lynx chip supports only one mode, that's why I explicitly included the
OHCI in the other two mode 
names. 
So, how should they be named ? 
 
Bye 
Alex 
 
  

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




