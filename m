Date: Sun, 23 Jan 2011 12:26:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: nosy: should work on Power Mac G4 PCI too
Message-ID: <20110123122651.1097c23b@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jonathan Woithe pointed out that the first board generation of Power Mac
G4 ("Yikes", those with PCI graphics) still had a PCILynx controller
like their G3 predecessors (but not the later AGP models).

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
-=====-==-== ---= =-===
http://arcgraph.de/sr/



