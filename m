Subject: Re: Cycle master patch
References: <LCEIIHMNDMMNBIKJGOEKIEDODEAA.mattp@lsil.com>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKIEDODEAA.mattp@lsil.com>
Message-ID: <m3wuo28z50.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 05:37:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

"Matt Pujol" <mattp@lsil.com> writes:

> Well....you can make a basic packet snooper with PCILynx.  But, because of
> the PCI bus in there, you always run into latency issues and missed events
> (like multiple bus resets, FireSnooper doesn't miss these).

That's true, however, the pcilynx has a local bus connected to 64kb
memory.  You can set up the DMA to transfer to this local memory where
you dont have the PCI latency, but as it's only 64kb there are limits
to what you can do there.

> The nifty architecture is to be able to tell what state the PHY is
> at every step of the way.  I know that the Data I/O can do that
> (they utilize test modes in the IBM PHY to do it), but you'll never
> get that from PCILynx.

IBM makes PHYs?  I didn't know that...

> Another issue with using PCILynx is CRCs.  You can never send a packet that
> has a CRC error.  The Link won't do it.

I think you can - the pcilynx has a raw transmit mode, in which the
packets is just put on the bus verbatim.  You can use this to send phy
packets, of course, but the specification also mentions that you can
use it for sending any kind of packet.  So you could just build an
regular link packet with bogus CRCs in it and send it out using raw
transmit.  You could probably send fake self IDs if you wanted to
(though, probably not during the bus reset phase...).

> The absolute trick analyzer will be the one that doesn't actually have a
> PHY, just the ability to tap the signals on TPA/TPB without participating in
> 1394 transactions.  This would require a custom PHY analog block that
> nobody's really willing to build.  The FireSnooper and Data I/Os are the
> closest to getting to that architecture.

Yeah, I agree, it shouldn't even appear in the bus topology, it would
just measure the signals on the wires.  However, I think you can make
a pretty decent sniffer using pcilynx.  If you're debugging your
custom link ASIC, you'll probably need something more
powerful/lowlevel, but for software purposes, I think a pcilynx
sniffer will go a long way.

Thanks for your comments,
Kristian




