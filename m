Message-Id: <200210262225.g9QMPPvZ019107@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: RFC, patch: ignore "inactive" link
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="669441-1804289383-1035671314=:992"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 15:26:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Daniel Pittman <daniel@rimspace.net>, Alexey Marinichev <lyosha-1394@lyosha.no-ip.org>, Keith Baker <syzygy@pubnix.org>

--669441-1804289383-1035671314=:992
Content-Type: TEXT/plain; charset=us-ascii

There have been some SBP-2 devices (IDE drive enclosures) spotted
in the wilderness that suffer these symptoms:
- work with Windows and OSX but not with Linux
- /proc and gscanbus show their link layer as inactive

The suggestion to send link-on packets did *not* help for a
Compucable FireWire + USB 1.1 enclosure:
http://sourceforge.net/mailarchive/forum.php?thread_id=1086631&forum_id=5389

Jozef Hatala found a workaround that got a CA-405PFWH and a CA-805PFW1
enclosure from Part II Research, Inc. going:
http://sourceforge.net/mailarchive/forum.php?thread_id=950861&forum_id=5387
http://sourceforge.net/mailarchive/forum.php?thread_id=952742&forum_id=5387
http://sourceforge.net/mailarchive/forum.php?thread_id=960050&forum_id=5387

This workaround also helped connect to a New Motion DVD writer:
http://sourceforge.net/mailarchive/forum.php?thread_id=1217045&forum_id=5387

Do the devices report an inactive link because /a/ stupid firmware,
/b/ conspiration against Linux, or /c/ a deficiency in Linux drivers
(power manager...)?

The attached patch which is derived from Jozef Hatala's patch
(I cannot find his email address here) would be the solution to
/a/ and /b/, or at least a useful hack that works around /c/.

Could somebody who owns one of the problematic devices test the
patch? Before you load other 1394 drivers, do a "modprobe ieee1394
ignore_inactive_link=1". I do not have such a device here, nor do
I have the standard documents to look up the theory.

Should the added MODULE_PARM go into nodemgr.c?
-- 
Stefan Richter
-=====-=--=- =-=- ==-=-
http://arcgraph.de/sr/

--669441-1804289383-1035671314=:992
Content-Type: TEXT/plain; name="ignore_inactive_link.diff"
Content-Description: patch against trunk rev 647
Content-Disposition: attachment; filename="ignore_inactive_link.diff"

Index: ./ieee1394_core.c
===================================================================
--- ./ieee1394_core.c
+++ ./.svn/tmp/ieee1394_core.c.62332.00001.tmp	Sat Oct 26 23:57:35 2002
@@ -54,6 +54,14 @@
 MODULE_PARM_DESC(disable_hotplug, "Disable hotplug for detected nodes.");
 static int disable_hotplug = 0;
 
+/*
+ * Probe nodes by nodemgr even if their link layers are not active.
+ * Some SBP-2 devices seem to erroneously report an inactive link layer.
+ */
+MODULE_PARM(ignore_inactive_link, "i");
+MODULE_PARM_DESC(ignore_inactive_link, "Probe nodes with inactive link layers too.");
+/* defined in nodemgr.c: static int ignore_inactive_link = 0; */
+
 /* We are GPL, so treat us special */
 MODULE_LICENSE("GPL");
 
Index: ./nodemgr.c
===================================================================
--- ./nodemgr.c
+++ ./.svn/tmp/nodemgr.c.62332.00001.tmp	Sat Oct 26 23:57:36 2002
@@ -32,6 +32,9 @@
 #include "csr.h"
 #include "nodemgr.h"
 
+/* ignore_inactive_link is a MODULE_PARM in ieee1394_core.c */
+static int ignore_inactive_link = 0;
+
 #ifdef CONFIG_IEEE1394_OUI_DB
 struct oui_list_struct {
 	int oui;
@@ -1192,8 +1195,14 @@
 			continue;
 
 		if (!sid->link_active) {
-			nodeid++;
-			continue;
+#ifdef CONFIG_IEEE1394_VERBOSEDEBUG
+			HPSB_DEBUG("link inactive at node " NODE_BUS_FMT ,
+			           NODE_BUS_ARGS(nodeid));
+#endif
+			if (!ignore_inactive_link) {
+				nodeid++;
+				continue;
+			}
 		}
 
 		nodemgr_node_probe_one(host, nodeid++, generation);

--669441-1804289383-1035671314=:992--



