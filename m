From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <1540.1068565069@www59.gmx.net>
Subject: Re: dma/iso problems, was: iso problems with Transmeta Crusoe/Longrun
Message-ID: <32116.1068712147@www59.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 13 00:30:03 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> > Hi,   
> >    
> > with a 800 MHz Transmeta Crusoe with Longrun chipset I experience heavy 

> > problems when receiving iso   
>   
> Ok, more information:  
> when loosing the packets, the ohci_iso_recv_packetperbuf_task() reports 
> "IR DMA error - OHCI error code 5", i.e. receive fifo overflow while iso
reception.  
> So the firewire card was not able to transfer the iso data fast enough via

> DMA to the system memory.  
> The mainboard has a Lynx3DM graphic chip on board, using 16 MB of the 
> system RAM as graphic memory  (I guess).  
>   
> Any ideas what I can do to improve the situation ?  
> Using an external PCI graphic card ? Is it possible to increase the dma 
> priority or something like this ?  
> Other things ?  
>   
> It seems this also happens on some (very new, i.e. fast) notebooks.  
 
Ok, I tried with a PCI graphic card, the situation didn't change, I still
get the "fifo overflow" errors. 
How can I find out which DMA channel is used by the ohci board ? 
Would it help if I could force it to use channel 0 ? (i.e. the one with the
highest priority) 
How can I do this ? I didn't find anything about specifiyng dma channels in
the ohci spec. 
I inspected my received iso packets. I receive *all* packets, but not all of
the packets contain valid data, 
the invalid packets only contains 0's in the last 884 bytes (yes, always
this number). 
 
Any hints are very appreciated. 
 
Bye 
Alex 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++




