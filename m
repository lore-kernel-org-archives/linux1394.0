Message-ID: <41EFE1F6.3010506@raytheon.com>
From: Robert Crocombe <rwcrocombe@raytheon.com>
MIME-Version: 1.0
Subject: Re: More PL3507-based enclosure errors under ieee1394
References: <20050120041636.BD133137D0@sc8-sf-spam2.sourceforge.net>
In-Reply-To: <20050120041636.BD133137D0@sc8-sf-spam2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 20 08:56:14 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I read the digest, so hopefully this comes through threaded okay.

Jonathan Woithe <jwoithe@localhost>
> Messages coming when device is plugged in (and then pulled out) with just
> the "unsolicited response packet" fix:
>   ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[9]  MMIO=[db005000-db0057ff]  Max Packet=[2048]
>   ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0040260102010be0]
>   sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
>   ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occurred): 0800FFC0
>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>   ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
>   ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
>   ieee1394: got invalid ack 11 from node 65472 (tcode 4)
>   ieee1394: got invalid ack 11 from node 65472 (tcode 4)
>   ieee1394: got invalid ack 11 from node 65472 (tcode 4)
>   ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
>   ieee1394: Node changed: 0-00:1023 -> 0-01:1023
>   ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e00071002]
>   ieee1394: Node changed: 0-01:1023 -> 0-00:1023
>   ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0050770e00071002]

You're running a 2.4.x kernel?  ACK code 11 (0x0B) is ACK_TARDY.  I see 
that this response code is understood by the 2.6.10-rc2 kernel (the most 
recent I have), but apparently not understood by 2.4.28 (the most recent 
2.4.x kernel I have).  ACK_TARDY was an addition between 1394-1995 and 
1394a-2000, so presumably someone got around to adding it, but not to 
older kernels.  In case you care, tcode 4 is "quadlet read request".

As for the NodeID stuff.  The 0800FFC0 is the contents of a register on 
the Firewire card.  They decode like so:

The high bit should be 1 if the Node ID is valid.  It isn't, therefore 
the message.

The 08 part indicates that cable power is okay.  Super.

The FFC part is the bus number.  Really the low 6 bits are part of the 
node number, so FFC becomes 3FF if you're only looking at the bus number 
part.  The spec indicates that this value must be set during a bus 
reset, but doesn't identify under what other conditions it could occur. 
    For async packets, using a bus ID of 3FF means "local bus", but I 
haven't dug to see if the OHCI spec is the same way.  Presumably?

I don't like the way that node ID stuff is printed out, but 65473 in 
beautiful hex is 0xFFC01, so node "1" to normal folks.  And then node 0 
for 65472.

Jonathan Woithe <jwoithe@localhost>
>   ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050770e00071002]
>   ieee1394: unsolicited response packet received - no tlabel match

This happens when a lookup to find a matching tlabel (used to keep track 
of packets in flight) doesn't meet both of the following criteria:

(a) There is a matching tlabel being kept track of here (card sent out a 
packet with this tlabel)
(b) The node ID of the device that is responding is associated with that 
tlabel.

I would say (a) is the more likely candidate.  tlabels are discarded on 
bus reset, so if the device was responding to a packet it received 
before a bus reset *after* the reset, then this could occur.  From 
6.2.4.3 of 1394-1995:

"During a bus reset, all nodes shall discard currently queued 
asynchronous requests and responses, so that all transaction label 
values can be safely reused.

The behavior of the responding node is not defined by this standard when 
the requesting node violates these restrictions."


Seems like you have much resettage going on.  "Why?" would be the question.

-- 
Robert Crocombe
Software Engineer
Raytheon Missile Systems
rwcrocombe@raytheon.com



