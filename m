From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <etmngvkjvj58dlvnnk1cd0f5870kesa8d0@4ax.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <7068.1057745026@www63.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 03:41:24 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Brunner <brn@iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

> On Mon, 7 Jul 2003 13:21:29 +0200 (MEST), you wrote: 
...  
> However it was not sufficient to change to SCHED_FIFO. You also have 
> to set thread priorities in the right way. I use two threads (one to 
> do the actual work and one to process the loop_iterate() calls) and it 
> only worked relyable after increasing the loop_iterate thread's 
> priority by one relative to the main thread. 
 
I have one thread which mainly select()s for the firewire-fd and then
handles 
the iterate_loop(), this one I set to SCHED_FIFO, my other threads are still

running with normal scheduling. 
 
... 
> >Here on a PIII/450 128 MB the cpu is more or less at 100 %.  
> >(xosview show approx. 20 % user, the rest sys)  
>  
> Even in buffer_fill mode? 
> I saw basically the same behaviour on my machine (P4/1.6G, 512 MB) 
> when I used packet_per_buffer mode but not with buffer_fill.  
>  
> Did you invoke nanosleep or anything alike within the thread that 
> calls loop_iterate? A call to sched_yield isn't sufficient and calling 
> loop_iterate in a tight loop didn't work for me. 
 
I call select(firewirefd,...) with a timeout of 0.01 s. 
 
Did you already try my patch from yesterday ? 
For me it brought a *huge* improvement. Try iso_recv_init() with 
RAW1394_DMA_PACKET_PER_BUFFER and irq_interval > 1, I use 10 here. 
 
Bye 
Alex 
  

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




