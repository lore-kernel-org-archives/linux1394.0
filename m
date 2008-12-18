Message-ID: <494AE2E3.6030602@s5r6.in-berlin.de>
Date: Fri, 19 Dec 2008 00:55:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Two applications steal their isoc packets from each other
References: <494A5F34.7090300@mpifr-bonn.mpg.de>
In-Reply-To: <494A5F34.7090300@mpifr-bonn.mpg.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: en <en@mpifr-bonn.mpg.de>
Cc: linux1394-devel@lists.sourceforge.net

en wrote:
> Hello
> 
> Recently, I detected an unattractive behavior when
> receiving data from an isochronous channel. I'm
> using Debian (Etch and Lenny), OHCI 1.1, and I
> guess it's the old stack.

Etch has the old stack (distrowatch tells me it's on kernel 2.6.18).
AFAIU Lenny had the new stack for a while but is now back at the old
one.  "ls /sys/bus/{firewire,ieee1394}/devices/" shows you which one is
active.

> One member on the bus broadcasts data using
> isochronous transmission. My application receives
> this data using libraw1394. So far so good. However,
> if I start another instance of my application on the
> same computer, the two steal their isoc packets from
> each other; that is, an isoc packet goes either to
> the first or to the second application, but not to
> both.
> 
> This is the case when I use raw1394_iso_recv_init()
> and raw1394_iso_recv_start() to initiate isochronous
> reception.

>>>From OHCI 1.1 clause 10.4.3:  "If more than one IR DMA context specifies
receives for packets from the same isochronous channel, the context
destination for that channel's packets is undefined."

The library and drivers let you create multiple iso receive contexts for
the same channel, but then these contexts will behave randomly as the
OHCI spec says.

Applications can avoid this issue by allocating a channel on the IRM
before creating an IR context (and create only one context per channel
and only if they got it allocated on the IRM).

> Things are fine when I use the deprecated methods
> raw1394_set_iso_handler() and raw1394_start_iso_rcv().
> All isoc packets are broadcast to both applications
> when I use these deprecated functions.

That's either pure luck, or these old functions multiplex from a single
context to several clients.  However, these functions are not
implemented in newer kernels anymore, nor in latest libraw1394.

> My questions now:
> Is this behavior known and tolerated? Will the new
> stack handle this better so that there can be multiple
> applications on the same machine reading from the same
> isochronous channel at the same time?

At the moment, the new firewire drivers behave just like rawiso, i.e.
raw1394_iso_recv_init and friends:  There can be several contexts for
the same channel, but they will behave in random ways.

We will most certainly not implement something to duplicate packets from
one channel to multiple clients --- at least not in the new firewire
drivers because that would clash with the current zero-copy isochronous ABI.
-- 
Stefan Richter
-=====-==--- ==-- =--==
http://arcgraph.de/sr/



