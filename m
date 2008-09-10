Date: Wed, 10 Sep 2008 11:32:16 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] SEND_BROADCAST_REQUEST
Message-ID: <20080910153216.GB6358@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is simple and straightforward.  The userspace patch to use it is
similarly simple.

 drivers/firewire/fw-cdev.c    |   45 ++++++++++++++++++++++++++++++++++++++++++
 include/linux/firewire-cdev.h |    4 ++-
 2 files changed, 48 insertions(+), 1 deletion(-)

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- linux-2.6.26.firewire/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
+++ linux-send-broadcast/include/linux/firewire-cdev.h	2008-09-09 17:16:20.000000000 -0400
@@ -179,12 +179,14 @@ union fw_cdev_event {
 #define FW_CDEV_IOC_START_ISO		_IOW('#', 0x0a, struct fw_cdev_start_iso)
 #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)
 #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
+#define FW_CDEV_IOC_SEND_BROADCAST_REQUEST	_IOW('#', 0x0d, struct fw_cdev_send_request)
 
 /* FW_CDEV_VERSION History
  *
  * 1	Feb 18, 2007:  Initial version.
+ * 2	Sep 9, 2008:	Added SEND_BROADCAST_REQUEST
  */
-#define FW_CDEV_VERSION		1
+#define FW_CDEV_VERSION		2
 
 /**
  * struct fw_cdev_get_info - General purpose information ioctl
--- linux-2.6.26.firewire/drivers/firewire/fw-cdev.c	2008-09-09 11:58:16.000000000 -0400
+++ linux-send-broadcast/drivers/firewire/fw-cdev.c	2008-09-09 17:14:28.000000000 -0400
@@ -871,6 +871,50 @@ static int ioctl_get_cycle_timer(struct 
 	return 0;
 }
 
+static int
+ioctl_send_broadcast_request(struct client *client, void *buffer)
+{
+	struct fw_device *device = client->device;
+	struct fw_cdev_send_request *request = buffer;
+	struct response *response;
+
+	/* What is the biggest size we'll accept, really? */
+	if (request->length > 4096)
+		return -EINVAL;
+
+	response = kmalloc(sizeof(*response) + request->length, GFP_KERNEL);
+	if (response == NULL)
+		return -ENOMEM;
+
+	response->client = client;
+	response->response.length = request->length;
+	response->response.closure = request->closure;
+
+	if (request->data &&
+	    copy_from_user(response->response.data,
+			   u64_to_uptr(request->data), request->length)) {
+		kfree(response);
+		return -EFAULT;
+	}
+
+	response->resource.release = release_transaction;
+	add_client_resource(client, &response->resource);
+
+	fw_send_request(device->card, &response->transaction,
+			request->tcode & 0x1f,
+			LOCAL_BUS|0x3F,
+			request->generation,
+			device->max_speed,
+			request->offset,
+			response->response.data, request->length,
+			complete_transaction, response);
+
+	if (request->data)
+		return sizeof(request) + request->length;
+	else
+		return sizeof(request);
+}
+
 static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -885,6 +929,7 @@ static int (* const ioctl_handlers[])(st
 	ioctl_start_iso,
 	ioctl_stop_iso,
 	ioctl_get_cycle_timer,
+	ioctl_send_broadcast_request,
 };
 
 static int



