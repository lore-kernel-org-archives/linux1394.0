From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: legacy ISO reception API removed / multi-channel enabled
Message-ID: <20030105192804.A13140@morpheus>
References: <20030105162810.A12603@morpheus> <3E18B818.3050300@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E18B818.3050300@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Sun, Jan 05, 2003 at 11:56:24PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 16:29:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

* Manfred Weihs (weihs@ict.tuwien.ac.at) wrote:
> Since I run some applications, that use the iso reception API, I would 
> really appreciate to have it working (on both card types).

OK, fair enough... As an interim solution I can support the old API in
ohci1394 with more emulation code... It will be a little ugly but it
will keep the old API working on both cards until we get rawiso on
pcilynx...

The issue is that OHCI only provides one multi-channel context. The
old API monopolizes this context, so there is no way to receive
multiple channels with the new API. (applications designed for the old
API can easily be updated to the new API, but the reverse is not
true).

I am currently working with developers who need both multi-channel and
the new features that are not available in the old API... The only way
to do this is to remove the old API from ohci1394.

> So, Dan, you could send me some documentation/specification or some
> guidline, how to implement it, which functions to add etc.

Take a look at the ohci_iso_* implementation in the middle of
ohci1394.c. I plan to simplify this a little bit in the future - there
is some code in ohci1394.c that is generic to any isochronous
implementation, and so it should be moved into iso.c.

Basically, you must implement the following functions:

- allocate a reception context (may be single-channel or multi-channel)
- listen/unlisten to a channel (multi-channel only)
- start reception DMA (given a starting cycle number or sync tag)
- queue a memory buffer for reception
- inform the subsystem when packets are received
  (must report cycle, channel, sy, and tag for each packet)
- stop reception DMA
- free a reception context

- allocate a transmission context
- start transmission DMA (given a starting cycle number)
- queue a packet for transmission
- inform the subsystem when packets have been transmitted
  (must record the cycle at which each packet was transmitted)
- stop transmission DMA
- free a transmission context

This is quite similar to the old API - the differences are in context
management (there can be more than one active context per card),
memory management (the rawiso subsystem takes care of that in a much
more flexible way than before), and in the cycle accounting
(start-on-cycle and cycle tracking).

If you are really planning to do the implementation, I can write a
more detailed summary of what is needed.

Regards,
Dan



