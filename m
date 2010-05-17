Message-ID: <4BF10F53.5060707@ladisch.de>
Date: Mon, 17 May 2010 11:41:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 1/3] firewire: cdev: allow destroying the iso context
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Add an ioctl to allow freeing the iso context even before the device
file is closed.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 include/linux/firewire-cdev.h |    9 ++++++---
 drivers/firewire/core-cdev.c  |   15 +++++++++++++++
 2 files changed, 21 insertions(+), 3 deletions(-)

--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -256,6 +256,9 @@ union fw_cdev_event {
 /* available since kernel version 2.6.34 */
 #define FW_CDEV_IOC_GET_CYCLE_TIMER2   _IOWR('#', 0x14, struct fw_cdev_get_cycle_timer2)
 
+/* available since kernel version TBD */
+#define FW_CDEV_IOC_DESTROY_ISO_CONTEXT _IOW('#', 0x15, struct fw_cdev_deallocate)
+
 /*
  * FW_CDEV_VERSION History
  *  1  (2.6.22)  - initial version
@@ -364,9 +367,9 @@ struct fw_cdev_allocate {
 };
 
 /**
- * struct fw_cdev_deallocate - Free a CSR address range or isochronous resource
- * @handle:	Handle to the address range or iso resource, as returned by the
- *		kernel when the range or resource was allocated
+ * struct fw_cdev_deallocate - Free an allocated object
+ * @handle:	Handle to the address range, iso resource, or iso context, as
+ *		returned by the kernel when the object was allocated.
  */
 struct fw_cdev_deallocate {
 	__u32 handle;
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -900,6 +900,20 @@ static int ioctl_create_iso_context(stru
 	return 0;
 }
 
+static int ioctl_destroy_iso_context(struct client *client,
+				     union ioctl_arg *arg)
+{
+	struct fw_cdev_deallocate *a = &arg->deallocate;
+
+	if (a->handle != 0 || !client->iso_context)
+		return -EINVAL;
+
+	fw_iso_context_destroy(client->iso_context);
+	client->iso_context = NULL;
+
+	return 0;
+}
+
 /* Macros for decoding the iso packet control header. */
 #define GET_PAYLOAD_LENGTH(v)	((v) & 0xffff)
 #define GET_INTERRUPT(v)	(((v) >> 16) & 0x01)
@@ -1345,6 +1359,7 @@ static int (* const ioctl_handlers[])(st
 	ioctl_send_broadcast_request,
 	ioctl_send_stream_packet,
 	ioctl_get_cycle_timer2,
+	ioctl_destroy_iso_context,
 };
 
 static int dispatch_ioctl(struct client *client,



