From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <403EF301.5020209@key.net>
Subject: Re: Isochronous Questions
Message-ID: <21258.1077882195@www34.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 27 03:54:01 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

> Thank you Alex for the excellent responses. 
... 
> I'm slow and want to clarify what I think you're saying here... are you  
> saying the "dropped packets" argument is not reliable for anything? Or  
> just that it is only what I'm saying it is above, and thus can't be  
> relied on to tell you whether you got all packets. My assumption is that  
> dropped packets does not indicate packets that were dropped on the bus,  
> but does indicate packets that were recieved from the bus but that your  
> application was to slow to get too. 
 
Well, as I said, I don't remember exactly how it was, but it wasn't 100%
reliable. 
... 
> It is a "normal" box. We're using DMA_DEFAULT. We've played with a  
> variety of buffer/interval settings, seem to be fine with 1000/100. 
 
Do you know how many packets are lost ? Is it a continuous stream or a block

of data and the end is missing ? 
... 
> used concurrently at times. And we'll be getting up to 7 nodes with 6  
> channels flying all over the place. So I'm thinking this is a bit beyond  
> the normal configuration. :) 
 
Somewhere in the ieee1394 driver you can check the ohci status register, 
maybe you can find an error code there, like e.g. fifo overflow (0x05) 
 
Bye 
Alex 
 
 
That's a lot of traffic... 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




