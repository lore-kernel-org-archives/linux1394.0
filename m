Date: Fri, 23 Jul 2010 13:08:25 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev ABI
	v4 kernel header
In-Reply-To: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
Message-ID: <tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Corresponds to linux kernel patch "firewire: cdev: improve FW_CDEV_IOC_ALLOCATE".

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |   12 +++++++++---
 1 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index b1f12c9..3b3d66c 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -29,9 +29,10 @@
  * ABI version history is documented in linux/firewire-cdev.h.
  */
 #ifdef FW_CDEV_EVENT_REQUEST2
-#define IMPLEMENTED_CDEV_ABI_VERSION	4
+#define KERNEL_HEADER_HAS_ALLOCATE_REGION_END
+#define IMPLEMENTED_CDEV_ABI_VERSION		4
 #else
-#define IMPLEMENTED_CDEV_ABI_VERSION	2
+#define IMPLEMENTED_CDEV_ABI_VERSION		2
 #endif
 
 int
@@ -890,7 +891,9 @@ fw_arm_register(fw_handle_t handle, nodeaddr_t start,
 	request.offset = start;
 	request.length = length;
 	request.closure = ptr_to_u64(&allocation->closure);
-
+#ifdef KERNEL_HEADER_HAS_ALLOCATE_REGION_END
+	request.region_end = start + length;
+#endif
 	retval = ioctl(handle->ioctl_fd, FW_CDEV_IOC_ALLOCATE, &request);
 	if (retval < 0) {
 		free(allocation);
@@ -1384,6 +1387,9 @@ fw_start_fcp_listen(fw_handle_t handle)
 	request.offset = CSR_REGISTER_BASE + CSR_FCP_COMMAND;
 	request.length = CSR_FCP_END - CSR_FCP_COMMAND;
 	request.closure = ptr_to_u64(closure);
+#ifdef KERNEL_HEADER_HAS_ALLOCATE_REGION_END
+	request.region_end = CSR_REGISTER_BASE + CSR_FCP_END;
+#endif
 	if (ioctl(handle->ioctl_fd, FW_CDEV_IOC_ALLOCATE, &request) < 0)
 		return -1;
 
-- 
1.7.1


-- 
Stefan Richter
-=====-==-=- -=== =-===
http://arcgraph.de/sr/




