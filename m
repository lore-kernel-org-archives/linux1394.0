From: Jim Radford <radford@indigita.com>
Subject: [PATCH] Async Stream Support (libraw1394)
Message-ID: <20030803045840.GA19268@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  2 21:59:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi All,

Here a patch for the libraw1394 that adds support for sending async
stream packets.

Anyone have an opinion on if the async stream interface should include
a speed?  Currently the async functions don't, and the isoch ones do.

-Jim

Index: raw1394.h
===================================================================
--- raw1394.h	(revision 124)
+++ raw1394.h	(working copy)
@@ -423,6 +423,10 @@
                             unsigned int tag, unsigned int sy,
                             unsigned int speed, size_t length, quadlet_t *data,
                             unsigned long rawtag);
+int raw1394_start_async_stream(raw1394handle_t handle, unsigned int channel,
+                               unsigned int tag, unsigned int sy,
+                               unsigned int speed, size_t length, quadlet_t *data,
+                               unsigned long rawtag);
 
 
 /* This starts sending an arbitrary async packet. It gets an array of quadlets consisting of
@@ -458,6 +462,9 @@
 int raw1394_iso_write(raw1394handle_t handle, unsigned int channel,
                       unsigned int tag, unsigned int sy, unsigned int speed,
                       size_t length, quadlet_t *data);
+int raw1394_async_stream(raw1394handle_t handle, unsigned int channel,
+                         unsigned int tag, unsigned int sy, unsigned int speed,
+                         size_t length, quadlet_t *data);
 int raw1394_async_send(raw1394handle_t handle,
                              size_t length, size_t header_length, unsigned int expect_response,
                              quadlet_t *data);
Index: readwrite.c
===================================================================
--- readwrite.c	(revision 124)
+++ readwrite.c	(working copy)
@@ -249,6 +249,28 @@
         return (int)write(handle->fd, req, sizeof(*req));
 }
 
+int raw1394_start_async_stream(struct raw1394_handle *handle,
+                               unsigned int channel,
+                               unsigned int tag, unsigned int sy,
+                               unsigned int speed, size_t length, quadlet_t *data,
+                               unsigned long rawtag)
+{
+        struct raw1394_request *req = &handle->req;
+
+        CLEAR_REQ(req);
+
+        req->type = RAW1394_REQ_ASYNC_STREAM;
+        req->generation = handle->generation;
+        req->tag = rawtag;
+
+        req->address = ((__u64)channel << 48) | speed;
+        req->misc = (tag << 16) | sy;
+        req->length = length;
+        req->sendb = ptr2int(data);
+
+        return (int)write(handle->fd, req, sizeof(*req));
+}
+
 int raw1394_start_async_send(struct raw1394_handle *handle,
                              size_t length, size_t header_length, unsigned int expect_response,
                              quadlet_t *data, unsigned long rawtag)
@@ -343,6 +365,18 @@
         SYNCFUNC_BODY;
 }
 
+int raw1394_async_stream(struct raw1394_handle *handle, unsigned int channel,
+                         unsigned int tag, unsigned int sy, unsigned int speed,
+                         size_t length, quadlet_t *data)
+{
+        SYNCFUNC_VARS;
+
+        err = raw1394_start_async_stream(handle, channel, tag, sy, speed, length,
+                                         data, (unsigned long)&rh);
+
+        SYNCFUNC_BODY;
+}
+
 int raw1394_async_send(struct raw1394_handle *handle               ,
                              size_t length, size_t header_length, unsigned int expect_response,
                              quadlet_t *data)
Index: kernel-raw1394.h
===================================================================
--- kernel-raw1394.h	(revision 124)
+++ kernel-raw1394.h	(working copy)
@@ -19,6 +19,7 @@
 #define RAW1394_REQ_LOCK64          103
 #define RAW1394_REQ_ISO_SEND        104
 #define RAW1394_REQ_ASYNC_SEND      105
+#define RAW1394_REQ_ASYNC_STREAM    106
 
 #define RAW1394_REQ_ISO_LISTEN      200
 #define RAW1394_REQ_FCP_LISTEN      201



