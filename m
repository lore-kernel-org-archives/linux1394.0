From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <3679.1057576889@www2.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 04:22:12 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Brunner <brn@iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi all, 
 
> Hi Dan,  
> On Thu, 3 Jul 2003 23:44:31 -0400, you wrote: 
> 
> >I think I know what might be happening... Originally, the rawiso 
> >reception code checked the timestamps of successive packets to detect 
> >overflows. But I removed this check because some users don't expect to 
> >receive a packet on every cycle, and were seeing spurious overflow 
> >flags. 
 
Yes, I think this is right. At least e.g. here the device doesn't transmit
every 
cycle, from time to time it leaves one cycle free. 
 
> Ok, but from the source code I expected the overflow count to 
> increment when the DMA buffer gets full. This obviously doesn't 
 
I see the same here. Which value for the parameter irq_interval do you use ?

If you are using 1, you are in packet_per_buffer mode. In this mode I also
don't 
receive all packets but the dropped counter doesn't increase 
In the bufferfill mode the dropped counter seems to work much better. Also
note 
that the dropped counter doesn't accumulate, see libraw1394/iso.c 
_raw1394_iso_dropped(); 
Now I mlock()ed my user buffers and set the thread which handles the
firewire 
events to realtime scheduling (SCHED_FIFO), this helps quite good. 
OTOH in bufferfill mode I received all packets without mlock()ing and 
SCHED_FIFO, except the last two packets under certain circumstances. 
 
IOW, the missing packets in bufferfill mode were exactly reproducable, in 
packet_per_buffer mode I can't predict whether or how much packets will be 
lost/missed/dropped. 
 
... 
> >> increase the number of buffers, I observe a significant increase in 
> >> system load, that is apparently caused by the 1394 drivers.  On a 
> >> 1.6 GHz machine that's about 20% CPU load for 1000 buffers, but 
> >> nearly 70% for 8000 buffers. This can't be normal or is it? 
> > 
> >I would not expect this behavior. With irq_interval=1, you are getting 
> >an interrupt for each packet. The size of the buffer should not 
> >matter... 
> > 
> >A very large buffer might reduce the amount of free RAM to the point 
> >where your program goes into swap - do you know if this is happening? 
> No, there's definitely no swapping involved. 
 
Here on a PIII/450 128 MB the cpu is more or less at 100 %. 
(xosview show approx. 20 % user, the rest sys) 
 
Bye 
Alex 
  

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




