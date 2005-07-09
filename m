Message-Id: <200507091716.j69HGN5Y030403@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] refrigerator change in Linux 2.6.13
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 10:17:09 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Update to 2.6.13's refrigerator calls. Required to insert linux1394's
trunk into the mainline kernel pre-release. Patch is derived from commit
3e1d1d28d99dabe63c64f7f40f1ca1d646de1f73, author Christoph Lameter
<christoph@lameter.com>, 25 Jun 2005.

Warning: This breaks linux1394's compatibility with Linux 2.6.11 and
2.6.12 at source level.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>


Index: trunk/ieee1394_core.c
===================================================================
--- trunk/ieee1394_core.c	(revision 1297)
+++ trunk/ieee1394_core.c	(working copy)
@@ -1044,10 +1044,8 @@
 
 	while (1) {
 		if (down_interruptible(&khpsbpkt_sig)) {
-			if (current->flags & PF_FREEZE) {
-				refrigerator(0);
+			if (try_to_freeze())
 				continue;
-			}
 			printk("khpsbpkt: received unexpected signal?!\n" );
 			break;
 		}
Index: trunk/nodemgr.c
===================================================================
--- trunk/nodemgr.c	(revision 1297)
+++ trunk/nodemgr.c	(working copy)
@@ -1509,7 +1509,7 @@
 
 		if (down_interruptible(&hi->reset_sem) ||
 		    down_interruptible(&nodemgr_serialize)) {
-			if (try_to_freeze(PF_FREEZE))
+			if (try_to_freeze())
 				continue;
 			printk("NodeMgr: received unexpected signal?!\n" );
 			break;





