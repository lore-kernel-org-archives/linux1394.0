Date: Sat, 30 May 2009 15:01:11 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 2/3] Fix memory leaks with async requests on
	firewire-core
In-Reply-To: <tkrat.4c8936b0194894f8@s5r6.in-berlin.de>
Message-ID: <tkrat.0081b874571ce231@s5r6.in-berlin.de>
References: <tkrat.4c8936b0194894f8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Each request allocated a struct request_closure which was never freed.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw.c |   13 ++++++++++---
 1 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index 4df9ca4..fc4908e 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -249,6 +249,7 @@ handle_device_event(raw1394handle_t handle,
 	struct device *device = (struct device *) ec;
 	struct address_closure *ac;
 	struct request_closure *rc;
+	unsigned long tag;
 	raw1394_errcode_t errcode;
 	int len, phy_id;
 	int i;
@@ -287,8 +288,10 @@ handle_device_event(raw1394handle_t handle,
 			memcpy(rc->data, u->response.data, rc->length);
 
 		errcode = fw_to_raw1394_errcode(u->response.rcode);
+		tag = rc->tag;
+		free(rc);
 
-		return fwhandle->tag_handler(handle, rc->tag, errcode);
+		return fwhandle->tag_handler(handle, tag, errcode);
 
 	case FW_CDEV_EVENT_REQUEST:
 		ac = u64_to_ptr(u->request.closure);
@@ -944,7 +947,7 @@ send_request(fw_handle_t handle, int tcode,
 	struct fw_cdev_send_request *request;
 	struct request_closure *closure;
 	int ioctl_nr = FW_CDEV_IOC_SEND_REQUEST;
-	int fd, i;
+	int fd, i, retval;
 
 #ifdef FW_CDEV_IOC_SEND_STREAM_PACKET /* added in kernel 2.6.30 */
 	if (tcode == TCODE_STREAM_DATA) {
@@ -1024,7 +1027,11 @@ node_id_ok:
 	}
 #endif
 
-	return ioctl(fd, ioctl_nr, request);
+	retval = ioctl(fd, ioctl_nr, request);
+	if (retval < 0)
+		free(closure);
+
+	return retval;
 }
 
 int
-- 
1.6.0.6


-- 
Stefan Richter
-=====-==--= -=-= ====-
http://arcgraph.de/sr/




