From: Jim Radford <radford@indigita.com>
Subject: [PATCH] Stop responding to resets we have already responded to
Message-ID: <20030314211814.GA10555@control2.indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 14 13:19:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

If more than one bus reset happen in quick succession we respond to
all of them (long after they happend) instead of just the most recent
one.

In order to keep all checks of reset_sem in the same function I moved
some of nodemgr_node_probe up into the main thread function.

Also, I moved the call to nodemgr_check_root_capability after the
1/4sec sleep to work around the fact that we continually reset the bus
if the IRM is not ready yet (i.e. we get a busyX).

-Jim

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 838)
+++ nodemgr.c	(working copy)
@@ -1124,27 +1135,12 @@
 	return;
 }
 
-static void nodemgr_node_probe(struct hpsb_host *host)
+static void nodemgr_node_probe(struct hpsb_host *host, int generation)
 {
 	int count;
 	struct selfid *sid = (struct selfid *)host->topology_map;
 	nodeid_t nodeid = LOCAL_BUS;
-	unsigned int generation;
 
-	/* Pause for 1/4 second, to make sure things settle down. If
-	 * schedule_timeout returns non-zero, it means we caught a signal
-	 * and need to return. */
-	set_current_state(TASK_INTERRUPTIBLE);
-	if (schedule_timeout (HZ/4))
-		return;
-
-	/* Now get the generation in which the node ID's we collect
-	 * are valid.  During the bus scan we will use this generation
-	 * for the read transactions, so that if another reset occurs
-	 * during the scan the transactions will fail instead of
-	 * returning bogus data. */
-	generation = get_hpsb_generation(host);
-
 	/* Scan each node on the bus */
 	for (count = host->selfid_count; count; count--, sid++) {
 		if (sid->extended)
@@ -1158,15 +1154,6 @@
 		nodemgr_node_probe_one(host, nodeid++, generation);
 	}
 
-	/* If we had a bus reset while we were scanning the bus, it is
-	 * possible that we did not probe all nodes.  In that case, we
-	 * skip the clean up for now, since we could remove nodes that
-	 * were still on the bus.  The bus reset increased
-	 * hi->reset_sem, so there's a bus scan pending which will do
-	 * the clean up eventually. */
-	if (generation == get_hpsb_generation(host))
-		nodemgr_node_probe_cleanup(host, generation);
-
 	return;
 }
 
@@ -1229,18 +1216,51 @@
 	 * happens when we get a bus reset. */
 	while (!down_interruptible(&hi->reset_sem) &&
 	       !down_interruptible(&nodemgr_serialize)) {
+		unsigned int generation;
 
+		/* Many resets can happen while we are waiting below.
+		 * Make sure we respond only to the most recent one. */
+		do {
+			/* Pause for 1/4 second, to make sure things settle down. If
+			 * schedule_timeout returns non-zero, it means we caught a signal
+			 * and that we should exit. */
+			set_current_state(TASK_INTERRUPTIBLE);
+			if (schedule_timeout (HZ/4)) {
+				up(&nodemgr_serialize);
+				goto caught_signal;
+			}
+
+			/* Now get the generation in which the node ID's we collect
+			 * are valid.  During the bus scan we will use this generation
+			 * for the read transactions, so that if another reset occurs
+			 * during the scan the transactions will fail instead of
+			 * returning bogus data. */
+			generation = get_hpsb_generation(hi->host);
+		} while(!down_trylock(&hi->reset_sem));
+
 		if (!nodemgr_check_root_capability(hi->host)) {
 			/* Do nothing, we are resetting */
 			up(&nodemgr_serialize);
 			continue;
 		}
 
-		nodemgr_node_probe(hi->host);
+		nodemgr_node_probe(hi->host, generation);
+
+		/* If we had a bus reset while we were scanning the bus, it is
+		 * possible that we did not probe all nodes.  In that case, we
+		 * skip the clean up for now, since we could remove nodes that
+		 * were still on the bus.  The bus reset increased
+		 * hi->reset_sem, so there's a bus scan pending which will do
+		 * the clean up eventually. */
+		if (generation == get_hpsb_generation(hi->host))
+			nodemgr_node_probe_cleanup(hi->host, generation);
+
 		nodemgr_do_irm_duties(hi->host);
 
 		up(&nodemgr_serialize);
 	}
+
+ caught_signal:
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
 	HPSB_DEBUG ("NodeMgr: Exiting thread for %s", hi->host->driver->name);
 #endif



