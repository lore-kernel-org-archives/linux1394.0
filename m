From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <438CB8E8.7080105@s5r6.in-berlin.de>
Subject: Re: Fwd: Dropped ISO Packets
Message-ID: <25120.1133338271@www93.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 00:12:03 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, hogue@cs.yorku.ca

> Von: Stefan Richter <stefanr@s5r6.in-berlin.de> 
... 
> > Any ideas as to how to change this?  I've tried using noapic as a   
> > kernel option, but this breaks other things. 
>  
> I don't know how to do that, but you could 
>   - ask at another list (Where is PCI discussed? linux-kernel?) 
>   - check the IO subsystem, DMA should be enabled 
>   - don't load the USB driver, or hack it so that it is not bound to 
>     the controller which shares the interrupt (don't ask me how) 
>   - set the machine up to run without frame buffer, i.e. only with text 
>     console or perhaps even headless 
>   - try to lower the latency of the system (enable kernel preemption, 
>     try deadline IO scheduler and other IO schedulers) 
>   - Are there still low-latency patches around? 
>  
> But it seems you have hard realtime requirements. Consider to switch to  
> an OS with hard realtime capability. 
 
We are also using iso transfers, and usually it works 100 % reliable. Of 
course actually it is not guaranteed that it is this way, but in reality 
it an be considered to work reliable. 
 
We had also the experience that there can be hardware, like some single 
board computers, where iso receiving doesn't work reliable. 
Among others this depended on the iso packet size. Small packets are 
better than big packets. In our case packets < 2 KB where reliable 
received, the bigger they became the more were lost. 
The receive fifo in the firewire chip is often 2 KB. If it is not able to 
transfer the fifo contents via PCI to the main memory, packets are lost 
due to fifo overflow. This is logged somewhere, I think it was something 
like error code 5. 
 
Bye 
Alex 
 

-- 
Lust, ein paar Euro nebenbei zu verdienen? Ohne Kosten, ohne Risiko!
Satte Provisionen für GMX Partner: http://www.gmx.net/de/go/partner



