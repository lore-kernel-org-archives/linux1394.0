Date: Sun, 19 Nov 2006 23:04:31 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH update] ieee1394: schedule *_oui sysfs attributes for removal
In-Reply-To: <tkrat.01b3c443bdddf361@s5r6.in-berlin.de>
Message-ID: <tkrat.9b4205f469bc085d@s5r6.in-berlin.de>
References: <tkrat.01b3c443bdddf361@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There is no manpower available to reform oui.db into a library for use
in more kernel subsystems.  The low ratio of usefulness to size and the
occasional need to update oui.db from IEEE's official list suggest to
drop oui.db.  I plan to make a userspace script available which
translates the remaining numeric sysfs attributes to names of
organizations.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Patch update:  Schedule for January instead of March.  The other bits
that are currently discussed for removal (old iso API and dv1394) take
longer, so schedule it independently.


 Documentation/feature-removal-schedule.txt |    8 ++++++++
 drivers/ieee1394/Kconfig                   |    2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

Index: linux/Documentation/feature-removal-schedule.txt
===================================================================
--- linux.orig/Documentation/feature-removal-schedule.txt	2006-11-11 19:19:37.000000000 +0100
+++ linux/Documentation/feature-removal-schedule.txt	2006-11-11 19:22:37.000000000 +0100
@@ -57,6 +57,14 @@
 
 ---------------------------
 
+What:	ieee1394's *_oui sysfs attributes (CONFIG_IEEE1394_OUI_DB)
+When:	January 2007
+Files:	drivers/ieee1394/: oui.db, oui2c.sh
+Why:	big size, little value
+Who:	Stefan Richter <stefanr@s5r6.in-berlin.de>
+
+---------------------------
+
 What:	Video4Linux API 1 ioctls and video_decoder.h from Video devices.
 When:	December 2006
 Why:	V4L1 AP1 was replaced by V4L2 API. during migration from 2.4 to 2.6
Index: linux/drivers/ieee1394/Kconfig
===================================================================
--- linux.orig/drivers/ieee1394/Kconfig	2006-11-11 19:19:37.000000000 +0100
+++ linux/drivers/ieee1394/Kconfig	2006-11-11 19:19:59.000000000 +0100
@@ -36,7 +36,7 @@ config IEEE1394_VERBOSEDEBUG
 	  else says N.
 
 config IEEE1394_OUI_DB
-	bool "OUI Database built-in"
+	bool "OUI Database built-in (deprecated)"
 	depends on IEEE1394
 	help
 	  If you say Y here, then an OUI list (vendor unique ID's) will be





