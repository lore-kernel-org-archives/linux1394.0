From: Ben Collins <bcollins@debian.org>
Subject: Re: Video1394 working on sparc64
Message-ID: <20030211185939.GD367@phunnypharm.org>
References: <20030211174603.GB367@phunnypharm.org>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="TB36FDmn/VVEgNH/"
Content-Disposition: inline
In-Reply-To: <20030211174603.GB367@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 11 11:01:08 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: libdc1394-devel@lists.sourceforge.net

--TB36FDmn/VVEgNH/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Here's the dc1394 patch to go along with the current trunk and
linux-2.4 branch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--TB36FDmn/VVEgNH/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="dc1394.diff"

diff -urN libdc1394-0.9.0.orig/libdc1394/dc1394_capture.c libdc1394-0.9.0/libdc1394/dc1394_capture.c
--- libdc1394-0.9.0.orig/libdc1394/dc1394_capture.c	2002-07-26 23:34:39.000000000 -0400
+++ libdc1394-0.9.0/libdc1394/dc1394_capture.c	2003-02-09 11:11:07.000000000 -0500
@@ -279,9 +279,9 @@
     vmmap.channel= channel;
 
     /* tell the video1394 system that we want to listen to the given channel */
-    if (ioctl(camera->dma_fd, VIDEO1394_LISTEN_CHANNEL, &vmmap) < 0)
+    if (ioctl(camera->dma_fd, VIDEO1394_IOC_LISTEN_CHANNEL, &vmmap) < 0)
     {
-        printf("(%s) VIDEO1394_LISTEN_CHANNEL ioctl failed!\n", __FILE__);
+        printf("(%s) VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!\n", __FILE__);
         return DC1394_FAILURE;
     }
 
@@ -295,11 +295,11 @@
     {
         vwait.buffer= i;
 
-        if (ioctl(camera->dma_fd,VIDEO1394_LISTEN_QUEUE_BUFFER,&vwait) < 0)
+        if (ioctl(camera->dma_fd,VIDEO1394_IOC_LISTEN_QUEUE_BUFFER,&vwait) < 0)
         {
-            printf("(%s) VIDEO1394_LISTEN_QUEUE_BUFFER ioctl failed!\n",
+            printf("(%s) VIDEO1394_IOC_LISTEN_QUEUE_BUFFER ioctl failed!\n",
                    __FILE__);
-            ioctl(camera->dma_fd, VIDEO1394_UNLISTEN_CHANNEL,
+            ioctl(camera->dma_fd, VIDEO1394_IOC_UNLISTEN_CHANNEL,
                   &(vwait.channel));
             return DC1394_FAILURE;
         }
@@ -320,7 +320,7 @@
     /* make sure the ring buffer was allocated */
     if (camera->dma_ring_buffer == (unsigned char*)-1) {
         printf("(%s) mmap failed!\n", __FILE__);
-        ioctl(camera->dma_fd, VIDEO1394_UNLISTEN_CHANNEL, &vmmap.channel);
+        ioctl(camera->dma_fd, VIDEO1394_IOC_UNLISTEN_CHANNEL, &vmmap.channel);
         return DC1394_FAILURE;
     }
 
@@ -332,7 +332,7 @@
 		if (camera->dma_extra_buffer == NULL)
 		{
 			printf("(%s) failed to allocate internal buffers!\n", __FILE__);
-			ioctl(camera->dma_fd, VIDEO1394_UNLISTEN_CHANNEL, &vmmap.channel);
+			ioctl(camera->dma_fd, VIDEO1394_IOC_UNLISTEN_CHANNEL, &vmmap.channel);
 			munmap((void*)camera->dma_ring_buffer,camera->dma_buffer_size);
 			return DC1394_FAILURE;
 		}
@@ -569,7 +569,7 @@
                           dc1394_cameracapture *camera) 
 {
     //dc1394_stop_iso_transmission(handle,camera->node);
-    //ioctl(_dc1394_dma_fd,VIDEO1394_UNLISTEN_CHANNEL, &(camera->channel));
+    //ioctl(_dc1394_dma_fd,VIDEO1394_IOC_UNLISTEN_CHANNEL, &(camera->channel));
 
     if (camera->dma_ring_buffer)
     {
@@ -606,7 +606,7 @@
 dc1394_dma_unlisten(raw1394handle_t handle, dc1394_cameracapture *camera)
 {
 
-    if (ioctl(camera->dma_fd, VIDEO1394_UNLISTEN_CHANNEL, &(camera->channel))
+    if (ioctl(camera->dma_fd, VIDEO1394_IOC_UNLISTEN_CHANNEL, &(camera->channel))
         < 0)
     {
         return DC1394_FAILURE;
@@ -656,9 +656,9 @@
 			vwait.channel = cams[i].channel;
 			vwait.buffer = cb;
 
-			if (ioctl(cams[i].dma_fd, VIDEO1394_LISTEN_WAIT_BUFFER, &vwait) != 0) 
+			if (ioctl(cams[i].dma_fd, VIDEO1394_IOC_LISTEN_WAIT_BUFFER, &vwait) != 0) 
 			{
-				printf("(%s) VIDEO1394_LISTEN_WAIT_BUFFER ioctl failed!\n",
+				printf("(%s) VIDEO1394_IOC_LISTEN_WAIT_BUFFER ioctl failed!\n",
 					   __FILE__);
 				cams[i].dma_last_buffer++;
 				return DC1394_FAILURE;
@@ -692,9 +692,9 @@
 				for (j = 0; j < extra_buf; j++)
 				{
 					vwait.buffer = (cb + j) % cams[i].num_dma_buffers;
-					if (ioctl(cams[i].dma_fd, VIDEO1394_LISTEN_QUEUE_BUFFER, &vwait) < 0) 
+					if (ioctl(cams[i].dma_fd, VIDEO1394_IOC_LISTEN_QUEUE_BUFFER, &vwait) < 0) 
 					{
-						printf("(%s) VIDEO1394_LISTEN_QUEUE_BUFFER failed in "
+						printf("(%s) VIDEO1394_IOC_LISTEN_QUEUE_BUFFER failed in "
 							   "multi capture!\n", __FILE__);
 						return DC1394_FAILURE;
 					}
@@ -737,9 +737,9 @@
     vwait.channel= camera->channel;
     vwait.buffer= camera->dma_last_buffer;
 
-    if (ioctl(camera->dma_fd, VIDEO1394_LISTEN_QUEUE_BUFFER, &vwait) < 0) 
+    if (ioctl(camera->dma_fd, VIDEO1394_IOC_LISTEN_QUEUE_BUFFER, &vwait) < 0) 
     {
-        printf("(%s) VIDEO1394_LISTEN_QUEUE_BUFFER failed in "
+        printf("(%s) VIDEO1394_IOC_LISTEN_QUEUE_BUFFER failed in "
                "done with buffer!\n", __FILE__);
         return DC1394_FAILURE;
     }
diff -urN libdc1394-0.9.0.orig/libdc1394/ieee1394-ioctl.h libdc1394-0.9.0/libdc1394/ieee1394-ioctl.h
--- libdc1394-0.9.0.orig/libdc1394/ieee1394-ioctl.h	1969-12-31 19:00:00.000000000 -0500
+++ libdc1394-0.9.0/libdc1394/ieee1394-ioctl.h	2003-02-09 10:04:03.000000000 -0500
@@ -0,0 +1,71 @@
+/* Base file for all ieee1394 ioctl's. Linux-1394 has allocated base '#'
+ * with a range of 0x00-0x3f. */
+
+#ifndef __IEEE1394_IOCTL_H
+#define __IEEE1394_IOCTL_H
+
+#include <asm/ioctl.h>
+#include <asm/types.h>
+
+
+/* AMDTP Gets 6 */
+#define AMDTP_IOC_CHANNEL	_IOW('#', 0x00, struct amdtp_ioctl)
+#define AMDTP_IOC_PLUG		_IOW('#', 0x01, struct amdtp_ioctl)
+#define AMDTP_IOC_PING		_IOW('#', 0x02, struct amdtp_ioctl)
+#define AMDTP_IOC_ZAP		_IO ('#', 0x03)
+
+
+/* DV1394 Gets 10 */
+
+/* Get the driver ready to transmit video.  pass a struct dv1394_init* as
+ * the parameter (see below), or NULL to get default parameters */
+#define DV1394_IOC_INIT			_IOW('#', 0x06, struct dv1394_init)
+
+/* Stop transmitting video and free the ringbuffer */
+#define DV1394_IOC_SHUTDOWN		_IO ('#', 0x07)
+
+/* Submit N new frames to be transmitted, where the index of the first new
+ * frame is first_clear_buffer, and the index of the last new frame is
+ * (first_clear_buffer + N) % n_frames */
+#define DV1394_IOC_SUBMIT_FRAMES	_IO ('#', 0x08)
+
+/* Block until N buffers are clear (pass N as the parameter) Because we
+ * re-transmit the last frame on underrun, there will at most be n_frames
+ * - 1 clear frames at any time */
+#define DV1394_IOC_WAIT_FRAMES		_IO ('#', 0x09)
+
+/* Capture new frames that have been received, where the index of the
+ * first new frame is first_clear_buffer, and the index of the last new
+ * frame is (first_clear_buffer + N) % n_frames */
+#define DV1394_IOC_RECEIVE_FRAMES	_IO ('#', 0x0a)
+
+/* Tell card to start receiving DMA */
+#define DV1394_IOC_START_RECEIVE	_IO ('#', 0x0b)
+
+/* Pass a struct dv1394_status* as the parameter */
+#define DV1394_IOC_GET_STATUS		_IOR('#', 0x0c, struct dv1394_status)
+
+
+/* Video1394 Gets 10 */
+
+#define VIDEO1394_IOC_LISTEN_CHANNEL		\
+	_IOWR('#', 0x10, struct video1394_mmap)
+#define VIDEO1394_IOC_UNLISTEN_CHANNEL		\
+	_IOW ('#', 0x11, int)
+#define VIDEO1394_IOC_LISTEN_QUEUE_BUFFER	\
+	_IOW ('#', 0x12, struct video1394_wait)
+#define VIDEO1394_IOC_LISTEN_WAIT_BUFFER	\
+	_IOWR('#', 0x13, struct video1394_wait)
+#define VIDEO1394_IOC_TALK_CHANNEL		\
+	_IOWR('#', 0x14, struct video1394_mmap)
+#define VIDEO1394_IOC_UNTALK_CHANNEL		\
+	_IOW ('#', 0x15, int)
+#define VIDEO1394_IOC_TALK_QUEUE_BUFFER 	\
+	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
+		sizeof (struct video1394_queue_variable))
+#define VIDEO1394_IOC_TALK_WAIT_BUFFER		\
+	_IOW ('#', 0x17, struct video1394_wait)
+#define VIDEO1394_IOC_LISTEN_POLL_BUFFER	\
+	_IOWR('#', 0x18, struct video1394_wait)
+
+#endif /* __IEEE1394_IOCTL_H */
diff -urN libdc1394-0.9.0.orig/libdc1394/kernel-video1394.h libdc1394-0.9.0/libdc1394/kernel-video1394.h
--- libdc1394-0.9.0.orig/libdc1394/kernel-video1394.h	2002-03-26 00:47:57.000000000 -0500
+++ libdc1394-0.9.0/libdc1394/kernel-video1394.h	2003-02-09 10:03:58.000000000 -0500
@@ -21,7 +21,7 @@
 #ifndef _VIDEO_1394_H
 #define _VIDEO_1394_H
 
-#include <sys/time.h>
+#include "ieee1394-ioctl.h"
 
 #define VIDEO1394_DRIVER_NAME "video1394"
 
@@ -33,18 +33,6 @@
 	VIDEO1394_BUFFER_READY
 };
 
-enum {
-	VIDEO1394_LISTEN_CHANNEL = 0,
-	VIDEO1394_UNLISTEN_CHANNEL,
-	VIDEO1394_LISTEN_QUEUE_BUFFER,
-	VIDEO1394_LISTEN_WAIT_BUFFER,  // wait until buffer is ready
-	VIDEO1394_TALK_CHANNEL,
-	VIDEO1394_UNTALK_CHANNEL,
-	VIDEO1394_TALK_QUEUE_BUFFER,
-	VIDEO1394_TALK_WAIT_BUFFER,
-	VIDEO1394_LISTEN_POLL_BUFFER   // return immediately with -EINTR if not ready
-};
-
 #define VIDEO1394_SYNC_FRAMES          0x00000001
 #define VIDEO1394_INCLUDE_ISO_HEADERS  0x00000002
 #define VIDEO1394_VARIABLE_PACKET_SIZE 0x00000004

--TB36FDmn/VVEgNH/--



