From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: A question for the rawiso and OHCI experts
Message-ID: <20030430184133.A4716@morpheus>
References: <1051740977.589.3352.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1051740977.589.3352.camel@stevek>; from kinnebergsteve@acmsystems.com on Wed, Apr 30, 2003 at 03:16:15PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 15:42:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> A responds to ARP request also via GASP format packet.  The problem is
> that Box B reports "ohci1394_0: IR DMA error - OHCI error code 0x10"
> repeated 7 times in a row.  When the iso data handler in eth1394 wakes
> up, hpsb_iso_n_ready() reports that 8 packets a ready to be read when in
> reality only, one packet was received.

Yes, that 0x10 error is puzzling. I admit that the error paths in
ohci_iso_recv_*_task() are not well-tested. In fact it looks like the
code will continue to parse the received packet even if the status is
not 0x11, which might explain the strange packet readiness and invalid
addresses you are seeing.

I am not sure what the best action to take would be after a DMA
error. However, it's almost certainly a bad idea to parse the packet
as if nothing is wrong... I would try changing the code so that it
stops parsing packets, and returns from the interrupt handler
immediately. The application should see the "overflow" flag, and use
that as a cue to stop and re-start the DMA context. (it may be a good
idea to add a separate "interrupt error" / "buffer completion error"
flag so that applications can distinguish between buffer overflows and
more serious errors).

As far as figuring out what 0x10 means, I have no idea. I'd try to
find and ask an OHCI guru. (in fact if you do find such a person, let
me know so I can ask them about IT contexts locking up under heavy
load :)

> Also, does anyone know what problems may be caused if a packet's data
> buffer crosses a page boundary when sending it via async transmit?

I don't know about the async code, but the rawiso transmit support in
ohci1394 currently does not allow a packet to cross a page
boundary. (if you try to queue a page-crossing packet, you'll get an
error). This limitation can be removed fairly easily though - you just
need to use two DMA descriptors, one for each piece of the packet that
lies on a separate page. dv1394 includes the code to do this; you can
look there for an example.

Regards,
Dan



