From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <1070553608.2637.139.camel@kino.dennedy.org>
Subject: Re: ISO rx modes patch breaks backwards compatibility
Message-ID: <25132.1070607566@www13.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  4 23:00:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

You wrote: 
... 
> this is the way dv1394 works as well. 
 
It's a custom camera. Maybe we'll release something next year :-) 
   
... 
> Man, I have not been keeping up with the new changes. I am pretty sure 
> the original rawiso implementation *only* offered this (packet per 
> buffer with adjustable irq interval). Then, IIRC, Dan Maas did some 
> changes for bufferfill and multiplexed channel reception. Then, 
> Alexander's patches. I plan to return to some work using the rawiso api 
> this weekend, and I hope to understand this issue better. 
 
It was the following way: if you gave 1 as irq_interval, then you got 
packet_per_buffer mode with irq_interval 1, otherwise you got bufferfill
mode 
with an unexpected irq_interval (I forgot how it was exactly, at least the 
calculation from the given irq_interval into the actual block interval
wasn't 
correct) 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





