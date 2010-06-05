Date: Sat, 5 Jun 2010 17:11:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 3/7] Fix raw1394_iso_stop on the new firewire
	backend.
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.a5ecd6e9b0d64a54@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

The argument to FW_CDEV_IOC_STOP_ISO was missing.

Also, call the context stop before the I/O buffer is unmapped if raw1394_iso_shutdown is
called without prior raw1394_iso_stop.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/fw-iso.c |    7 ++++---
 src/iso.c    |   10 +++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 5aac9fe..ad00807 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -588,7 +588,7 @@ void fw_iso_stop(fw_handle_t handle)
 	struct fw_cdev_stop_iso stop_iso;
 
 	stop_iso.handle = 0;
-	ioctl(handle->iso.fd, FW_CDEV_IOC_STOP_ISO);
+	ioctl(handle->iso.fd, FW_CDEV_IOC_STOP_ISO, &stop_iso);
 
 	handle->iso.head = handle->iso.buffer;
 	handle->iso.tail = handle->iso.buffer;
@@ -601,10 +601,11 @@ void fw_iso_stop(fw_handle_t handle)
 
 void fw_iso_shutdown(fw_handle_t handle)
 {
-	munmap(handle->iso.buffer,
-	       handle->iso.buf_packets * handle->iso.max_packet_size);
 	if (handle->iso.state != ISO_STOPPED)
 		fw_iso_stop(handle);
+
+	munmap(handle->iso.buffer,
+	       handle->iso.buf_packets * handle->iso.max_packet_size);
 	close(handle->iso.fd);
 	free(handle->iso.packets);
 	handle->iso.packets = NULL;
diff --git a/src/iso.c b/src/iso.c
index 9b62ac1..56635f9 100644
--- a/src/iso.c
+++ b/src/iso.c
@@ -414,16 +414,16 @@ void ieee1394_iso_stop(ieee1394handle_t handle)
 
 void ieee1394_iso_shutdown(ieee1394handle_t handle)
 {
-	if(handle->iso_buffer) {
-		munmap(handle->iso_buffer, handle->iso_status.config.data_buf_size);
-		handle->iso_buffer = NULL;
-	}
-	
 	if(handle->iso_mode != ISO_INACTIVE) {
 		ieee1394_iso_stop(handle);
 		ioctl(handle->fd, RAW1394_IOC_ISO_SHUTDOWN, 0);
 	}
 
+	if(handle->iso_buffer) {
+		munmap(handle->iso_buffer, handle->iso_status.config.data_buf_size);
+		handle->iso_buffer = NULL;
+	}
+	
 	if(handle->iso_packet_infos) {
 #if _POSIX_MEMLOCK > 0
 		munlock(handle->iso_packet_infos,
-- 
1.6.4.4


-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




