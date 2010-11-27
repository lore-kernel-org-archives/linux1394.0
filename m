Date: Sat, 27 Nov 2010 21:40:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: DMA restart after PM suspend/resume (was Re: [Q] How to invalidate
	ARP cache for a network device from within kernel)
Message-ID: <20101127214000.0990f6da@stein>
In-Reply-To: <1290872644.15076.1.camel@maxim-laptop>
References: <1290793099.3716.21.camel@maxim-laptop>
	<20101127021833.328e8942@stein>
	<1290821143.4145.3.camel@maxim-laptop>
	<20101127093342.3f1d01ce@stein> <20101127161907.791a3b7c@stein>
	<1290872644.15076.1.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

(removed netdev from the Cc list)

On Nov 27 Maxim Levitsky wrote:
> On Sat, 2010-11-27 at 16:19 +0100, Stefan Richter wrote:
> > Actually, shouldn't context restart at resume happen in firewire-ohci
> > rather?  Any other protocol driver which uses isochronous I/O (be it a
> > kernel driver or userspace driver) would have the same issue, I guess.
> Well, the spec says that upon bus reset ISO channels must be allocated
> again.
> This somewhat mimics that, although it can be done better.
> 
> Of course the same true after suspend/resume.

(cut'n'paste from irc):

Isochronous channel usage is optimistic in the case of isochronous
streams:  The talker immediately continues to stream after the first
cycle start after self ID complete.  Whichever node is responsible for
channel reallocation is performing this independently of the
transmitter. In the unlikely case that reallocation fails, the unlucky
reallocator stops the talker after the fact.

The reallocator in case of the Broadcast Channel is the IRM itself.
Hence reallocation should always succeed if the IRM implementation is
half decent. :-)  Therefore and because the Broadcast Channel number is
fixed, it is my opinion that the talkers to the Broadcast Channel can
operate optimistically too.

Anyhow, the problem here is about the listeners, not talkers.  Because
the Broadcast Channel number is fixed, the listeners can (and to work
optimally, should) resume listening on the channel immediately after
bus reset.

Which they actually do, in fact.  Only PM suspend/resume breaks that,
because firewire-ohci's PM suspend stops all reception and transmission
DMAs.

firewire-ohci's PM resume restarts the AR DMAs (and self ID reception
and physical response unit), but not AT DMAs, IT DMAs, IR DMAs.  This
should not be a problem with AT DMA, as all prior transmissions are now
invalid due to generation change and since any new enqueued requests
or responses will restart DMA.

But it is a problem with IT DMA:  A transmitter might have queued up a
bunch of packets and might wait for all of them to complete before it
queues new ones which would restart DMA.

Even more so, it is a problem with IR DMA:  A listener would only queue
new reception buffers when some have been filled and processed.  So,
there is nobody who gets IR DMA going again.

At the moment I think firewire-ohci should restart all iso DMAs which it
stopped by PM suspend.  Because (a) it affects all protocol drivers the
same way, and because firewire-ohci is at the moment the only point
that receives PM resume events.  It is definitely not workable to pass
such events up to userspace.  An it makes not a lot of sense to pass
them up to kernelspace protocol drivers.  Either we pass them up to
firewire-core and handle them there, or we do it in firewire-ohci
directly.  And I don't see at the moment why firewire-core should get
involved.

There are of course some difficulties to overcome:

  - firewire-ohci needs to look at all iso contexts during PM suspend
    and make note of all which are running at that time.

  - This bookkeeping in PM suspend and the restarting in PM resume need
    to be serialized with some of the context control operations that
    might come in from upper layers.

Regarding the latter, are all processes stopped when the PCI driver
suspend/ resume methods are executed?  Well, even if they are, there
may still be tasklets or other soft IRQs that could call the iso
context operations during PM suspend.

Or am I getting this wrong?
-- 
Stefan Richter
-=====-==-=- =-== ==-==
http://arcgraph.de/sr/



