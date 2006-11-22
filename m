Message-ID: <456426A0.30909@s5r6.in-berlin.de>
Date: Wed, 22 Nov 2006 11:29:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: multiple resets block video1394
References: <OF4A32864D.50AA9AC6-ONC1257226.0052BADC-C1257226.006471D7@sagem.com>
In-Reply-To: <OF4A32864D.50AA9AC6-ONC1257226.0052BADC-C1257226.006471D7@sagem.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eric Dujardin <eric.dujardin@sagem.com>
Cc: linux1394-devel@lists.sourceforge.net

Eric Dujardin wrote on 2006-11-14:
> We have custom connectors that tend to generate a lot of resets when
> connecting/disconnecting. While we are naturally working on improving
> the mechanical/electronics side, we need a quick fix on the software
> side.

As you can conclude from the response time to your inquiry, a _quick_
fix is alas something you have to come up with by yourself. That's
because 90% of the current IEEE 1394 kernel driver maintenance team (me)
knows sbp2 and the asynchronous parts of ieee1394, but not much about
the rest of the driver stack.

> The problem is, when more than, say, 100 resets occur, the application
> may remain blocked. We have especially checked that
> ioctl(VIDEO1394_IOC_TALK_WAIT_BUFFER) can be blocked. It seems that
> when resets occur, the driver runs out of buffers, and  the driver
> remains blocked in 
>          interruptible_sleep_on(&d->waitq);
> 
> at video1394.c:959 in 2.4.25, yes it's old but a similar problem occurs
> in 2.6 in
>           wait_event_interruptible(d->waitq,
>                        (d->buffer_status[v.buffer] == VIDEO1394_BUFFER_READY));
> 
> For now, we're trying to introduce a timeout by using a 
> wait_event_interruptible_timeout() instead.
> In this way, the call returns and we hope to recover without damage.

Any luck so far?

> I'm interested to get feedback about this issue and especially the fix. 
> I'm also curious to know if anybody came across this issue already.

If the reset bursts happen in very fast succession, another approach
could be:
 - Add a .host_reset handler to video1394_highlevel. This handler
   records the time of a reset, for the respective host.
 - Let video1394_ioctl sleep until after a certain period after the
   time of last reset. (During normal operation, the last reset is long
   ago, therefore it won't sleep.)
If you use only a single host locally or want to do it quick and dirty,
use one global variable for the time of last reset. Else, either create
a host info data structure like several of the other IEEE 1394
high-level drivers do (look at
http://lxr.free-electrons.com/ident?i=hpsb_create_hostinfo to get in
impression on how this works), or record the time in each context that
exists on the respective host.

Can anybody comment if this approach makes any sense? And if so, is this
something which should be added to mainline Linux? Or should a fix
rather address video1394's or actually ohci1394's management of iso DMA
contexts WRT bus reset events?
-- 
Stefan Richter
-=====-=-==- =-== =-==-
http://arcgraph.de/sr/



