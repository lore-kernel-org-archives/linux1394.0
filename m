Date: Thu, 15 May 2008 18:04:57 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] try #1: prevent userspace from accessing shut down devices
Message-ID: <20080515220457.GA3582@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I recently discovered that if userspace ignores the POLLERR bit from
poll(), and only attempts to read() the device when POLLIN is set, it
can still make ioctl() calls on a device that has been removed from
the system.  The node_id and generation returned by GET_INFO will be
garbage, but INITIATE_BUS_RESET will cause a bus reset, and
GET_CYCLE_TIMER will return data.  And if you guess the correct
generation to use, you can send requests to a different device on the
bus, and get responses back.  Some people might consider that bad.

Anyway, here's a quick patch against vanilla 2.6.25.  It prevents open
ioctl, compat_ioctl, and mmap against shutdown devices.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>


--- linux-2.6.25/drivers/firewire/fw-cdev.c.orig	2008-05-15 17:46:26.000000000 -0400
+++ linux-2.6.25/drivers/firewire/fw-cdev.c	2008-05-15 17:49:17.000000000 -0400
@@ -113,6 +113,8 @@ static int fw_device_op_open(struct inod
 	if (device == NULL)
 		return -ENODEV;
 
+	if (fw_device_is_shutdown(device))
+		return -ENXIO;
 	client = kzalloc(sizeof(*client), GFP_KERNEL);
 	if (client == NULL) {
 		fw_device_put(device);
@@ -894,6 +896,8 @@ fw_device_op_ioctl(struct file *file,
 {
 	struct client *client = file->private_data;
 
+	if (fw_device_is_shutdown(client->device))
+		return -ENXIO;
 	return dispatch_ioctl(client, cmd, (void __user *) arg);
 }
 
@@ -904,6 +908,8 @@ fw_device_op_compat_ioctl(struct file *f
 {
 	struct client *client = file->private_data;
 
+	if (fw_device_is_shutdown(client->device))
+		return -ENXIO;
 	return dispatch_ioctl(client, cmd, compat_ptr(arg));
 }
 #endif
@@ -915,6 +921,8 @@ static int fw_device_op_mmap(struct file
 	unsigned long size;
 	int page_count, retval;
 
+	if (fw_device_is_shutdown(client->device))
+		return -ENXIO;
 	/* FIXME: We could support multiple buffers, but we don't. */
 	if (client->buffer.pages != NULL)
 		return -EBUSY;



