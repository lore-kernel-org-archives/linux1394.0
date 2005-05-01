Message-ID: <4274EE6F.40203@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: ROM generation check in nodemgr
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  1 07:58:28 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

System:
- vanilla Linux 2.6.11.x + Linux1394 trunk (current rev)
- AVLAB "1394b 3-Port PCI-32 bit" card, TSB82AA2 link, TSB81BA3 phy
- Shuttle mainboard, 1394a VIA VT 6306 link and phy
- MacPower "IceCube 800", OXUF922 link, TSB81BA3 phy

Problem:
Nodemgr very often fails to detect the SBP-2 unit of the IceCube,
although it reads its bus options, vendor ID etc just fine. This appears
to happen only (or much more frequently) if the IceCube is connected to
the 1394b host adapter, but not (or rarely) if connected to the 1394a
adapter.

Gscanbus displays the IceCube's SBP-2 unit regardless to which adapter
it is attached.

Workaround:
On bus reset, always rescan the IceCube's ROM, even if its generation
did not change.

--- nodemgr.c.orig      2005-04-21 23:23:07.000000000 +0200
+++ nodemgr.c   2005-05-01 16:41:25.000000000 +0200
@@ -1151,7 +1151,7 @@ static void nodemgr_update_node(struct n
                 ne->nodeid = nodeid;
         }

-       if (ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
+       if (1) {
                 kfree(ne->csr->private);
                 csr1212_destroy_csr(ne->csr);
                 ne->csr = csr;

This hack is of course not suited for integration into our drivers.
-- 
Stefan Richter
-=====-=-=-= -=-= ----=
http://arcgraph.de/sr/



