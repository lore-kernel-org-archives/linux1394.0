Message-ID: <4B12B850.2060406@s5r6.in-berlin.de>
Date: Sun, 29 Nov 2009 19:07:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [Bug 10935] fw-ohci: ALi M52xx unsupported  
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugzilla-daemon@bugzilla.kernel.org

Today I did a few more tests with my ALi M5271 based Belkin PCI card.
The issue is _not_ that we wouldn't clear the busReset IRQ event bit.
This bit /is/ cleared as intended when the very first selfID complete
event is handled.

Rather, the problem is that after this first selfID complete event,
neither the AR response DMA nor the selfID receive DMA do anything
anymore.  The AR context control register still looks OK though.  Also,
a bus reset because something is plugged in or out does switch
IntEventSet.busReset back on --- it's just that no AR or selfID events
come in anymore, nor is the contents of the selfID receive DMA buffer
updated.

I then plugged another PC into the card to see how the ALi node looks
from a remote node's perspective.  (At first this crashed the local PC
first because the Belkin card is obviously very cheaply wired, so that
the remote bus power provider feeds into one of the PC's 12 V power
rails.  I worked around that by putting a 6-pin + 4-pin node in the
middle to cut off bus power.)  The remote PC receives a selfID packet
from the ALi M5271 which looks good.  It goes on to attempt to read the
ALi's config ROM.  All of the remote node's read requests to
0xffff'f000'0400 are going out with ack_pending --- but not seen by
firewire-ohci on the local node, hence not answered by any response.

Vice versa, the remote node does not receive requests from the ALi node,
which means that the AT DMA on the ALi is obviously dead too.  However,
I checked that the contextControl.run bit is indeed switched on when
firewire-ohci queues requests for the AT context.

So the next task now is to try to find out more about why AT, AR and
selfID receive DMA get inoperable after the first selfID complete event.
It is probably a chip bug which for an as yet unknown reason is never
triggered by ohci1394, only by firewire-ohci.  Past testing showed one
or two incidents --- among hundreds if not thousands attempts --- where
the DMAs did *not* die for a few bus generations.  I.e. there seems to
be a race condition in the hardware.
-- 
Stefan Richter
-=====-==--= =-== ===-=
http://arcgraph.de/sr/



