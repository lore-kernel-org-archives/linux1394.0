Date: Fri, 30 Mar 2007 19:21:05 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/2] ieee1394: nodemgr: unify some error messages
In-Reply-To: <tkrat.a6925d2b160c01df@s5r6.in-berlin.de>
Message-ID: <tkrat.1289f92c3131a59e@s5r6.in-berlin.de>
References: <tkrat.c24f659c0675d7d5@s5r6.in-berlin.de>
	<tkrat.ca2f973ffbe0b00c@s5r6.in-berlin.de>
	<tkrat.a6925d2b160c01df@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Shrinks object file size a little bit.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/nodemgr.c |   13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

Index: linux/drivers/ieee1394/nodemgr.c
===================================================================
--- linux.orig/drivers/ieee1394/nodemgr.c
+++ linux/drivers/ieee1394/nodemgr.c
@@ -580,7 +580,7 @@ static void nodemgr_create_drv_files(str
 			goto fail;
 	return;
 fail:
-	HPSB_ERR("Failed to add sysfs attribute for driver %s", driver->name);
+	HPSB_ERR("Failed to add sysfs attribute");
 }
 
 
@@ -604,8 +604,7 @@ static void nodemgr_create_ne_dev_files(
 			goto fail;
 	return;
 fail:
-	HPSB_ERR("Failed to add sysfs attribute for node %016Lx",
-		 (unsigned long long)ne->guid);
+	HPSB_ERR("Failed to add sysfs attribute");
 }
 
 
@@ -619,7 +618,7 @@ static void nodemgr_create_host_dev_file
 			goto fail;
 	return;
 fail:
-	HPSB_ERR("Failed to add sysfs attribute for host %d", host->id);
+	HPSB_ERR("Failed to add sysfs attribute");
 }
 
 
@@ -679,8 +678,7 @@ static void nodemgr_create_ud_dev_files(
 	}
 	return;
 fail:
-	HPSB_ERR("Failed to add sysfs attributes for unit %s",
-		 ud->device.bus_id);
+	HPSB_ERR("Failed to add sysfs attribute");
 }
 
 
@@ -1149,8 +1147,7 @@ static void nodemgr_process_root_directo
 					       &dev_attr_ne_vendor_name_kv);
 
 		if (error && error != -EEXIST)
-			HPSB_ERR("Failed to add sysfs attribute for node "
-				 "%016Lx", (unsigned long long)ne->guid);
+			HPSB_ERR("Failed to add sysfs attribute");
 	}
 }
 

-- 
Stefan Richter
-=====-=-=== --== ====-
http://arcgraph.de/sr/




