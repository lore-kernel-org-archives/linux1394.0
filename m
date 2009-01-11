Date: Sun, 11 Jan 2009 22:44:11 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 1/3] Use new broadcast request ioctl
In-Reply-To: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
Message-ID: <tkrat.cfca1f63d711b572@s5r6.in-berlin.de>
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

This implements broadcast transactions on juju.
(Broadcast transactions are write transactions to PHY ID 63,
not to be confused with isochronous or asynchronous streams.)

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Can be tested with the following command in firecontrol:
w . 63 0xfffff0001000 4 0xdeadbeef

 src/fw.c |   17 +++++++++++++++--
 1 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index ba3a807..f06345d 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -944,7 +944,17 @@ send_request(fw_handle_t handle, int tcode,
 {
 	struct fw_cdev_send_request *request;
 	struct request_closure *closure;
-	int i;
+	int ioctl_nr = FW_CDEV_IOC_SEND_REQUEST;
+	int fd, i;
+
+#ifdef FW_CDEV_IOC_SEND_BROADCAST_REQUEST /* added in kernel 2.6.30 */
+	if (node == 0xffff) {
+		ioctl_nr = FW_CDEV_IOC_SEND_BROADCAST_REQUEST;
+		fd = handle->ioctl_fd;
+	}
+#endif
+	if (ioctl_nr != FW_CDEV_IOC_SEND_REQUEST)
+		goto node_id_ok;
 
 	if (node > handle->reset.root_node_id) {
 		handle->err = -RCODE_NO_ACK;
@@ -964,6 +974,9 @@ send_request(fw_handle_t handle, int tcode,
 		errno = fw_errcode_to_errno(handle->err);
 		return -1;
 	}
+	fd = handle->devices[i].fd;
+
+node_id_ok:
 
 	closure = malloc(sizeof *closure);
 	if (closure == NULL) {
@@ -984,7 +997,7 @@ send_request(fw_handle_t handle, int tcode,
 	request->closure = ptr_to_u64(closure);
 	request->data = ptr_to_u64(in);
 
-	return ioctl(handle->devices[i].fd, FW_CDEV_IOC_SEND_REQUEST, request);
+	return ioctl(fd, ioctl_nr, request);
 }
 
 int
-- 
1.6.0.6


-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/




