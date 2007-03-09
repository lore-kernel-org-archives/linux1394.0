Date: Fri, 09 Mar 2007 12:57:01 -0500
Message-Id: <m38xe6wb9u.fsf@dinky.bitplanet.net>
From: "Kristian =?utf-8?Q?H=C3=B8gsberg?=" <krh@redhat.com>
Subject: libdc1394 on juju
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net

Hi,

Here's a first attempt at getting libdc1394 working on the new stack.
It's a patch against libdc1394 SVN head, i.e. the upcoming 2.0 version
of the library.  libdc1394 uses the header-stripping feature of the
video1394 driver and for that reason we haven't been able to port it
away from video1394.  The new rawiso interface doesn't support this,
and this is the main reason video1394 is still around.

However, the new stack lets you specify how many header quadlets to
strip from each packet, and places these headers in a separate buffer.
With this, it's possible to move libdc1394 to the new stack, while
keeping the zero-copy DMA feature.  The patch below let's me use
coriander with my iSight (coriander needs libraw1394, so that requires
my juju patch for libraw1394).  Here a screenshot:

  http://people.freedesktop.org/~krh/juju-screenshot.png

There's still a couple of things to do:

 - isochronous resource management, need to allocate channel and
   bandwidth;

 - the get cycle timer API that was recently added to the old stack;

 - the patch uses the raw ioctl interface, I want to rewrite that to
   use libjuju, once I get that done.

But for now it's basically usable, and I thought I'd share the patch.

cheers,
Kristian

Index: configure.in
===================================================================
--- configure.in	(revision 391)
+++ configure.in	(working copy)
@@ -13,7 +13,13 @@
 
 AC_CHECK_LIB(m, pow, [ LIBS="-lm $LIBS" ], [])
 
-case "$host" in
+AC_ARG_WITH(juju-dir,[  --with-juju-dir=<dir>  Path to juju include files])
+if ! test -z "$with_juju_dir" ; then
+   JUJU_DIR="$with_juju_dir"
+   dc1394platform=juju
+   AC_SUBST(JUJU_DIR)
+else
+  case "$host" in
   *-*-linux*)
     # Check for the new version of libraw1394 first since they might have both
     # installed and we want to use the newest version
@@ -28,7 +34,8 @@
        [AC_MSG_ERROR(IOKitLib not found.)])
     dc1394platform=macosx
     ;;
-esac
+  esac
+fi
 AM_CONDITIONAL(USE_LINUX, test x$raw1394 = xtrue)
 AM_CONDITIONAL(USE_MACOSX, test x$iokit = xtrue)
 AC_SUBST(dc1394platform)
@@ -81,6 +88,7 @@
     libdc1394-2.pc \
     dc1394/Makefile \
     dc1394/linux/Makefile \
+    dc1394/juju/Makefile \
     dc1394/macosx/Makefile \
     dc1394/vendor/Makefile \
     examples/Makefile \
Index: dc1394/juju/control.c
===================================================================
--- dc1394/juju/control.c	(revision 0)
+++ dc1394/juju/control.c	(revision 0)
@@ -0,0 +1,319 @@
+/*
+ * Juju backend for dc1394
+ * Copyright (C) 2007 Kristian Hoegsberg <krh@bitplanet.net>
+ *
+ * This library is free software; you can redistribute it and/or
+ * modify it under the terms of the GNU Lesser General Public
+ * License as published by the Free Software Foundation; either
+ * version 2.1 of the License, or (at your option) any later version.
+ *
+ * This library is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ * Lesser General Public License for more details.
+ *
+ * You should have received a copy of the GNU Lesser General Public
+ * License along with this library; if not, write to the Free Software
+ * Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+ */
+#include <dirent.h>
+#include <stdio.h>
+#include "config.h"
+#include <fcntl.h>
+#include <sys/ioctl.h>
+#include "internal.h"
+#include "register.h"
+#include "offsets.h"
+#include "juju/juju.h"
+#include "utils.h"
+
+#define ptr_to_u64(p) ((__u64)(unsigned long)(p))
+#define u64_to_ptr(p) ((void *)(unsigned long)(p))
+
+dc1394camera_t*
+dc1394_new_camera_platform (uint32_t port, uint16_t node)
+{
+  dc1394camera_juju_t *craw;
+
+  craw = (dc1394camera_juju_t *) malloc(sizeof *craw);
+  if (craw == NULL)
+    return NULL;
+
+  memset (craw, 0, sizeof (*craw));
+
+  return &craw->camera;
+}
+
+void
+dc1394_free_camera_platform (dc1394camera_t *camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+
+  if (craw == NULL)
+    return;
+
+  free(craw->filename);
+  close(craw->fd);
+  free(craw);
+}
+
+dc1394error_t
+dc1394_print_camera_info_platform (dc1394camera_t *camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+
+  printf("------ Camera platform-specific information ------\n");
+  printf("Device filename                   :     %s\n", craw->filename);
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_find_cameras_platform(dc1394camera_t ***cameras_ptr,
+			     uint32_t* numCameras)
+{
+  dc1394camera_t **cameras;
+  DIR *dir;
+  struct dirent *de;
+  char filename[32];
+  struct fw_cdev_get_info get_info;
+  struct fw_cdev_event_bus_reset reset;
+  int fd;
+  int numCam;
+  uint32_t allocated_size;
+
+  allocated_size = 64; // initial allocation, will be reallocated if necessary
+  cameras = (dc1394camera_t**) malloc(allocated_size * sizeof(*cameras));
+  if (!cameras)
+    return DC1394_MEMORY_ALLOCATION_FAILURE;
+  numCam = 0;
+
+  dir = opendir("/dev");
+  if (dir == NULL) {
+    fprintf(stderr, "opendir: %m\n");
+    return DC1394_FAILURE;
+  }
+
+  while (de = readdir(dir), de != NULL) {
+    dc1394camera_juju_t *craw;
+    dc1394camera_t *camera;
+    uint32_t err;
+
+    camera = dc1394_new_camera (0, 0);
+    if (!camera)
+      continue;
+    craw = (dc1394camera_juju_t *) camera;
+
+    if (strncmp(de->d_name, "fw", 2) != 0)
+      continue;
+
+    snprintf(filename, sizeof filename, "/dev/%s", de->d_name);
+    fd = open(filename, O_RDWR);
+    if (fd < 0) {
+      fprintf(stderr, "could not open %s: %m\n", filename);
+      continue;
+    }
+
+    get_info.version = FW_CDEV_VERSION;
+    get_info.rom = ptr_to_u64(&craw->config_rom);
+    get_info.rom_length = sizeof craw->config_rom;
+    get_info.bus_reset = ptr_to_u64(&reset);
+    if (ioctl(fd, FW_CDEV_IOC_GET_INFO, &get_info) < 0) {
+      fprintf(stderr, "GET_CONFIG_ROM failed for %s: %m\n", filename);
+      continue;
+    }
+
+    craw->async.generation = reset.generation;
+    craw->filename = strdup(filename);
+    craw->fd = fd;
+    err = dc1394_update_camera_info(camera);
+    if (err != DC1394_SUCCESS) {
+      dc1394_free_camera (camera);
+      continue;
+    }
+
+    if (numCam >= allocated_size) {
+      dc1394camera_t **newcam;
+      allocated_size *= 2;
+      newcam = realloc(cameras, allocated_size * sizeof(*newcam));
+      if (newcam ==NULL)
+	continue;
+      cameras = newcam;
+    }
+
+    cameras[numCam++] = camera;
+  }
+  closedir(dir);
+
+  *numCameras = numCam;
+  *cameras_ptr = cameras;
+
+  if (numCam==0)
+    return DC1394_NO_CAMERA;
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+_juju_iterate(dc1394camera_t *camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  union {
+    struct {
+      struct fw_cdev_event_response r;
+      __u32 buffer[128];
+    } response;
+    struct fw_cdev_event_bus_reset reset;
+    struct {
+      struct fw_cdev_event_iso_interrupt i;
+      __u32 headers[256];
+    } iso;
+  } u;
+  int len;
+
+  len = read (craw->fd, &u, sizeof u);
+  if (len < 0) {
+    fprintf (stderr, "failed to read response: %m\n");
+    return DC1394_FAILURE;
+  }
+
+  switch (u.reset.type) {
+  case FW_CDEV_EVENT_BUS_RESET:
+    craw->async.generation = u.reset.generation;
+    break;
+
+  case FW_CDEV_EVENT_RESPONSE:
+    memcpy(craw->async.buffer, u.response.buffer, u.response.r.length);
+    craw->async.done = 1;
+    break;
+  }
+
+  return DC1394_SUCCESS;
+}
+
+static dc1394error_t
+do_transaction(dc1394camera_t *camera, int tcode, uint64_t offset,
+	       uint32_t *in, uint32_t *out, uint32_t num_quads)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  struct fw_cdev_send_request request;
+  int i, len;
+
+  if (in)
+    for (i = 0; i < num_quads; i++)
+      craw->async.buffer[i] = htonl (in[i]);
+
+  request.offset = CONFIG_ROM_BASE + offset;
+  request.data = ptr_to_u64(craw->async.buffer);
+  request.length = num_quads * 4;
+  request.tcode = tcode;
+  request.generation = craw->async.generation;
+
+  len = ioctl (craw->fd, FW_CDEV_IOC_SEND_REQUEST, &request);
+  if (len < 0) {
+    fprintf (stderr, "failed to write request: %m\n");
+    return DC1394_FAILURE;
+  }
+
+  craw->async.done = 0;
+  while (!craw->async.done)
+    _juju_iterate(camera);
+
+  if (out)
+    for (i = 0; i < num_quads; i++)
+      out[i] = ntohl (craw->async.buffer[i]);
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+GetCameraROMValues(dc1394camera_t *camera,
+		   uint64_t offset, uint32_t *value, uint32_t num_quads)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  int tcode;
+
+  if (0x400 <= offset && offset < 0x800) {
+    memcpy(value, (void *) craw->config_rom + offset - 0x400, num_quads * 4);
+    return DC1394_SUCCESS;
+  }
+
+  if (num_quads > 1)
+    tcode = TCODE_READ_BLOCK_REQUEST;
+  else
+    tcode = TCODE_READ_QUADLET_REQUEST;
+
+  return do_transaction(camera, tcode, offset, NULL, value, num_quads);
+}
+
+dc1394error_t
+SetCameraROMValues(dc1394camera_t *camera,
+		   uint64_t offset, uint32_t *value, uint32_t num_quads)
+{
+  int tcode;
+
+  if (num_quads > 1)
+    tcode = TCODE_WRITE_BLOCK_REQUEST;
+  else
+    tcode = TCODE_WRITE_QUADLET_REQUEST;
+
+  return do_transaction(camera, tcode, offset, value, NULL, num_quads);
+}
+
+dc1394error_t
+dc1394_reset_bus_platform (dc1394camera_t * camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  struct fw_cdev_initiate_bus_reset initiate;
+
+  initiate.type = FW_CDEV_SHORT_RESET;
+  if (ioctl(craw->fd, FW_CDEV_IOC_INITIATE_BUS_RESET, &initiate) == 0)
+    return DC1394_SUCCESS;
+  else
+    return DC1394_FAILURE;
+}
+
+dc1394error_t
+dc1394_read_cycle_timer_platform (dc1394camera_t * camera,
+        uint32_t * cycle_timer, uint64_t * local_time)
+{
+  /* FIXME: implement this ioctl */
+
+  return DC1394_FUNCTION_NOT_SUPPORTED;
+}
+
+dc1394error_t
+dc1394_allocate_iso_channel(dc1394camera_t *camera)
+{
+  /* FIXME: do this right */
+
+  camera->iso_channel = 0;
+  camera->iso_channel_is_set = 1;
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_allocate_bandwidth(dc1394camera_t *camera)
+{
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_free_iso_channel(dc1394camera_t *camera)
+{
+  return DC1394_SUCCESS;
+} 
+
+dc1394error_t
+dc1394_free_bandwidth(dc1394camera_t *camera)
+{
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_cleanup_iso_channels_and_bandwidth(dc1394camera_t *camera)
+{
+  return DC1394_FAILURE;
+}
+
Index: dc1394/juju/juju.h
===================================================================
--- dc1394/juju/juju.h	(revision 0)
+++ dc1394/juju/juju.h	(revision 0)
@@ -0,0 +1,57 @@
+/*
+ * Juju backend for dc1394
+ * Copyright (C) 2007 Kristian Hoegsberg <krh@bitplanet.net>
+ *
+ * This library is free software; you can redistribute it and/or
+ * modify it under the terms of the GNU Lesser General Public
+ * License as published by the Free Software Foundation; either
+ * version 2.1 of the License, or (at your option) any later version.
+ *
+ * This library is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ * Lesser General Public License for more details.
+ *
+ * You should have received a copy of the GNU Lesser General Public
+ * License along with this library; if not, write to the Free Software
+ * Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+ */
+#ifndef __DC1394_JUJU_H__
+#define __DC1394_JUJU_H__
+
+#include "control.h"
+#include <fw-device-cdev.h>
+
+#define DC1394_CAST_CAMERA_TO_JUJU(camjuju, camera) \
+	dc1394camera_juju_t * camjuju = (dc1394camera_juju_t *) camera
+
+typedef struct __dc1394_camera_juju
+{
+  dc1394camera_t          camera;
+  int                     fd;
+  char                   *filename;
+  uint32_t                config_rom[256];
+
+  int			  iso_fd;
+  unsigned int            num_frames;
+  int                     current;
+  int			  ready_frames;
+  dc1394video_frame_t    *frames;
+
+  size_t                  buffer_size;
+  unsigned char          *buffer;
+
+  uint32_t		  flags;
+
+  struct {
+    int			  done;
+    uint32_t		  buffer[64];
+    int			  generation;
+  } async;
+
+} dc1394camera_juju_t;
+
+dc1394error_t
+_juju_iterate(dc1394camera_t *camera);
+
+#endif
Index: dc1394/juju/capture.c
===================================================================
--- dc1394/juju/capture.c	(revision 0)
+++ dc1394/juju/capture.c	(revision 0)
@@ -0,0 +1,292 @@
+/*
+ * Juju backend for dc1394
+ * Copyright (C) 2007 Kristian Hoegsberg <krh@bitplanet.net>
+ *
+ * This library is free software; you can redistribute it and/or
+ * modify it under the terms of the GNU Lesser General Public
+ * License as published by the Free Software Foundation; either
+ * version 2.1 of the License, or (at your option) any later version.
+ *
+ * This library is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ * Lesser General Public License for more details.
+ *
+ * You should have received a copy of the GNU Lesser General Public
+ * License along with this library; if not, write to the Free Software
+ * Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
+ */
+#include <stdlib.h>
+#include <string.h>
+#include <sys/types.h>
+#include <netinet/in.h>
+#include <unistd.h>
+#include <sys/stat.h>
+#include <fcntl.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <errno.h>
+#include <poll.h>
+
+#include "config.h"
+#include "internal.h"
+#include "control.h"
+#include "utils.h"
+#include "juju/juju.h"
+#include "juju/capture.h"
+
+#define ptr_to_u64(p) ((__u64)(unsigned long)(p))
+#define u64_to_ptr(p) ((void *)(unsigned long)(p))
+
+dc1394error_t
+queue_frame (dc1394camera_t *camera, dc1394video_frame_t *frame)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  struct fw_cdev_queue_iso queue;
+  struct fw_cdev_iso_packet *packets;
+  size_t total, payload_length, size;
+  int count, i, retval;
+  const int N = 8;
+
+  count = (frame->packets_per_frame + N - 1) / N;
+  size = count * sizeof *packets;
+  packets = malloc(size);
+  if (packets == NULL)
+    return DC1394_MEMORY_ALLOCATION_FAILURE;
+
+  memset(packets, 0, size);
+  total = frame->packets_per_frame * frame->bytes_per_packet;
+  for (i = 0; i < count; i++) {
+    payload_length = frame->bytes_per_packet * N;
+    if (payload_length < total)
+      packets[i].payload_length = payload_length;
+    else
+      packets[i].payload_length = total;
+    packets[i].header_length = 4 * N;
+    total -= payload_length;
+  }
+  packets[0].skip = 1;
+  packets[i - 1].interrupt = 1;
+
+  queue.size = size;
+  queue.packets = ptr_to_u64(packets);
+  queue.data = ptr_to_u64(frame->image);
+  retval = ioctl(craw->iso_fd, FW_CDEV_IOC_QUEUE_ISO, &queue);
+  free(packets);
+
+  if (retval < 0) {
+    fprintf(stderr, "queue_iso failed; %m\n");
+    return DC1394_IOCTL_FAILURE;
+  }
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_capture_setup(dc1394camera_t *camera, uint32_t num_dma_buffers,
+		     uint32_t flags)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  struct fw_cdev_create_iso_context create;
+  struct fw_cdev_start_iso start_iso;
+  dc1394error_t err;
+  dc1394video_frame_t * f;
+  uint32_t i;
+  int retval;
+
+  if (flags & DC1394_CAPTURE_FLAGS_DEFAULT)
+    flags = DC1394_CAPTURE_FLAGS_CHANNEL_ALLOC |
+        DC1394_CAPTURE_FLAGS_BANDWIDTH_ALLOC;
+
+  craw->flags = flags;
+
+  // allocate channel/bandwidth if requested
+  if (flags & DC1394_CAPTURE_FLAGS_CHANNEL_ALLOC) {
+    err = dc1394_allocate_iso_channel(camera);
+    DC1394_ERR_RTN(err,"Could not allocate ISO channel!");
+  }
+  if (flags & DC1394_CAPTURE_FLAGS_BANDWIDTH_ALLOC) {
+    err = dc1394_allocate_bandwidth(camera);
+    DC1394_ERR_RTN(err,"Could not allocate bandwidth!");
+  }
+
+  craw->frames = malloc (num_dma_buffers * sizeof *craw->frames);
+
+  err = _dc1394_capture_basic_setup(camera, craw->frames);
+  if (err != DC1394_SUCCESS) {
+    dc1394_free_iso_channel(camera);
+    dc1394_free_bandwidth(camera);
+    free (craw->frames);
+    craw->frames = NULL;
+    return DC1394_FAILURE;
+  }
+
+  craw->iso_fd = open(craw->filename, O_RDWR);
+  if (craw->iso_fd < 0) {
+    fprintf(stderr, "Could not open %s: %m\n", craw->filename);
+    return DC1394_FAILURE;
+  }
+
+  craw->num_frames = num_dma_buffers;
+  craw->current = -1;
+  craw->ready_frames = 0;
+  craw->buffer_size = craw->frames[0].total_bytes * num_dma_buffers;
+  craw->buffer =
+    mmap(NULL, craw->buffer_size, PROT_READ, MAP_SHARED, craw->iso_fd, 0);
+
+  if (craw->buffer == MAP_FAILED) {
+    fprintf (stderr, "Failed to mmap DMA buffer %m\n");
+    close(craw->iso_fd);
+    dc1394_free_iso_channel(camera);
+    dc1394_free_bandwidth(camera);
+    free (craw->frames);
+    craw->frames = NULL;
+    return DC1394_IOCTL_FAILURE;
+  }
+
+  create.type = FW_CDEV_ISO_CONTEXT_RECEIVE;
+  create.header_size = 4;
+  create.sync = 1;
+  create.channel = camera->iso_channel;
+  create.speed = SCODE_400;
+  create.tags = FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS;
+  retval = ioctl(craw->iso_fd, FW_CDEV_IOC_CREATE_ISO_CONTEXT, &create);
+  if (retval < 0) {
+    fprintf(stderr, "FW_CDEV_IOC_CREATE_ISO_CONTEXT failed, %m\n");
+    close(craw->iso_fd);
+    dc1394_free_iso_channel(camera);
+    dc1394_free_bandwidth(camera);
+    free (craw->frames);
+    craw->frames = NULL;
+    return DC1394_IOCTL_FAILURE;
+  }
+
+  // starting from here we use the ISO channel so we set the flag in
+  // the camera struct:
+  camera->capture_is_set = 1;
+
+  for (i = 0; i < num_dma_buffers; i++) {
+    f = craw->frames + i;
+    if (i > 0)
+      memcpy (f, craw->frames, sizeof *f);
+    f->image = craw->buffer + i * craw->frames[0].total_bytes;
+    f->id = i;
+    err = queue_frame(camera, f);
+    DC1394_ERR_RTN(err, "Failed to queue frame");
+  }
+
+  start_iso.cycle   = -1;
+  retval = ioctl(craw->iso_fd, FW_CDEV_IOC_START_ISO, &start_iso);
+  if (retval < 0) {
+    fprintf(stderr, "FW_CDEV_IOC_START_ISO returned %d (%m)\n", retval);
+    return DC1394_IOCTL_FAILURE;
+  }
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_capture_stop(dc1394camera_t *camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+
+  if (camera->capture_is_set == 0)
+    return DC1394_CAPTURE_IS_NOT_SET;
+
+  if (ioctl(craw->iso_fd, FW_CDEV_IOC_STOP_ISO) < 0) 
+    return DC1394_IOCTL_FAILURE;
+
+  munmap(craw->buffer, craw->buffer_size);
+  close(craw->iso_fd);
+  free (craw->frames);
+  craw->frames = NULL;
+  camera->capture_is_set = 0;
+
+  return DC1394_SUCCESS;
+}
+
+
+dc1394error_t
+dc1394_capture_dequeue (dc1394camera_t * camera,
+			dc1394capture_policy_t policy,
+			dc1394video_frame_t **frame_return)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+  struct pollfd fds[1];
+  dc1394video_frame_t *frame;
+  int err, timeout, len;
+  struct {
+    struct fw_cdev_event_iso_interrupt i;
+    __u32 headers[256];
+  } iso;
+
+  fds[0].fd = craw->iso_fd;
+  fds[0].events = POLLIN;
+
+  switch (policy) {
+  case DC1394_CAPTURE_POLICY_POLL:
+    timeout = 0;
+    break;
+  case DC1394_CAPTURE_POLICY_WAIT:
+  default:
+    timeout = -1;
+    break;
+  }
+
+  while (craw->ready_frames == 0) {
+    err = poll(fds, 1, timeout);
+    if (err < 0) {
+      fprintf(stderr, "poll() failed for device %s\n", craw->filename);
+      return DC1394_FAILURE;
+    } else if (err == 0) {
+      return DC1394_NO_FRAME;
+    }
+
+    len = read (craw->iso_fd, &iso, sizeof iso);
+    if (len < 0) {
+      fprintf (stderr, "failed to read response: %m\n");
+      return DC1394_FAILURE;
+    }
+
+    if (iso.i.type == FW_CDEV_EVENT_ISO_INTERRUPT)
+      craw->ready_frames++;
+  }
+
+  craw->current = (craw->current + 1) % craw->num_frames;
+  frame = craw->frames + craw->current;
+  craw->ready_frames--;
+
+  frame->frames_behind = 0;
+  frame->timestamp = 0;
+
+  *frame_return = frame;
+
+  return DC1394_SUCCESS;
+}
+
+dc1394error_t
+dc1394_capture_enqueue (dc1394camera_t * camera,
+			dc1394video_frame_t * frame)
+{
+  int err; 
+
+  if (frame->camera != camera) {
+    fprintf (stderr, "(%s) dc1394_capture_enqueue_dma: "
+	     "camera does not match frame's camera\n",
+	     __FILE__);
+    return DC1394_INVALID_ARGUMENT_VALUE;
+  }
+
+  err = queue_frame (camera, frame);
+  DC1394_ERR_RTN(err, "Failed to queue frame");
+
+  return DC1394_SUCCESS;
+}
+
+int
+dc1394_capture_get_fileno (dc1394camera_t * camera)
+{
+  DC1394_CAST_CAMERA_TO_JUJU(craw, camera);
+
+  return craw->iso_fd;
+}
Index: dc1394/juju/Makefile.am
===================================================================
--- dc1394/juju/Makefile.am	(revision 0)
+++ dc1394/juju/Makefile.am	(revision 0)
@@ -0,0 +1,15 @@
+noinst_LTLIBRARIES = libdc1394-juju.la
+
+pkgjujuincludedir = $(pkgincludedir)/juju
+
+AM_CFLAGS = -I.. -I$(JUJU_DIR)
+libdc1394_juju_la_SOURCES =  \
+	control.c \
+	capture.c \
+	capture.h \
+	juju.h
+
+# headers to be installed
+pkgjujuinclude_HEADERS = \
+	capture.h
+



