Date: Fri, 24 Nov 2006 20:19:09 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: conditionally export ieee1394_bus_type
In-Reply-To: <4565FF57.6010600@s5r6.in-berlin.de>
Message-ID: <tkrat.e5de77ccf513956d@s5r6.in-berlin.de>
References: <1164308388.5331.83.camel@gullible> 
	<4565FA2E.3000802@s5r6.in-berlin.de>
	<1164311918.5331.92.camel@gullible>
	<4565FF57.6010600@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Arne Caspari <arne@unicap-imaging.org>, Ben Collins <ben.collins@ubuntu.com>

Follow-up to patch "Consolidate driver registering":
Since I plan the lifetime of Linux 2.6.20 to be the deprecation phase
of CONFIG_IEEE1394_EXPORT_FULL_API, it seems fair to keep all previously
exported symbols available with this option until this phase is over.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 Documentation/feature-removal-schedule.txt |    3 ++-
 drivers/ieee1394/ieee1394_core.c           |    1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

Index: linux/drivers/ieee1394/ieee1394_core.c
===================================================================
--- linux.orig/drivers/ieee1394/ieee1394_core.c	2006-11-24 19:14:58.000000000 +0100
+++ linux/drivers/ieee1394/ieee1394_core.c	2006-11-24 19:15:01.000000000 +0100
@@ -1240,6 +1240,7 @@ EXPORT_SYMBOL(hpsb_node_write);
 EXPORT_SYMBOL(__hpsb_register_protocol);
 EXPORT_SYMBOL(hpsb_unregister_protocol);
 #ifdef CONFIG_IEEE1394_EXPORT_FULL_API
+EXPORT_SYMBOL(ieee1394_bus_type);
 EXPORT_SYMBOL(nodemgr_for_each_host);
 #endif
 
Index: linux/Documentation/feature-removal-schedule.txt
===================================================================
--- linux.orig/Documentation/feature-removal-schedule.txt	2006-11-24 19:14:58.000000000 +0100
+++ linux/Documentation/feature-removal-schedule.txt	2006-11-24 20:16:30.000000000 +0100
@@ -52,7 +52,8 @@
 
 What:	ieee1394 core's unused exports (CONFIG_IEEE1394_EXPORT_FULL_API)
 When:	January 2007
-Why:	There are no projects known to use these exported symbols.
+Why:	There are no projects known to use these exported symbols, except
+	dfg1394 (uses one symbol whose functionality is core-internal now).
 Who:	Stefan Richter <stefanr@s5r6.in-berlin.de>
 
 ---------------------------



References:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/8223/focus=8225
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/8075/focus=8157
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/4686/focus=4691
-- 
Stefan Richter
-=====-=-==- =-== ==---
http://arcgraph.de/sr/




