From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <4071DB62.6090406@key.net>
Subject: Re: Understanding reception latency
Message-ID: <31601.1081232441@www57.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 23:37:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net, dmaas@maasdigital.com

Hi Travis, 
 
> I'm trying to reduce the latency involved in receiving data with  
> multi-channel reads. As I understand it, one has to use DMA_BUFFERFILL.  
> I've actually just been specifying DEFAULT, which most go to BUFFERFILL,  
> cause it seems to work. 
 
Yes. 
  
> This mode, means what? That the DMA controller on the card won't  
> transfer data from the card back to me, until the BUFFER is full, right?  
 
No. It means that the incoming iso packets are placed directly one behind
the 
other in the allocated memory buffers. E.g. if the buffers are 4096 byte,
but the 
packets are only 3000 byte, on position 3001 there will be the first byte of
the 
second packet. This is opposed to the PACKET_PER_BUFFER mode, where 
each iso packet is put in its own buffer, also if it is smaller than the
buffer. 
 
> How does it interplay with the irq frequency setting?  
 
It is not yet implemented in the ideal way. If you use e.g. 2000 buffers of
4K 
size, and set irq frequency to 500, you will get an irq after every 500
filled 
buffers (not 500 packets). Due to delays it is possible that when you enter
the 
iso callback handler that there are more than these packets already there. 
 
> And how big is the  buffer? Is it just buffer_packet_size * bufferCount?  
 
Yes. 
 
> Also, I've noticed  
> that zero len packets don't make it to me? Is that because they don't  
> grow the buffer at all? Or are they being filtered out somewhere else? 
 
I don't know. 
 
Bye 
Alex 
>  

-- 
+++ NEU bei GMX und erstmalig in Deutschland: TÜV-geprüfter Virenschutz +++
100% Virenerkennung nach Wildlist. Infos: http://www.gmx.net/virenschutz




