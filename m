Subject: GASP-666 results (Re: PATCH: gasp-666)
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <1037324300.2506.3470.camel@stevek>
References: <1037324300.2506.3470.camel@stevek>
Message-Id: <1037363299.1347.7.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 04:29:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi Steve,

I have just played a bit with your latest GASP patch. When I use two
Linux machines with eth1394 there are no problems at all. IP traffic is
happily sent between them. When I boot one machine into XP this message
sometimes appears:

Nov 15 13:20:02 paragon /etc/hotplug/net.agent: invoke ifup eth1
Nov 15 13:20:02 paragon kernel: ether1394: eth1: Error BROADCAST_CHANNEL
register valid bit not set, can't send IP traffic
Nov 15 13:20:02 paragon kernel: ohci1394_0: Freeing dma_rcv_ctx 1
Nov 15 13:20:02 paragon kernel: Attempt to kill tasklet from interrupt
Nov 15 13:20:02 paragon kernel: ohci1394_0: Listening disabled on
channel 31
Nov 15 13:20:02 paragon kernel: Failed in ether1394_tx
Nov 15 13:20:03 paragon kernel: ether1394: eth1: Cannot send packet, no
broadcast channel available.<7>ieee1394: Send GASP: channel =
31, length = 36
Nov 15 13:20:03 paragon kernel: ohci1394_0: Inserting packet for node 0,
tlabel=0, tcode=0xa, speed=0
Nov 15 13:20:03 paragon kernel: ohci1394_0: cycleTimer: 0101218e
timeStamp: 00003012
Nov 15 13:20:03 paragon kernel: ohci1394_0: Starting transmit DMA ctx=1
Nov 15 13:20:03 paragon kernel: ohci1394_0: IntEvent: 00000002
Nov 15 13:20:03 paragon kernel: ohci1394_0: Got respTxComplete interrupt
status=0x00008011
Nov 15 13:20:03 paragon kernel: ohci1394_0: Packet sent via Async stream
tcode=0xA ack=0x11 spd=0 dataLength=44 ctx=1
Nov 15 13:20:04 paragon kernel: ether1394: eth1: Cannot send packet, no
broadcast channel available.<7>ieee1394: Send GASP: channel
=                 31, length = 36
Nov 15 13:20:04 paragon kernel: ohci1394_0: Inserting packet for node 0,
tlabel=0, tcode=0xa, speed=0
Nov 15 13:20:04 paragon kernel: ohci1394_0: cycleTimer: 03061223
timeStamp: 00005061
Nov 15 13:20:04 paragon kernel: ohci1394_0: Waking transmit DMA ctx=1
Nov 15 13:20:04 paragon kernel: ohci1394_0: IntEvent: 00000002
Nov 15 13:20:04 paragon kernel: ohci1394_0: Got respTxComplete interrupt
status=0x00008011
Nov 15 13:20:04 paragon kernel: ohci1394_0: Packet sent via Async stream
tcode=0xA ack=0x11 spd=0 dataLength=44 ctx=1
Nov 15 13:20:06 paragon kernel: ether1394: eth1: Cannot send packet, no
broadcast channel available.<7>ieee1394: Send GASP: channel
=                 31, length = 36
Nov 15 13:20:06 paragon kernel: ohci1394_0: Inserting packet for node 0,
tlabel=0, tcode=0xa, speed=0
Nov 15 13:20:06 paragon kernel: ohci1394_0: cycleTimer: 070c25d5
timeStamp: 000090c2
Nov 15 13:20:06 paragon kernel: ohci1394_0: Waking transmit DMA ctx=1
Nov 15 13:20:06 paragon kernel: ohci1394_0: IntEvent: 00000002
Nov 15 13:20:06 paragon kernel: ohci1394_0: Got respTxComplete interrupt
status=0x00008011
Nov 15 13:20:06 paragon kernel: ohci1394_0: Packet sent via Async stream
tcode=0xA ack=0x11 spd=0 dataLength=44 ctx=1

It seems that the broadcast channel is sometimes not available. When all
is normal there's still no traffic between XP and Linux because of the
missing config ROM stuff. XP really needs to see a config ROM according
to that RFC. I can't really tell if there is any communication between
XP and Linux on the GASP level. I wish a had a 1394 bus protocol
analyzer...

If you need some more data let me know.

Cheers,

Jurgen




