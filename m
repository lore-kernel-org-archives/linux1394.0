Subject: Linux 2.4 nodemgr's ConfigROM parsing
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-egvR/Owp4mA3eeKRWzPD"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 10 16:54:49 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-egvR/Owp4mA3eeKRWzPD
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Ben,
I noticed that the Linux 2.4 version of nodemgr_update_node() updates
ne->generation after it attempts to re-parse the ConfigROMs if they have
changed.  This is a problem because hpsb_read() (called by
nodemgr_read_quadlet) fails due to a generation mismatch.

Since, the linux-2.4 branch is frozen, I've attached a patch for your
consideration.  If you want, I can commit it myself.  If you decide it
should not be committed, I'd still like to commit it to the
config-rom-2.4 branch.

Thanks,
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com


--=-egvR/Owp4mA3eeKRWzPD
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=nodemgr.patch
Content-Type: text/x-patch; name=nodemgr.patch; charset=

Index: branches/linux-2.4/nodemgr.c
===================================================================
--- branches/linux-2.4/nodemgr.c	(revision 1073)
+++ branches/linux-2.4/nodemgr.c	(working copy)
@@ -1028,12 +1028,11 @@
 		ne->nodeid = nodeid;
 	}
 
+	ne->generation = generation;
+
 	if (ne->busopt.generation != ((busoptions >> 4) & 0xf))
 		nodemgr_process_config_rom (ne, busoptions);
 
-	/* Since that's done, we can declare this record current */
-	ne->generation = generation;
-
 	list_for_each (lh, &ne->unit_directories) {
 		ud = list_entry (lh, struct unit_directory, node_list);
 		if (ud->driver && ud->driver->update != NULL)
Index: branches/config-rom-2.4/nodemgr.c
===================================================================
--- branches/config-rom-2.4/nodemgr.c	(revision 1073)
+++ branches/config-rom-2.4/nodemgr.c	(working copy)
@@ -1028,12 +1028,11 @@
 		ne->nodeid = nodeid;
 	}
 
+	ne->generation = generation;
+
 	if (ne->busopt.generation != ((busoptions >> 4) & 0xf))
 		nodemgr_process_config_rom (ne, busoptions);
 
-	/* Since that's done, we can declare this record current */
-	ne->generation = generation;
-
 	list_for_each (lh, &ne->unit_directories) {
 		ud = list_entry (lh, struct unit_directory, node_list);
 		if (ud->driver && ud->driver->update != NULL)

--=-egvR/Owp4mA3eeKRWzPD--




