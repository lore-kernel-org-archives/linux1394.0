From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <3FE213FB.40906@key.net>
Subject: Re: how to receive a fixed amount of isochronous data?
Message-ID: <24652.1071816805@www62.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 18 22:54:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

> I think I've seen this discussed tangentially in the list... I want to  
> recieve a fixed number of data packets (isochronous). Turns out 2048 of  
> 'em, of size 2048. I've got the ring buffer set up at a 1000 and the  
> latency at 100. It seems to pick up a little data from the last fixed  
> chunk transmission, like it never got finished sucking that stuff off.  
> Should I be telling my hardware guys to put a sync bit on the first  
> packet? But then how do I make sure I drain it all the way? 
>  
> TIA 
 
Do you mean you don't receive all packets from the last 100 packets, due to 
the irq_interval ? 
In the current libraw1394 there is a call raw1394_iso_recv_flush() which
will 
flush all received packets out to userspace. If you know hoe much packets
you 
expect and that there are still some left, you can call this function. 
It works also with the 2.4 branch of the current drivers. 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





