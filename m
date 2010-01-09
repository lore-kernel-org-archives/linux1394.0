Message-ID: <4B488D13.80008@s5r6.in-berlin.de>
Date: Sat, 09 Jan 2010 15:05:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: OHCI PME events from D3?
References: <20100108185956.GA3732@srcf.ucam.org>
In-Reply-To: <20100108185956.GA3732@srcf.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: linux1394-devel@lists.sourceforge.net

Matthew Garrett wrote:
> I'm trying to add runtime power management support to the ohci driver. 
> However, when I enable PME generation and put the chip into D3, I don't 
> get a PME generated when I attach a device to the port. I've tested this 
> with a Ricoh and a VIA part with the same behaviour, so I suspect I'm 
> missing something obvious. The spec isn't really helping though. Does 
> anyone know if there's some further chip configuration that's required 
> in order to get ohci devices to generate PMEs when asleep?

I did not look into this in depth myself yet, but what I understood from
the OHCI 1394 spec, especially annex A.4, is:
  - A PME due to device plug-in or similar activity can only be received
    in D0 states or in D1 state.  D1 support is optional though.
  - In D2 (optional), D3_Vaux (optional), or D3_hot state (mandatory),
    only a LinkOn indication from the 1394 PHY sets PME_STS.
  - There is no wake-up from D3_cold.

So, what is this "LinkOn indication from the 1394 PHY"?

Firstly, it is important to note the distinction between 1394 PHY(sical
layer) and 1394 link (layer (controller)).  These two functions may be
implemented in separate hardware or in a single chip.  In any case, the
OHCI 1394 spec covers only the link layer (of of 1394--host bus bridge
chips, especially 1394--PCI bridge chips).  On the other hand, the PHY
as well as the PHY--link interface are specified by IEEE 1394.  (IEEE
1394a-2000 section 5A or IEEE 1394-2008 section 17 specify the PHY--link
interface, IEEE 1394a-2000 section 5B or IEEE 1394-2008 section 15
specify a register based software interface to PHYs.)

A powered-up PHY makes a device visible as a node on the bus and, if it
is a multi-port PHY, acts as repeater/ hub.  During a bus reset (e.g.
when a node was added to or removed from the bus), each PHY broadcasts a
self-identification packet which among else contains a "link active"
bit.  This bit indicates whether a link layer sits behind that PHY and
is powered up.  One node on the bus which is able and was selected to
fulfill a special role --- the bus manager (or in its absence the
isochronous resource manager) --- may send a "Link on" packet to a PHY
to tell it that it shall power up its link layer.

(Only) reception of a "Link on" packet by a PHY with matching node ID
triggers a LinkOn signal at the PHY--link interface.

Hence, wake up from D3 depends on another node on the bus implementing a
bus manager or isochronous resource manager with certain bus PM
capabilities.

A majority of FireWire devices --- especially most if not all storage
devices, camcorders, and industrial cameras --- do not implement bus
manager or isochronous resource manager.  Linux-based devices which are
running the mainline old/ new Linux 1394 stack implement isochronous
resource manager/ bus manager, respectively.  However, neither of them
sends link on packets.  (We could change that if desired.  But it won't
help you getting the desired PMEs from D3, at least not in the general
case.)

Somebody correct me if I missed something myself.
-- 
Stefan Richter
-=====-==-=- ---= -=--=
http://arcgraph.de/sr/



