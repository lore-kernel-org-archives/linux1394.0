From: Jim Radford <radford@indigita.com>
Subject: [PATCH] React to config rom updates
Message-ID: <20030806213229.GA31320@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 14:33:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Currently we notice when a config rom generation changes, and try to
re-read it, but we don't update the node's generation before doing so
so the re-read fails.  This leaves the node without any unit
directories.

This patch fixes this issue, though the comment 

  /* Since that's done, we can declare this record current */

seems to imply that we shouldn't change the generation as early as
I've done.

-Jim

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 1023)
+++ nodemgr.c	(working copy)
@@ -1326,6 +1326,9 @@
 		update_ud_names++;
 	}
 
+    /* Can't read the config rom without updating the generation */
+    ne->generation = generation;
+
 	if (ne->busopt.generation != ((busoptions >> 4) & 0xf)) {
 		/* If the node's configrom generation has changed, we
 		 * unregister all the unit directories. */
@@ -1340,9 +1343,6 @@
 	if (update_ud_names)
 		nodemgr_update_ud_names(hi, ne);
 
-	/* Since that's done, we can declare this record current */
-	ne->generation = generation;
-
 	/* Update unit_dirs with attached drivers */
 	bus_for_each_dev(&ieee1394_bus_type, NULL, ne,
 			 nodemgr_driver_search_cb);



