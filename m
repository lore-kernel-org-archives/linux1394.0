Date: Sat, 18 Oct 2008 01:22:17 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [libraw1394 PATCH 04/10] Make sure that we have the right types.
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
Message-ID: <tkrat.bba190a8978e18d6@s5r6.in-berlin.de>
References: <20080930210532.GA13543@hovland.org>
	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Erik Hovland <erik@hovland.org>

From: Erik Hovland <erik@hovland.org>
Date: Tue, 30 Sep 2008 14:05:32 -0700

When an unsigned type is assigned a signed value, the
negatived value is never seen.

Signed-off-by: Erik Hovland <erik@hovland.org>
---
 src/fw-iso.c |    7 ++++---
 src/fw.c     |    8 ++++----
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 7fb0858..122ff1c 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -260,6 +260,7 @@ int fw_iso_xmit_write(raw1394handle_t handle, unsigned char *data,
 	struct fw_cdev_queue_iso queue_iso;
 	struct fw_cdev_start_iso start_iso;
 	struct fw_cdev_iso_packet *p;
+	int retval;
 
 	if (len > fwhandle->iso.max_packet_size) {
 		errno = EINVAL;
@@ -284,10 +285,10 @@ int fw_iso_xmit_write(raw1394handle_t handle, unsigned char *data,
 		start_iso.cycle  = fwhandle->iso.start_on_cycle;
 		start_iso.handle = 0;
 
-		len = ioctl(fwhandle->iso.fd,
+		retval = ioctl(fwhandle->iso.fd,
 			       FW_CDEV_IOC_START_ISO, &start_iso);
-		if (len < 0)
-			return len;
+		if (retval < 0)
+			return retval;
 	}
 
 	return 0;
diff --git a/src/fw.c b/src/fw.c
index b834b1b..37e8ea3 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1180,14 +1180,14 @@ fw_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
 	     quadlet_t *result)
 {
 	quadlet_t buffer[2];
-	size_t length;
+	ssize_t length;
 
 	length = setup_lock(extcode, data, arg, buffer);
 	if (length < 0)
 		return length;
 
 	return send_request_sync(handle, 16 + extcode, node, addr,
-				 length, buffer, result);
+				 (size_t) length, buffer, result);
 }
 
 int
@@ -1196,14 +1196,14 @@ fw_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
 	       octlet_t *result)
 {
 	octlet_t buffer[2];
-	size_t length;
+	ssize_t length;
 
 	length = setup_lock64(extcode, data, arg, buffer);
 	if (length < 0)
 		return length;
 
 	return send_request_sync(handle, 16 + extcode, node, addr,
-				 length, buffer, result);
+				 (size_t) length, buffer, result);
 }
 
 int
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




