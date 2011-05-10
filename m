Message-ID: <4DC9614D.90802@ladisch.de>
Date: Tue, 10 May 2011 18:01:17 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH RFC 3b/3] firewire: cdev: add an ioctl to synchronize iso
	packets for DMA
References: <4DC960B2.40406@ladisch.de>
In-Reply-To: <4DC960B2.40406@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On non-coherent architectures, streaming DMA mappings work correctly
only if the dma_sync_* functions are called at the proper time.
To allow user space applications to work on those architectures, add
an ioctl for the synchronization.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-cdev.c  |   21 ++++++++++++++++++++-
 include/linux/firewire-cdev.h |   19 +++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)

--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -51,7 +51,7 @@
 /*
  * ABI version history is documented in linux/firewire-cdev.h.
  */
-#define FW_CDEV_KERNEL_VERSION			4
+#define FW_CDEV_KERNEL_VERSION			5
 #define FW_CDEV_VERSION_EVENT_REQUEST2		4
 #define FW_CDEV_VERSION_ALLOCATE_REGION_END	4
 
@@ -423,6 +423,7 @@ union ioctl_arg {
 	struct fw_cdev_send_phy_packet		send_phy_packet;
 	struct fw_cdev_receive_phy_packets	receive_phy_packets;
 	struct fw_cdev_set_iso_channels		set_iso_channels;
+	struct fw_cdev_sync_iso_buffer		sync_iso_buffer;
 };
 
 static int ioctl_get_info(struct client *client, union ioctl_arg *arg)
@@ -1116,6 +1117,23 @@ static int ioctl_queue_iso(struct client
 	return count;
 }
 
+static int ioctl_sync_iso_buffer(struct client *client, union ioctl_arg *arg)
+{
+	struct fw_cdev_sync_iso_buffer *a = &arg->sync_iso_buffer;
+	unsigned long offset, buffer_end;
+
+	offset = (unsigned long)a->data - client->vm_start;
+	buffer_end = client->buffer.page_count << PAGE_SHIFT;
+	if (offset >= buffer_end ||
+	    a->length > buffer_end ||
+	    offset + a->length > buffer_end)
+		return -EINVAL;
+
+	fw_iso_buffer_sync(&client->buffer, client->device->card, offset, a->length);
+
+	return 0;
+}
+
 static int ioctl_start_iso(struct client *client, union ioctl_arg *arg)
 {
 	struct fw_cdev_start_iso *a = &arg->start_iso;
@@ -1569,6 +1587,7 @@ static int (* const ioctl_handlers[])(st
 	[0x15] = ioctl_send_phy_packet,
 	[0x16] = ioctl_receive_phy_packets,
 	[0x17] = ioctl_set_iso_channels,
+	[0x18] = ioctl_sync_iso_buffer,
 };
 
 static int dispatch_ioctl(struct client *client,
--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -429,6 +429,9 @@ union fw_cdev_event {
 #define FW_CDEV_IOC_RECEIVE_PHY_PACKETS _IOW('#', 0x16, struct fw_cdev_receive_phy_packets)
 #define FW_CDEV_IOC_SET_ISO_CHANNELS    _IOW('#', 0x17, struct fw_cdev_set_iso_channels)
 
+/* available since kernel version 2.6.xx */
+#define FW_CDEV_IOC_SYNC_ISO_BUFFER     _IOW('#', 0x18, struct fw_cdev_sync_iso_buffer)
+
 /*
  * ABI version history
  *  1  (2.6.22)  - initial version
@@ -451,6 +454,7 @@ union fw_cdev_event {
  *               - added %FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL,
  *                 %FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL, and
  *                 %FW_CDEV_IOC_SET_ISO_CHANNELS
+ *  5  (2.6.xx)  - added %FW_CDEV_IOC_SYNC_ISO_BUFFER
  */
 #define FW_CDEV_VERSION 3 /* Meaningless; don't use this macro. */
 
@@ -1011,4 +1015,19 @@ struct fw_cdev_receive_phy_packets {
 	__u64 closure;
 };
 
+/**
+ * struct fw_cdev_sync_iso_buffer - synchronize iso payload buffer with DMA
+ * @data:	Pointer into mmap()'ed payload buffer
+ * @length:	Length of the buffer area to be synchronized, in bytes
+ *
+ * This ioctl must be called, for transmit streams, after the packets' payload
+ * has been written by the application, or, for receive streams, before the
+ * packets' payload is read by the application.  This ensures that the caching
+ * of DMA data is properly handled on non-coherent architectures.
+ */
+struct fw_cdev_sync_iso_buffer {
+	__u64 data;
+	__u64 length;
+};
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */



