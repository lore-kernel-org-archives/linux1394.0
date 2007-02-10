Date: Sat, 10 Feb 2007 22:07:38 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/2] ieee1394: deserialize nodemgr between several hosts
In-Reply-To: <tkrat.0585a7d0f7907f9f@s5r6.in-berlin.de>
Message-ID: <tkrat.9c479addd5995ced@s5r6.in-berlin.de>
References: <tkrat.0585a7d0f7907f9f@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We can let multiple knodemgrd threads run concurrently since there is
other lock protection in place for data shared across hosts, in
particular the rwsems which are used to protect driver core data.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c	2007-02-10 21:17:43.000000000 +0100
+++ linux/drivers/ieee1394/nodemgr.c	2007-02-10 21:39:52.000000000 +0100
@@ -144,8 +144,6 @@ static struct csr1212_bus_ops nodemgr_cs
  * but now we are much simpler because of the LDM.
  */
 
-static DEFINE_MUTEX(nodemgr_serialize);
-
 struct host_info {
 	struct hpsb_host *host;
 	struct list_head list;
@@ -1689,21 +1687,13 @@ static int nodemgr_host_thread(void *__h
 		/* Thread may have been woken up to freeze or to exit */
 		if (try_to_freeze())
 			continue;
-		if (kthread_should_stop())
-			goto exit;
-
-		if (mutex_lock_interruptible(&nodemgr_serialize)) {
-			if (try_to_freeze())
-				continue;
-			goto exit;
-		}
 
 		/* Pause for 1/4 second in 1/16 second intervals,
 		 * to make sure things settle down. */
 		g = get_hpsb_generation(host);
 		for (i = 0; i < 4 ; i++) {
-			if (msleep_interruptible(63) || kthread_should_stop())
-				goto unlock_exit;
+			if (kthread_should_stop() || msleep_interruptible(63))
+				return 0;
 
 			/* Now get the generation in which the node ID's we collect
 			 * are valid.  During the bus scan we will use this generation
@@ -1721,7 +1711,6 @@ static int nodemgr_host_thread(void *__h
 		if (!nodemgr_check_irm_capability(host, reset_cycles) ||
 		    !nodemgr_do_irm_duties(host, reset_cycles)) {
 			reset_cycles++;
-			mutex_unlock(&nodemgr_serialize);
 			continue;
 		}
 		reset_cycles = 0;
@@ -1738,13 +1727,7 @@ static int nodemgr_host_thread(void *__h
 
 		/* Update some of our sysfs symlinks */
 		nodemgr_update_host_dev_links(host);
-
-		mutex_unlock(&nodemgr_serialize);
 	}
-unlock_exit:
-	mutex_unlock(&nodemgr_serialize);
-exit:
-	HPSB_VERBOSE("NodeMgr: Exiting thread");
 	return 0;
 }
 

-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/




