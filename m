From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <20030716081638.25698.qmail@webmail10.rediffmail.com>
Subject: Re: MCAP and iso contexts
Message-ID: <26591.1058346830@www68.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 02:14:36 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan  Ramakrishnan <asm2raja@rediffmail.com>
Cc: linux1394-devel@lists.sourceforge.net

... 
> We tried the option of multi-channel receive mode, so that we  
> allocate only one context and receive the traffic for the different
channels on  
> that context. Since the multi-channel rx mode requires that the DMA  
> buffer operate in buffer-fill mode, the eth1394 driver was not receiving  
> the pkts unless the buffer was getting full. 
>  
> So if you have mcast apps which exchange small pkts or if you have  
> setup the default bc also to be received as part of the multi-channel  
> context, then it becomes a problem. ARPs wont be received until the buffer
fills  
> up. 
>  
> 1) Is there anything that can be done by the eth1394 driver so  
> that while using multi-channel receive mode, the driver can receive the
pkt  
> as soon as it arrives ? [even though it may not have filled the buffer] 
 
Which version of libraw1394 do you use ? Do you use the new raw iso
interface ? 
Dan is currently working on integrating a patch from me, which deals with
exactly this kind of issues. 
Then you should use bufferfill mode with irq_interval==1. It also adds a
call raw1394_iso_recv_flush(), 
which will flush everything received so far from the kernel into userspace.
Would this help you ? 
 
packet_per_buffer mode would actually work better for you, but I don't know
why bufferfill mode is required 
for multichannel reception (probably the spec says so). 
 
Bye 
Alex 
 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




