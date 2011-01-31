Date: Mon, 31 Jan 2011 16:45:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: nosy: should work on Power Mac G4 PCI too
Message-ID: <20110131164500.12a2edbc@stein>
In-Reply-To: <4D46ABB5.40104@ladisch.de>
References: <201101311209.p0VC9stm017392@mercury.physics.adelaide.edu.au>
	<4D46ABB5.40104@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 31 Clemens Ladisch wrote:
> Jonathan Woithe wrote:
> > Stefan Richter wrote:
> > > Jonathan Woithe pointed out that the first board generation of Power Mac
> > > G4 ("Yikes", those with PCI graphics) still had a PCILynx controller
> > > like their G3 predecessors (but not the later AGP models).
> > 
> > Note that I have not personally verified this so I don't know it to
> > immutably true.  I only recall being told it at some point.
> > 
> > Doing a quick google search, a
> > 
> >   http://lowendmac.com/roadapples/yikes.html
> > 
> > I find:
> > 
> >   The "Yikes!" Power Mac G4 is essentially a blue & white Power Mac G3 with
> >   a better CPU and the loss of the ADB port.
> > 
> > So if that's the case then there seems to be a reasonable chance that the
> > information I recall is correct.
> 
> More googling confirms this:
[...]

Subject: [PATCH] firewire: nosy: should work on Power Mac G4 PCI too

The first board generation of Power Mac G4 ("Yikes!", those with PCI
graphics) still had a PCILynx controller like their G3 predecessors,
but not the later AGP models.  (Jonathan Woithe recalls to have heard
of it, and some web sources reinforce it.)

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/Kconfig |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Index: b/drivers/firewire/Kconfig
===================================================================
--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -75,7 +75,8 @@ config FIREWIRE_NOSY
 	  The following cards are known to be based on PCILynx or PCILynx-2:
 	  IOI IOI-1394TT (PCI card), Unibrain Fireboard 400 PCI Lynx-2
 	  (PCI card), Newer Technology FireWire 2 Go (CardBus card),
-	  Apple Power Mac G3 blue & white (onboard controller).
+	  Apple Power Mac G3 blue & white and G4 with PCI graphics
+	  (onboard controller).
 
 	  To compile this driver as a module, say M here:  The module will be
 	  called nosy.  Source code of a userspace interface to nosy, called

-- 
Stefan Richter
-=====-==-== ---= =====
http://arcgraph.de/sr/



