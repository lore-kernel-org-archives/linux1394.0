Message-Id: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC, patch: ignore "inactive" link
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="669441-1804289383-1035680953=:640"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 18:07:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--669441-1804289383-1035680953=:640
Content-Type: TEXT/plain; charset=us-ascii

On 27 Oct, I wrote:
> Should the added MODULE_PARM go into nodemgr.c?
I shifted it from ieee1394_core.c to nodemgr.c after spotting
another MODULE_PARM in csr.c.
-- 
Stefan Richter
-=====-=--=- =-=- ==-==
http://arcgraph.de/sr/

--669441-1804289383-1035680953=:640
Content-Type: TEXT/plain; name="ignore_inactive_link.diff"
Content-Description: patch against trunk rev 647
Content-Disposition: attachment; filename="ignore_inactive_link.diff"

Index: ./nodemgr.c
===================================================================
--- ./nodemgr.c
+++ ./.svn/tmp/nodemgr.c.62348.00001.tmp	Sun Oct 27 02:51:20 2002
@@ -20,6 +20,7 @@
 #ifdef CONFIG_PROC_FS
 #include <linux/proc_fs.h>
 #endif
+#include <linux/module.h>
 #include <asm/atomic.h>
 #include <asm/byteorder.h>
 
@@ -32,6 +33,14 @@
 #include "csr.h"
 #include "nodemgr.h"
 
+/*
+ * Probe nodes by nodemgr even if their link layers are not active.
+ * Some SBP-2 devices seem to erroneously report an inactive link layer.
+ */
+MODULE_PARM(ignore_inactive_link, "i");
+MODULE_PARM_DESC(ignore_inactive_link, "Probe nodes with inactive link layers (default = 0).");
+static int ignore_inactive_link = 0;
+
 #ifdef CONFIG_IEEE1394_OUI_DB
 struct oui_list_struct {
 	int oui;
@@ -1192,8 +1201,14 @@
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

--669441-1804289383-1035680953=:640--



