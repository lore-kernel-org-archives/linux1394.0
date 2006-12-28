Date: Thu, 28 Dec 2006 16:36:46 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/3, trivial] firewire: consistent ifndef blocks in header
	files
In-Reply-To: <tkrat.8152958199151299@s5r6.in-berlin.de>
Message-ID: <tkrat.a0a4fad341efb1bc@s5r6.in-berlin.de>
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Replace __fw_core_h by __fw_transaction_h to match the file name.
Add comments to the final #endif in header files.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-device-cdev.h |    2 +-
 drivers/firewire/fw-device.h      |    2 +-
 drivers/firewire/fw-topology.h    |    2 +-
 drivers/firewire/fw-transaction.h |    6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)

Index: linux/drivers/firewire/fw-device-cdev.h
===================================================================
--- linux.orig/drivers/firewire/fw-device-cdev.h
+++ linux/drivers/firewire/fw-device-cdev.h
@@ -143,4 +143,4 @@ struct fw_cdev_send_iso {
 	__s32 cycle;
 };
 
-#endif
+#endif /* __fw_cdev_h */
Index: linux/drivers/firewire/fw-device.h
===================================================================
--- linux.orig/drivers/firewire/fw-device.h
+++ linux/drivers/firewire/fw-device.h
@@ -124,4 +124,4 @@ fw_driver(struct device_driver *drv)
 
 extern struct file_operations fw_device_ops;
 
-#endif
+#endif /* __fw_device_h */
Index: linux/drivers/firewire/fw-topology.h
===================================================================
--- linux.orig/drivers/firewire/fw-topology.h
+++ linux/drivers/firewire/fw-topology.h
@@ -81,4 +81,4 @@ fw_node_put(struct fw_node *node)
 void
 fw_destroy_nodes(struct fw_card *card);
 
-#endif
+#endif /* __fw_topology_h */
Index: linux/drivers/firewire/fw-transaction.h
===================================================================
--- linux.orig/drivers/firewire/fw-transaction.h
+++ linux/drivers/firewire/fw-transaction.h
@@ -19,8 +19,8 @@
  * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
  */
 
-#ifndef __fw_core_h
-#define __fw_core_h
+#ifndef __fw_transaction_h
+#define __fw_transaction_h
 
 #include <linux/device.h>
 #include <linux/timer.h>
@@ -423,4 +423,4 @@ fw_core_handle_response(struct fw_card *
                         u32 length, u32 *payload);
 
 
-#endif /* __fw_core_h */
+#endif /* __fw_transaction_h */

-- 
Stefan Richter
-=====-=-==- ==-- ===--
http://arcgraph.de/sr/




