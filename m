Message-ID: <4B274386.9090700@ladisch.de>
Date: Tue, 15 Dec 2009 09:06:30 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH,RFC 4/4] firewire: cdev: use source filter in allocate ioctl
References: <4B274305.905@ladisch.de>
In-Reply-To: <4B274305.905@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This changes the implementation of FW_CDEV_IOC_ALLOCATE to restrict the
allocated address handler to requests from the device file's node if
that device file represents a non-local node.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
Do we need to increase FW_CDEV_VERSION?

 drivers/firewire/core-cdev.c  |    2 +-
 include/linux/firewire-cdev.h |    4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

--- linux-2.6/drivers/firewire/core-cdev.c
+++ linux-2.6/drivers/firewire/core-cdev.c
@@ -666,7 +666,7 @@ static int ioctl_allocate(struct client 
 	r->handler.length = request->length;
 	r->handler.address_callback = handle_request;
 	r->handler.callback_data = r;
-	r->handler.source = NULL;
+	r->handler.source = client->device->is_local ? NULL : client->device;
 	r->closure = request->closure;
 	r->client = client;
 
--- linux-2.6/include/linux/firewire-cdev.h
+++ linux-2.6/include/linux/firewire-cdev.h
@@ -340,6 +340,10 @@ struct fw_cdev_send_response {
  * The @closure field is passed back to userspace in the response event.
  * The @handle field is an out parameter, returning a handle to the allocated
  * range to be used for later deallocation of the range.
+ *
+ * When used on a device file that represents a local node, all requests sent
+ * from any node are reported; otherwise, this allocation handles only requests
+ * from the device file's node.
  */
 struct fw_cdev_allocate {
 	__u64 offset;



