From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: how to "flush" received iso buffers
Message-ID: <12506.1056638313@www60.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 07:39:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
I'm experiencing the following problem using the new rawiso api: my sender 
doesn't send an unlimited number of iso packets, but only a fixed number. I 
know how much packets exactly I have to receive.  
So far everything is working.  
The problem is, that if I use irq_interval=100 (i.e. anything significantly
bigger 
than 1) I don't receive the last packets. I think they are already received,
but 
since they don't pass the irq_interval, no interrupt is generated so that 
libraw1394 can't notify my application. 
I would need a function which would force the kernel to "flush" all already 
received iso packets out to userspace, independent from the specified 
irq_interval. I guess I have to add an ioctl() ? 
I had a look at ieee1394/ohci1394.c. Would it be enough to call 
ohci_iso_recv_bufefrfill_parse() for this purpose ? 
What else do I have to take core for ? 
 
I'm still new to kernel programming, so any help is appreciated. 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




