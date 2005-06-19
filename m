Subject: Re: Asynchronous Streaming Packets
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <42B60CE2.4010209@linuxden.com>
References: <42B60CE2.4010209@linuxden.com>
Message-Id: <1119237672.6767.57.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 19 20:21:48 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Scott Davis <rsdavis@linuxden.com>
Cc: Linux 1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2005-06-19 at 20:25 -0400, Scott Davis wrote:
> I am trying to implement Asynchronous Streaming Packet transmissions 
> with the libraw1394.  I need to send and receive with this type of 
> transmission.  I believe the start_async_stream will transmit but I am 
> not sure if this is just an iso packet which requires and IRM.  I am 
> trying to implement a SAE Vehicle Systems protocol on linux with the 
> ieee1394 drivers and libraw if possible.  Ben Collins believes I would 
> need GASP like communication.  Basically the SAE VS protocol is based on 
> a central computer which transmits a Start of Frame every 12.5 ms.  All 
> remote nodes on the 1394 bus are programmed to TX and RX at offsets from 
> the Start of Frame.  This type of transmission does not and should not 
> use an IRM or Bus Cycle Manager.  The only transmissions allowed are 
> Asynchronous Streaming Packets.  Can you steer me in the write direction.
> Scott

Scott,
I'm cc'ing the Linux 1394 devel list as some of the information below
may be of interest to others.

I've been out of the loop on Linux 1394 development for a little while
now so some of my knowledge may be out of date or rusty.  I added
asynchronous stream support to the lower layer drivers to support RFC
2734 (IPv4 over 1394) as it uses asynchronous streams and the GASP
format for ARP packets.

Basically asynchronous streams are packets that use the isochronous
packet format but are sent when the sender gets a chance like normal
asynchronous transactions.  However, because they use the isochronous
format, they also require an isochronous channel.  The 1394 spec
reserves channel 32 as the broadcast channel for use by asynchronous
streams.  A protocol may allocate a different channel for asynchronous
streams if the protocol spec defines that functionality (it'll need to
allocate that channel from the IRM and a mechanism for informing other
devices of the channel number to use).

Normally, isochronous channels are used for only one protocol or data
packet format.  Since channel can be used by different protocols with
different data formats in a given packet, the GASP (Global Asynchronous
Stream Packet) was created to address this issue.  Basically GASP adds a
few more header fields to allow for a 1394 software stack to route the
data to the correct protocol handler or discard it if there is no data
handler.

The 2 most significant GASP fields that I recall are for an OUI
(Organizationally Unique Identifier as assigned by IEEE) and a Version
field.  If the SAE VS spec does use the broadcast channel or otherwise
requires the use of GASP format packets, then SAE presumably has an OUI
and its VS spec should indicate what to put in the version field.

There are some caveats with using channel 32 with Linux if you also use
the eth1394 driver.  At the time I was working on this, the the eth1394
driver was the only piece of Linux code that cared about GASP and
asynchronous streams.  Therefore, code to generically handle GASP
packets was never created (it is on a TODO list somewhere).  In other
words code to demultiplex packets from the broadcast channel according
to the GASP header fields does not exist.  The eth1394 driver, when
loaded, registers with the Linux 1394 core code that it gets all data
from channel 32 using the internal rawiso API.  This prevents any other
driver (including raw1394) from getting data on the broadcast channel.

If you do not need eth1394 then receiving from the broadcast channel is
no problem.  From userspace via libraw1394, you just need to setup your
code to receive from ISO channel 32 as though you were receiving
isochronous data in packet-per-buffer mode.  From a software perspective
(and hardware perspective too I suspect) there is absolutely no
difference in the reception of an asynchronous stream or isochronous
stream packet aside from asynchronous streams requiring
packet-per-buffer mode.  (Actually buffer-fill mode will work as well,
but you won't see the data until the receive buffer gets filled, which
generally requires several packets.)

As for transmitting asynchronous stream packets from userspace, I cannot
answer as I've never attempted to do such a thing.  For software,
sending asynchronous stream packets requires a different data path than
sending isochronous stream packets despite the fact that the header
format is identical.  This is because the asynchronous stream packets
need to go to the asynchronous transmitter logic on the Link Layer chip
and the isochronous stream packet needs to go to the isochronous
transmit logic.  The Link layer chip is ultimately responsible for
sending the data at the correct time.

As to the issue of using an IRM, bus master and cycle master, with Linux
you get the IRM and cycle master for free.  Also, because you will be
using asynchronous streams, you will require and IRM.  All the IRM does
is provide a central place for all nodes to allocate bandwidth (which is
ignored for asynchronous streams) and channel allocation (required for
all stream types).  The IRM actually does a little more, but that's not
relevant to this discussion.  Linux 1394 does not (yet to my knowledge)
implement a bus master capability.  A bus master can optimize and smooth
things out but is not necessary.  A cycle master node is really only
required for isochronous streams.  It keeps the bus clock on the local
Link Layer chip in sync with the rest of the bus so that it knows when
to send isochronous packets.  Clever programming can also make use of
the cycle time to keep the local system clock in sync with other
devices.


HTH
-- 
Steve Kinneberg





