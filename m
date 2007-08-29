Message-ID: <46D5E386.8030904@s5r6.in-berlin.de>
Date: Wed, 29 Aug 2007 23:22:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-ohci: failure paths in bus_reset_tasklet
References: <46C6F109.50501@s5r6.in-berlin.de>	<59ad55d30708290844x6b6e1c3ak43bdf0b22b9110c9@mail.gmail.com>	<46D5A0F0.6040902@s5r6.in-berlin.de>
	<59ad55d30708291047h54caa243o95e4981e8e6aa154@mail.gmail.com>
In-Reply-To: <59ad55d30708291047h54caa243o95e4981e8e6aa154@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> The way ohci->generation is updated is tightly integrated with the bus
> reset tasklet and the async queues.  The OHCI controller will prevent
> outgoing packets as long as the busReset interrupt bit is set, which
> happens at the start of a bus reset.  The bit can only be cleared once
> the bus reset sequence, including the self ID phase, is over.  Notice
> how the bit is only cleared once we've received a complete, error free
> list of self IDs.  At that time, under the ohci->lock spinlock, we
> update ohci->generation and reset the async transmit queues, flushing
> any stale packets that may have queued up.  So hardware and software
> works together to ensure the following invariant: either
> ohci->generation corresponds to the current bus generation *or*
> transmission will fail.

Aha, thanks.  I didn't realize the connection to IntEvent.busReset.
The /* FIXME: Document how the locking works. */ is about to be fixed
now.  :-)
-- 
Stefan Richter
-=====-=-=== =--- ===-=
http://arcgraph.de/sr/



