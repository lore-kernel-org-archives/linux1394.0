Message-Id: <200404011915.i31JFeP7009511@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] enable cycle master
In-Reply-To: <20040401143550.GA12381@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  1 11:17:13 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

On  1 Apr, Erik Andersen wrote:
> I tested your patch using 2.4.x.  I get "doh, someone wants to
> mess with state set" messages that I did not see previously...

It is harmless. However I avoided it on my machine by the
"if (host->node_id != root_node)" clause. But I tested only with
kernel 2.6. I have shortened this expression; see below.

Alas, I have no other nodes that are CMC besides my two PCs.
I.e. the case were the CM has to be enabled by Linux actually
never happens with my hardware.

> Using the card for which I originally made the host->busmgr_id ==
> 0x3f patch, I get a "the root node is not cycle master capable"
> message and sbp2 times out trying to log into cold plugged
> devices.  Using my original patch allows this to work (by never
> setting the root node when there is no busmgr).  

In other words, your hardware combination (or this particular
OHCI card) does not work when Linux sets the root holdoff bit of
its own PHY and resets the bus. Why?
-- 
Stefan Richter
-=====-=-=-- -=-- ----=
http://arcgraph.de/sr/


Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 1193)
+++ nodemgr.c	(working copy)
@@ -1396,14 +1396,21 @@
 	/* If there is no bus manager then we should set the root node's
 	 * force_root bit to promote bus stability per the 1394
 	 * spec. (8.4.2.6) */
+	/* FIXME: This is not how a busmgr is detected! See section 8.5.2. */
 	if (host->busmgr_id == 0xffff && host->node_count > 1)
 	{
 		u16 root_node = host->node_count - 1;
 		struct node_entry *ne = find_entry_by_nodeid(host, root_node | LOCAL_BUS);
 
-		if (ne && ne->busopt.cmc)
+		if (ne && ne->busopt.cmc) {
 			hpsb_send_phy_config(host, root_node, -1);
-		else {
+			if (!host->is_cycmst) {
+				/* set state.bus_depend.cmstr */
+				quadlet_t data = cpu_to_be32(0x0010);
+				hpsb_node_write(ne, CSR_REGISTER_BASE + CSR_STATE_SET,
+						&data, 4);
+			}
+		} else {
 			HPSB_DEBUG("The root node is not cycle master capable; "
 				   "selecting a new root node and resetting...");
 




