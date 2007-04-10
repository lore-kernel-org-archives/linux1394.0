Date: Tue, 10 Apr 2007 02:39:07 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: patch ieee1394-rwsem-removal.patch added to gregkh-2.6 tree
In-Reply-To: <461AD7DB.9030407@s5r6.in-berlin.de>
Message-ID: <tkrat.e5630161f86e27cc@s5r6.in-berlin.de>
References: <20070409230425.22546D27A75@imap.suse.de>
	<461AD7DB.9030407@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gregkh@suse.de
Cc: greg@kroah.com, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: ieee1394: revert "deserialize nodemgr between several hosts"

to temporary resolve clash with "IEEE1394: remove rwsem use from
ieee1394 core" by Greg KH.

TODO:
Some attribute _set_ functions in nodemgr have to be serialized too.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Only compile-tested at the moment.

 drivers/ieee1394/nodemgr.c |   22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c
+++ linux/drivers/ieee1394/nodemgr.c
@@ -16,6 +16,7 @@
 #include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
+#include <linux/mutex.h>
 #include <linux/freezer.h>
 #include <asm/atomic.h>
 
@@ -144,6 +145,8 @@ static struct csr1212_bus_ops nodemgr_cs
  * but now we are much simpler because of the LDM.
  */
 
+static DEFINE_MUTEX(nodemgr_serialize);
+
 struct host_info {
 	struct hpsb_host *host;
 	struct list_head list;
@@ -1685,13 +1688,21 @@ static int nodemgr_host_thread(void *__h
 		/* Thread may have been woken up to freeze or to exit */
 		if (try_to_freeze())
 			continue;
+		if (kthread_should_stop())
+			goto exit;
+
+		if (mutex_lock_interruptible(&nodemgr_serialize)) {
+			if (try_to_freeze())
+				continue;
+			goto exit;
+		}
 
 		/* Pause for 1/4 second in 1/16 second intervals,
 		 * to make sure things settle down. */
 		g = get_hpsb_generation(host);
 		for (i = 0; i < 4 ; i++) {
-			if (kthread_should_stop() || msleep_interruptible(63))
-				return 0;
+			if (msleep_interruptible(63) || kthread_should_stop())
+				goto unlock_exit;
 
 			/* Now get the generation in which the node ID's we collect
 			 * are valid.  During the bus scan we will use this generation
@@ -1709,6 +1720,7 @@ static int nodemgr_host_thread(void *__h
 		if (!nodemgr_check_irm_capability(host, reset_cycles) ||
 		    !nodemgr_do_irm_duties(host, reset_cycles)) {
 			reset_cycles++;
+			mutex_unlock(&nodemgr_serialize);
 			continue;
 		}
 		reset_cycles = 0;
@@ -1725,7 +1737,13 @@ static int nodemgr_host_thread(void *__h
 
 		/* Update some of our sysfs symlinks */
 		nodemgr_update_host_dev_links(host);
+
+		mutex_unlock(&nodemgr_serialize);
 	}
+unlock_exit:
+	mutex_unlock(&nodemgr_serialize);
+exit:
+	HPSB_VERBOSE("NodeMgr: Exiting thread");
 	return 0;
 }
 


-- 
Stefan Richter
-=====-=-=== -=-- -=-=-
http://arcgraph.de/sr/




