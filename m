Subject: Re: MCAP and iso contexts
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <26591.1058346830@www68.gmx.net>
References: <20030716081638.25698.qmail@webmail10.rediffmail.com>
	 <26591.1058346830@www68.gmx.net>
Message-Id: <1058373093.9635.46.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 09:32:19 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, linux1394-devel@lists.sourceforge.net

On Wed, 2003-07-16 at 02:13, a.neundorf-work@gmx.net wrote:
> ... 
> > We tried the option of multi-channel receive mode, so that we  
> > allocate only one context and receive the traffic for the different
> channels on  
> > that context. Since the multi-channel rx mode requires that the DMA  
> > buffer operate in buffer-fill mode, the eth1394 driver was not receiving  
> > the pkts unless the buffer was getting full. 
> >  
> > So if you have mcast apps which exchange small pkts or if you have  
> > setup the default bc also to be received as part of the multi-channel  
> > context, then it becomes a problem. ARPs wont be received until the buffer
> fills  
> > up. 
> >  
> > 1) Is there anything that can be done by the eth1394 driver so  
> > that while using multi-channel receive mode, the driver can receive the
> pkt  
> > as soon as it arrives ? [even though it may not have filled the buffer] 
>  
> Which version of libraw1394 do you use ? Do you use the new raw iso
> interface ? 

eth1394 does use the raw iso interface, but since it is a kernel driver,
it does not use libraw1394, it uses the internal raw iso interface
instead.

> Dan is currently working on integrating a patch from me, which deals with
> exactly this kind of issues. 
> Then you should use bufferfill mode with irq_interval==1. It also adds a
> call raw1394_iso_recv_flush(), 

This may be a work around, but is less than ideal.  Unlike most
applications that would use raw1394_iso_recv_flush(), eth1394 does not
know in advance how many packets it should be getting.  It would have to
call that function on a periodic basis.

> which will flush everything received so far from the kernel into userspace.
> Would this help you ? 
>  
> packet_per_buffer mode would actually work better for you, but I don't know
> why bufferfill mode is required 
> for multichannel reception (probably the spec says so). 

Multi-channel reception a feature specific to OHCI.  OHCI allows a
single iso rx context to receive multiple iso channels.  Multi-channel
reception, however, can only be received in buffer-fill mode.  If you
think about, it makes sense for normal isochronous data. 
Packet-per-buffer mode would waste tons of memory in that 8000 buffers
per second per channel would be used up.  The eth1394 driver, however,
does not use normal isochronous data transfers.  Instead, it uses
asynchronous streams for broadcast and multicast packets.  Asynchronous
streams are essentially iso format packets sent asynchronously and are
subject to asynchronous arbitration.  With respect to OHCI chips, async
stream packets are sent via an async request context and are received by
an iso receive context.

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




