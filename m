From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <403E89E9.7060801@key.net>
Subject: Re: Isochronous Questions
Message-ID: <30595.1077865559@www34.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 23:17:07 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

> We do some large chunk of byte data transfers with the isochronous bus.  
> We've been noticing that the node topology between send and receive  
> nodes can sometimes cause the receive node to not get all of the data.  
> My assumption at this point, is that we're getting what we deserve for  
> using the isoch xfer, namely it's gauranteed timing, but not gauranteed  
> delivery. I want to verify a couple of my assumptions about this though. 
>  
> 1) The droppedPackets argument in an iso receive callback DOES NOT  
> account for packets that the bus may have dropped, it only refers to  
> packets which were recieved and your application was too slow to respond  
> too. Is this correct? 
 
I'd say you can't rely on the dropped packets argument. I had a closer look
but 
I forgot the exact result. It isn't a 100% solution. 
 
> 2) If one has multiple nodes recieving the data, just because data  
> appears lost on one node, the other node may have received it all. We  
> note that our firewire bus analyzer will see all of the data, though our  
> Linux box (if its in the right topology) will not. That would explain  
> it. Is this a fair assumption? 
 
Yes. So the linux box doesn't get all the packets. 
  
> 3) If the sender is sending every cycle, one way to verify the data and  
> that packets were not dropped, is once it starts coming, to make sure  
> that the cycle counter does not skip. Is this correct? 
 
Are yu sure it transmits every single cycle ? There are several devices
which 
have gaps from time to time. 
 
Is the linux box a "normal" desktop box ? Which iso receive mode do you use
? 
DMA_FILL_BUFFER or DMA_PACKET_PER_BUFFER ? How many buffers ? 
What's the irq interval ? 
 
Usually the iso receiving works very reliable, except with some strange 
hardware like e.g. some notebooks. 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




