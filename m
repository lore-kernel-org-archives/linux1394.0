Message-ID: <441DD645.5040408@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel 2.6.12.4 CSR_BROADCAST_CHANNEL problem
References: <B24387D33D980A478A2BE113479D3D46C2CF40@SERVER-FILE-4> <4417098F.1050609@s5r6.in-berlin.de> <200603151309.56537.mhaenel@baumeroptronic.de>
In-Reply-To: <200603151309.56537.mhaenel@baumeroptronic.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 19 14:09:11 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Haenel <mhaenel@baumeroptronic.de>
Cc: linux1394-devel@lists.sourceforge.net

Matthias Haenel wrote on 2006-03-15:
> there is just the Linux PC that acts as IRM and it does not respond to 
> asynchronous requests anymore. The funny thing is that writerequests from the 
> PC are sent to the bus properly. 
...
> I think I'll need some more investigation and testing. If you have an idea
> please let me know.

One thing to do is of course to compile for verbose debug logging. You 
could also start just with debug messages from ohci1394's interrupt 
handler by replacing "DBGMSG(" by "PRINT(KERN_DEBUG, " in 
ohci_irq_handler. Furthermore, you could replace the reg_write(...) 
which enables selected interrupt events in ohci_initialize by 
reg_write(ohci, OHCI1394_IntMaskSet, 0xefff83ff); to catch every 
imaginable interrupt event. I am not sure though whether enabled but 
unhandled events could break some functionality.
-- 
Stefan Richter
-=====-=-==- --== =--==
http://arcgraph.de/sr/



