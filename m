From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030115130936.A16790@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus> <1042652133.14324.555.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1042652133.14324.555.camel@stevek>; from kinnebergsteve@acmsystems.com on Wed, Jan 15, 2003 at 09:35:32AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 10:10:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Mathew Spencer <mxs@adv.sonybpe.com>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> 1.  Can multiple protocol level drivers receive data on the same channel
> or would I need intermediary code that multiplexes and demultiplexes the
> data between the various protocol drivers?  This is important for async
> streams when using the GASP format as GASP allows multiple protocols to
> share the same channel.

The raw ISO API is just a thin layer over the hardware, so it doesn't
do any multiplexing. You'd have to add whatever multiplexing is
necessary in an extra layer for GASP.

> 2.  The eth1394 driver will only need approximately 40 bytes for the ARP
> packet that gets sent via an async stream, so according to your
> statments I only need data buffer size to be 64.  However, it is
> possible for a larger async packet to be received on the async stream
> channel that is intended for a different protocol, but the eth1394
> driver doesn't know that until it parses the GASP header.  What would
> happen if a packet larger than 64 bytes were to be received in this
> case?  Should I instead allocate a buffer large enough to receive the
> largest possible size?  With 1394b cards coming out that support S800
> speeds, would I need a 16k buffer for 64 bytes of data?

I can't see any way around the buffer requirement - if there isn't
enough space in the buffer for a large incoming packet, the OHCI card
will drop the excess data and you won't be able to get it back later.

16K is a pretty small buffer even by ethernet standards - when I work
with video streams I routinely use multi-megabyte DMA buffers :)

The OHCI hardware has a limited ability to accept or reject packets
based on the 'tag' and 'sync' fields of the isochronous header... Does
GASP make any use of these fields?

Regards,
Dan



