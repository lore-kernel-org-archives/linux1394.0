From: Jim Radford <radford@indigita.com>
Subject: [PATCH] Don't queue up reset delays
Message-ID: <20030318083150.GA28717@control2.indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 18 00:33:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All,

This patch allows resets to interrupt the 1/4 second settling delay
after resets -- otherwise they queue up and after lots of resets we
wait far too long.

-Jim

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 845)
+++ nodemgr.c	(working copy)
@@ -1215,26 +1239,24 @@
 	while (!down_interruptible(&hi->reset_sem) &&
 	       !down_interruptible(&nodemgr_serialize)) {
 		unsigned int generation;
+		int i;
 
-		/* Many resets can happen while we are waiting below.
-		 * Make sure we respond only to the most recent one. */
-		do {
-			/* Pause for 1/4 second, to make sure things settle down. If
-			 * schedule_timeout returns non-zero, it means we caught a signal
-			 * and that we should exit. */
+		/* Pause for 1/4 second, to make sure things settle down. */
+		for (i = HZ/4; i > 0; i-= HZ/10) {
 			set_current_state(TASK_INTERRUPTIBLE);
-			if (schedule_timeout (HZ/4)) {
-				up(&nodemgr_serialize);
+			if (schedule_timeout(HZ/10))
 				goto caught_signal;
-			}
-
 			/* Now get the generation in which the node ID's we collect
 			 * are valid.  During the bus scan we will use this generation
 			 * for the read transactions, so that if another reset occurs
 			 * during the scan the transactions will fail instead of
 			 * returning bogus data. */
 			generation = get_hpsb_generation(hi->host);
-		} while(!down_trylock(&hi->reset_sem));
+			/* If we get a reset before we are done waiting, then
+			 * start the the waiting over again */
+			while (!down_trylock(&hi->reset_sem))
+				i = HZ/4;
+		}
 
 		if (!nodemgr_check_root_capability(hi->host)) {
 			/* Do nothing, we are resetting */



