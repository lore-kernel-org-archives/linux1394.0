From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <20030704190423.A3055@morpheus>
Subject: Re: new rawiso: I found my two missing iso packets...
Message-ID: <27161.1057393627@www62.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  5 01:28:21 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> * a.neundorf-work@gmx.net (a.neundorf-work@gmx.net) wrote: 
> > I'm working with a firewire camera, which doesn't transmit a continous 
> > stream,  
> > but a block (a photo) of data. Therefor I need to receive *all* iso 
> packets. 
>  
> Hi Alex - You *must* use packet-per-buffer mode (irq_interval=1), not 
> buffer-fill mode. buffer-fill mode will never guarantee that you 
> receive every last packet, because buffer-fill DMA commands are 
> triggered by "bytes received" rather than "packets received". In 
> buffer-fill mode, the OHCI card will not send an interrupt until one 
> "block" of bytes have been received - so you will tend to miss the 
> last packet in a transmission if it is too small to trigger the 
> interrupt.  
 
Yes, but this is not my problem, I have a "flush()" implemented here. 
 
> Packet-per-buffer mode automatically sends an interrupt for 
> every packet, no matter how small. That is what you want. 
 
I already tried it once, if I remember right there were a lot of lost 
packets :-/ 
  
> When I first added buffer-fill support, I tried to parse 
> partially-completed DMA buffers, but always got bad results. (the 
> meta-data such as packet size was not accurate). Hence the comments in 
> the following code: 
 
Do you still have some code from this time around ? 
I'd like to give it a try too. 
 
... 
> packet-per-buffer mode, but it restricts you to one interrupt per 
> packet. It would probably be better to separate the irq configuration 
> into a different API call, so that the user can explicitly choose a 
> DMA mode and irq batch size. 
 
Yes, either a separate call or n additionyl parameter to init(). 
Do we have to keep source compat. ? 
 
Bye 
Alex 
  

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




