From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: [PATCH] allow ieee1394 kernel thread to be killed
Message-Id: <20040425224944.1178359f.rddunlap@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 25 22:51:00 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

'rmmod ieee1394' hangs in 2.6.6-rc2.
Here's one working solution for it.

// linux-266-rc2
// allow ieee1394 kernel thread to be killed;

diffstat:=
 drivers/ieee1394/ieee1394_core.c |    7 ++++++-
 1 files changed, 6 insertions(+), 1 deletion(-)


diff -Naurp ./drivers/ieee1394/ieee1394_core.c~killfw ./drivers/ieee1394/ieee1394_core.c
--- ./drivers/ieee1394/ieee1394_core.c~killfw	2004-04-25 16:42:48.000000000 -0700
+++ ./drivers/ieee1394/ieee1394_core.c	2004-04-25 22:32:59.000000000 -0700
@@ -25,6 +25,7 @@
 #include <linux/list.h>
 #include <linux/string.h>
 #include <linux/init.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
@@ -32,6 +33,7 @@
 #include <linux/bitops.h>
 #include <linux/kdev_t.h>
 #include <linux/skbuff.h>
+#include <linux/thread_info.h>
 
 #include <asm/byteorder.h>
 #include <asm/semaphore.h>
@@ -1019,6 +1021,7 @@ static int hpsbpkt_thread(void *__hi)
 	void *complete_data;
 
 	daemonize("khpsbpkt");
+	allow_signal(SIGKILL);
 
 	while (!down_interruptible(&khpsbpkt_sig)) {
 		while ((skb = skb_dequeue(&hpsbpkt_queue)) != NULL) {
@@ -1031,6 +1034,8 @@ static int hpsbpkt_thread(void *__hi)
 
 			complete_routine(complete_data);
 		}
+		if (signal_pending(current))	/* use a signal to exit */
+			break;
 	}
 
 	complete_and_exit(&khpsbpkt_complete, 0);
@@ -1094,7 +1099,7 @@ static void __exit ieee1394_cleanup(void
 	bus_unregister(&ieee1394_bus_type);
 
 	if (khpsbpkt_pid >= 0) {
-		kill_proc(khpsbpkt_pid, SIGTERM, 1);
+		kill_proc(khpsbpkt_pid, SIGKILL, 1);
 		wait_for_completion(&khpsbpkt_complete);
 	}
 



