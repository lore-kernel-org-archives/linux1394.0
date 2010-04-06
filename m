Message-ID: <4BBAD1BC.2070100@ladisch.de>
Date: Tue, 06 Apr 2010 08:16:28 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH] firewire: cdev: check ioctl command fields
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Check that the ioctl command fields have exactly those values that we
expect.  This protects not only against unintentional wrong buffer sizes
but also against attempts to read from the kernel stack.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>

--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1322,28 +1322,31 @@ static int ioctl_send_stream_packet(stru
 	return init_request(client, &request, dest, a->speed);
 }
 
-static int (* const ioctl_handlers[])(struct client *, union ioctl_arg *) = {
-	ioctl_get_info,
-	ioctl_send_request,
-	ioctl_allocate,
-	ioctl_deallocate,
-	ioctl_send_response,
-	ioctl_initiate_bus_reset,
-	ioctl_add_descriptor,
-	ioctl_remove_descriptor,
-	ioctl_create_iso_context,
-	ioctl_queue_iso,
-	ioctl_start_iso,
-	ioctl_stop_iso,
-	ioctl_get_cycle_timer,
-	ioctl_allocate_iso_resource,
-	ioctl_deallocate_iso_resource,
-	ioctl_allocate_iso_resource_once,
-	ioctl_deallocate_iso_resource_once,
-	ioctl_get_speed,
-	ioctl_send_broadcast_request,
-	ioctl_send_stream_packet,
-	ioctl_get_cycle_timer2,
+static const struct {
+	int (*handler)(struct client *, union ioctl_arg *);
+	unsigned int cmd;
+} ioctl_list[] = {
+	{ ioctl_get_info, 		FW_CDEV_IOC_GET_INFO },
+	{ ioctl_send_request,		FW_CDEV_IOC_SEND_REQUEST },
+	{ ioctl_allocate,		FW_CDEV_IOC_ALLOCATE },
+	{ ioctl_deallocate,		FW_CDEV_IOC_DEALLOCATE },
+	{ ioctl_send_response,		FW_CDEV_IOC_SEND_RESPONSE },
+	{ ioctl_initiate_bus_reset,	FW_CDEV_IOC_INITIATE_BUS_RESET },
+	{ ioctl_add_descriptor,		FW_CDEV_IOC_ADD_DESCRIPTOR },
+	{ ioctl_remove_descriptor,	FW_CDEV_IOC_REMOVE_DESCRIPTOR },
+	{ ioctl_create_iso_context,	FW_CDEV_IOC_CREATE_ISO_CONTEXT },
+	{ ioctl_queue_iso,		FW_CDEV_IOC_QUEUE_ISO },
+	{ ioctl_start_iso,		FW_CDEV_IOC_START_ISO },
+	{ ioctl_stop_iso,		FW_CDEV_IOC_STOP_ISO },
+	{ ioctl_get_cycle_timer,	FW_CDEV_IOC_GET_CYCLE_TIMER },
+	{ ioctl_allocate_iso_resource,	FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE },
+	{ ioctl_deallocate_iso_resource,FW_CDEV_IOC_DEALLOCATE_ISO_RESOURCE },
+	{ ioctl_allocate_iso_resource_once, FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE },
+	{ ioctl_deallocate_iso_resource_once, FW_CDEV_IOC_DEALLOCATE_ISO_RESOURCE_ONCE },
+	{ ioctl_get_speed,		FW_CDEV_IOC_GET_SPEED },
+	{ ioctl_send_broadcast_request,	FW_CDEV_IOC_SEND_BROADCAST_REQUEST },
+	{ ioctl_send_stream_packet,	FW_CDEV_IOC_SEND_STREAM_PACKET },
+	{ ioctl_get_cycle_timer2,	FW_CDEV_IOC_GET_CYCLE_TIMER2 },
 };
 
 static int dispatch_ioctl(struct client *client,
@@ -1355,8 +1358,8 @@ static int dispatch_ioctl(struct client 
 	if (fw_device_is_shutdown(client->device))
 		return -ENODEV;
 
-	if (_IOC_TYPE(cmd) != '#' ||
-	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers))
+	if (_IOC_NR(cmd) >= ARRAY_SIZE(ioctl_list) ||
+	    ioctl_list[_IOC_NR(cmd)].cmd != cmd)
 		return -EINVAL;
 
 	if (_IOC_DIR(cmd) & _IOC_WRITE) {
@@ -1365,7 +1368,7 @@ static int dispatch_ioctl(struct client 
 			return -EFAULT;
 	}
 
-	ret = ioctl_handlers[_IOC_NR(cmd)](client, &buffer);
+	ret = ioctl_list[_IOC_NR(cmd)].handler(client, &buffer);
 	if (ret < 0)
 		return ret;
 



