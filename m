From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH] Fix rmmod hang when NodeMgr exits
Message-ID: <20041104164020.GC586@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  4 08:46:15 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This patch adds a missing up() to fix a hang on the _second_ rmmod of any
low-level driver.  If nodemgr_host_thread is waiting on hi->reset_sem when
nodemgr_remove_host runs, nodemgr_serialize will be down()ed but never up()ed.
This results on a hang next time nodemgr_remove_host runs.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c	2004-11-02 14:26:38.000000000 -0500
+++ linux/drivers/ieee1394/nodemgr.c	2004-11-02 14:46:54.000000000 -0500
@@ -1489,8 +1489,10 @@ static int nodemgr_host_thread(void *__h
 			break;
 		}
 
-		if (hi->kill_me)
+		if (hi->kill_me) {
+			up(&nodemgr_serialize);
 			break;
+		}
 
 		/* Pause for 1/4 second in 1/16 second intervals,
 		 * to make sure things settle down. */



