Date: Sun, 28 Aug 2011 22:24:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Unstable connection using JMicron controller
Message-ID: <20110828222451.160bb504@stein>
In-Reply-To: <CAKjFQht24Ev1uA8E7gO7Fjps9vVRRrjVnFifxfrXyt7vCg5j9Q@mail.gmail.com>
References: <CAKjFQhuFpN4sjgce-ANtGtLO9MXANJE5w2J7tscJg0QSTodtcw@mail.gmail.com>
	<20110828111954.6661f012@stein>
	<CAKjFQht24Ev1uA8E7gO7Fjps9vVRRrjVnFifxfrXyt7vCg5j9Q@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chase Douglas <chasedouglas@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 28 Chase Douglas wrote:
> I tested out the old 1394 stack in the Maverick kernel (2.6.35 -stable
> series) and it emitted an error message to that effect. Something like
> "unrecoverable error". So this doesn't seem to be a new error, just an
> error that wasn't noticed in the new stack.

That JMB38x drop down dead at the next best occasion with firewire-ohci
and with ohci1394 and video1394 too has been known for about since when
these controllers appeared on the market.  There are actually various ways
in which it fails; and this one wasn't really investigated until now.

> The current code already detects the error event, but it has a TODO
> comment to actually do something useful with the information :). If
> it's easy to reset the state of the hardware, I'd be happy to try
> adding it to that path.
> 
> Now the somewhat good part: I noticed that test-mpeg2 from libiec61883
> always worked without any issues. Then I noticed that I was having
> issues if the MythTV firewire thread was held up due to some extra
> code I've been working on to generate MPEG2-TS PSI packets on the fly.
> I experimented by adding a one second delay in the recv loop in
> test-mpeg2 and the card hung immediately. I then bumped the default
> number of buffered packets so that there was enough to buffer more
> than one second of the stream and the card was fine. Finally, I hacked
> MythTV to use a larger buffer and now things are much more stable. I
> can now watch tv, and it hasn't died on me again in the past few
> hours.

In other words, JMB38x must never reach the end of the DMA program.

> Maybe somewhere we need to drain some packet buffer if it gets filled?

The kernel adds new buffers to the DMA program at the userspace client's
command.  It it doesn't add buffers timely enough and the OHCI reaches
the end of the buffer chain, the OHCI stops the DMA and drops incoming
packets.  As soon as another buffer is added again (by ohci_queue_iso)
and signaled to the OHCI (by ohci_flush_queue_iso), the OHCI is supposed
to restart the DMA.

I.e. getting to the end of the buffer while the incoming stream is still
running is per the spec a perfectly recoverable situation.  According to
your findings, it is not quite so for JMB38x.

So this is not about processing written buffers but about queuing new ones
in time.  Of course since those new ones are simply old processed ones,
one is connected to the other.

> I've tried to look through libraw1394 and the firewire stack in the
> kernel, but I haven't had enough time to figure it out yet. Any ideas?

Perhaps it is enough to stop and restart just the affected isochronous
reception DMA context.  (See ohci_stop_iso and ohci_start_iso, and section
3.1.1 in the OHCI spec.)  But in my observation of such controller hangs,
all of the DMA units used to go AWOL, for example also the self-ID
reception DMA which would normally handle bus resets, e.g. when devices
are plugged out or in.  (The "debug" parameter of the firewire-ohci module
can be set at runtime through /sys/module/firewire_ohci/parameters/debug
to switch logging of various controller activities on and off.)  If not
just the reported-dead IR DMA is dead but all DMAs are, then at least a
software reset is going to be necessary (see the software_reset function),
if not even a hardware reset.

handle_dead_contexts could be moved into a tasklet or into a workqueue job
and context stop/restart or soft reset be added.  But what do we do about
concurrency between this handler and other calls into the driver?
-- 
Stefan Richter
-=====-==-== =--- ===--
http://arcgraph.de/sr/



