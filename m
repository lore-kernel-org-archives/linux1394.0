Subject: Re: jack driver and the event loop
From: Bob Ham <rah@bash.sh>
In-Reply-To: <1046920849.10151.36.camel@insanity.tek.net>
References: <1046920849.10151.36.camel@insanity.tek.net>
Content-Type: multipart/mixed; boundary="=-zhiuEfV/HCybee/k1qQI"
Message-Id: <1046957619.10131.69.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 05:36:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

--=-zhiuEfV/HCybee/k1qQI
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 2003-03-06 at 03:20, Bob Ham wrote:
> I'll have a bash at this tomorrow.

Attached.

-- 
Bob Ham <rah@bash.sh>

--=-zhiuEfV/HCybee/k1qQI
Content-Disposition: attachment; filename=loop_iterate-split.diff
Content-Type: text/x-patch; name=loop_iterate-split.diff; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Index: eventloop.c
===================================================================
--- eventloop.c	(revision 103)
+++ eventloop.c	(working copy)
@@ -27,26 +27,36 @@
 #include "raw1394_private.h"
 
 
+
+
 /**
- * raw1394_loop_iterate - get and process one event message
+ * raw1394_loop_begin - get one event message
  *
- * Get one new message through handle and process it with the registered message
- * handler.  This function will return %-1 for an error or the return value of
- * the handler which got executed.  The default handlers always return zero.
- *
- * Note that some other library functions may call this function multiple times
- * to wait for their completion, some handler return values may get lost if you
- * use these.
+ * Get one new message through handle.  This function will return %-1 for an error.
  **/
-int raw1394_loop_iterate(struct raw1394_handle *handle)
+int raw1394_loop_begin (struct raw1394_handle *handle)
 {
         struct raw1394_request *req = &handle->req;
-        int retval = 0, channel;
 
         if (read(handle->fd, req, sizeof(*req)) < 0) {
                 return -1;
         }
+        
+        return 0;
+}
 
+/**
+ * raw1394_loop_complete - process an event message that was previously gotten with raw1394_loop_begin
+ *
+ * Process an event message with the registered message
+ * handler.  This function will return %-1 for an error or the return value of
+ * the handler which got executed.  The default handlers always return zero.
+ **/
+int raw1394_loop_complete (struct raw1394_handle *handle)
+{
+        struct raw1394_request *req = &handle->req;
+        int retval = 0, channel;
+
         switch (req->type) {
         case RAW1394_REQ_BUS_RESET:
                 if (handle->protocol_version == 3) {
@@ -114,8 +124,53 @@
         return retval;
 }
 
+/**
+ * Find out the high-level type of the event that caused raw1394_loop_begin
+ * to return
+ */
+enum raw1394_loop_event raw1394_loop_event_type (struct raw1394_handle *handle) {
+        switch (handle->req.type) {
+        
+        case RAW1394_REQ_RAWISO_ACTIVITY:
+                if (handle->iso_state == ISO_GO) {
+                        if (handle->iso_mode == ISO_XMIT) {
+                                return RAW1394_LOOP_EVENT_ISO_XMIT;
+                        }
+                        if (handle->iso_mode == ISO_RECV) {
+                                return RAW1394_LOOP_EVENT_ISO_RECV;
+                        }
+                }
+                        
+        
+        default:
+                return RAW1394_LOOP_EVENT_ISO_OTHER;
+        }
+}
 
 /**
+ * raw1394_loop_iterate - get and process one event message
+ *
+ * Get one new message through handle and process it with the registered message
+ * handler.  This function will return %-1 for an error or the return value of
+ * the handler which got executed.  The default handlers always return zero.
+ *
+ * Note that some other library functions may call this function multiple times
+ * to wait for their completion, some handler return values may get lost if you
+ * use these.
+ **/
+int raw1394_loop_iterate (struct raw1394_handle *handle) {
+        int err;
+  
+        err = raw1394_loop_begin (handle);
+        if (err) {
+                return err;
+        }
+        
+        return raw1394_loop_complete (handle);
+}
+
+
+/**
  * raw1394_set_bus_reset_handler - set bus reset handler
  * @new_h: pointer to new handler
  *
Index: raw1394.h
===================================================================
--- raw1394.h	(revision 103)
+++ raw1394.h	(working copy)
@@ -232,6 +232,28 @@
 int raw1394_loop_iterate(raw1394handle_t handle);
 
 /*
+ * Run consecutively, these are the equivalent of raw1394_loop_iterate. 
+ * raw1394_loop_begin returns 0 on sucess, -1 on error.  Calling
+ * raw1394_loop_continue after raw1394_loop_begin has returned -1 produces
+ * undefined results.  raw1394_loop_continue returns the return value of
+ * the handler it executed.
+ */
+int raw1394_loop_begin (struct raw1394_handle *handle);
+int raw1394_loop_continue (struct raw1394_handle *handle);
+
+/*
+ * This can be used in between raw1394_loop_begin and raw1394_loop_continue
+ * to get the type of the event that raw1394_loop_begin retrieved.
+ */
+enum raw1394_loop_event {
+        RAW1394_LOOP_EVENT_ISO_XMIT = 1,
+        RAW1394_LOOP_EVENT_ISO_RECV,
+        RAW1394_LOOP_EVENT_ISO_OTHER
+};
+
+enum raw1394_loop_event raw1394_loop_event_type (struct raw1394_handle *handle);
+
+/*
  * Set the handler that will be called when a bus reset message is encountered.
  * The default action is to just call raw1394_update_generation().  Returns old
  * handler.

--=-zhiuEfV/HCybee/k1qQI--




