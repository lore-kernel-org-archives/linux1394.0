Message-ID: <3F48F13A.4050201@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: libraw1394: inconsistent data types
Content-Type: multipart/mixed;
 boundary="------------030804020205000508070004"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 24 10:12:11 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------030804020205000508070004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

As Alexander Neudorf pointed out some time ago, there is some 
inconsistency concerning the data types of arm_tag in libraw1394 (in one 
place it is an octlet_t, in another an unsigned log). I had a look at 
this problem and found out, that the same is true for the other tag 
variables (in raw1394_start_* etc.) It seems that the problem was 
introduced some years ago, when tag in struct raw1394_request (i. e. in 
the user-kernel interface) was changed from unsigned long to __u64, but 
it was left unsigned long (which is a 32 bit unsigned integer for most 
of us) everywhere else.

I tried to fix this problem. The patch is attached. A two comments:
1) Now tag (as well as arm_tag) is a 64 bit integer everywhere. We could 
discuss, if it shoud be quadlet_t, __u64, u_int64_t, uint64_t or 
unsigned long long. (For now I chose u_int64_t, because this is already 
used in libraw1394, but for the long term I would prefer uint64_t, 
because this is the name standardised by ANSI C 99.)
2) The type casts between tag and an address (used for instance in 
tag_handler_default) would cause a warning (cast to pointer from integer 
of different size). Therefore I had to treat tag as unsigned long 
everywhere, where a cast from or to a pointer happens. Therefore on some 
places two type casts were necessary.

This patch also includes a fix for a compiler warning (in arm.c) by 
recent versions of gcc. We already have the same fix in the kernel.

Manfred

PS: Ben, you removed the ChangeLog file from libraw1394 some time ago. I 
think, that was no good idea, because automake now complains:
Makefile.am: required file `./ChangeLog' not found
So you should either re-add a ChangeLog file (at least an empty one) or 
tweak Makefile.am so that automake does not complain (for instance by 
adding AUTOMAKE_OPTIONS = foreign)

--------------030804020205000508070004
Content-Type: text/plain;
 name="libraw1394.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="libraw1394.diff"

Index: tools/testlibraw.c
===================================================================
--- tools/testlibraw.c	(revision 129)
+++ tools/testlibraw.c	(working copy)
@@ -31,7 +31,7 @@
 
 quadlet_t buffer;
 
-int my_tag_handler(raw1394handle_t handle, unsigned long tag,
+int my_tag_handler(raw1394handle_t handle, u_int64_t tag,
                    raw1394_errcode_t errcode)
 {
         int err = raw1394_errcode_to_errno(errcode);
Index: src/arm.c
===================================================================
--- src/arm.c	(revision 129)
+++ src/arm.c	(working copy)
@@ -45,15 +45,15 @@
  */
 int raw1394_arm_register(struct raw1394_handle *handle, nodeaddr_t start, 
                          size_t length, byte_t *initial_value,
-                         octlet_t arm_tag, arm_options_t access_rights,
+                         u_int64_t arm_tag, arm_options_t access_rights,
                          arm_options_t notification_options,
                          arm_options_t client_transactions)
 {
         int     retval=0;
         struct  raw1394_request req;
 
-	if (((start & ~(0xFFFFFFFFFFFF)) != 0) ||
-                (((start + length) & ~(0xFFFFFFFFFFFF)) != 0)) {
+	if (((start & ~(0xFFFFFFFFFFFFull)) != 0) ||
+                (((start + length) & ~(0xFFFFFFFFFFFFull)) != 0)) {
                 errno = EINVAL;
                 return (-1);
 	}
Index: src/raw1394.h
===================================================================
--- src/raw1394.h	(revision 129)
+++ src/raw1394.h	(working copy)
@@ -265,7 +265,7 @@
  * The default action is to call the callback in the raw1394_reqhandle pointed
  * to by tag.  Returns old handler.
  */
-typedef int (*tag_handler_t)(raw1394handle_t, unsigned long tag,
+typedef int (*tag_handler_t)(raw1394handle_t, u_int64_t tag,
                              raw1394_errcode_t err);
 tag_handler_t raw1394_set_tag_handler(raw1394handle_t handle,
                                       tag_handler_t new_h);
@@ -275,7 +275,7 @@
  * arrived. The default action is to call the arm_callback in the 
  * raw1394_arm_reqhandle pointed to by arm_tag.  Returns old handler.
  */
-typedef int (*arm_tag_handler_t)(raw1394handle_t handle, unsigned long arm_tag,
+typedef int (*arm_tag_handler_t)(raw1394handle_t handle, u_int64_t arm_tag,
                              byte_t request_type, unsigned int requested_length,
                              void *data); 
 arm_tag_handler_t raw1394_set_arm_tag_handler(raw1394handle_t handle,
@@ -361,7 +361,7 @@
  */
 int raw1394_arm_register(struct raw1394_handle *handle, nodeaddr_t start, 
                          size_t length, byte_t *initial_value,
-                         octlet_t arm_tag, arm_options_t access_rights,
+                         u_int64_t arm_tag, arm_options_t access_rights,
                          arm_options_t notification_options,
                          arm_options_t client_transactions);
 /*
@@ -403,26 +403,26 @@
  */
 int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data);
 int raw1394_start_phy_packet_write(raw1394handle_t handle, 
-        quadlet_t data, unsigned long tag);
+        quadlet_t data, u_int64_t tag);
 
 /*
  * Passes custom tag.  Use pointer to raw1394_reqhandle if you use the standard
  * tag handler.
  */
 int raw1394_start_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                       size_t length, quadlet_t *buffer, unsigned long tag);
+                       size_t length, quadlet_t *buffer, u_int64_t tag);
 int raw1394_start_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                        size_t length, quadlet_t *data, unsigned long tag);
+                        size_t length, quadlet_t *data, u_int64_t tag);
 int raw1394_start_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                        unsigned int extcode, quadlet_t data, quadlet_t arg,
-                       quadlet_t *result, unsigned long tag);
+                       quadlet_t *result, u_int64_t tag);
 int raw1394_start_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                        unsigned int extcode, octlet_t data, octlet_t arg,
-                       octlet_t *result, unsigned long tag);
+                       octlet_t *result, u_int64_t tag);
 int raw1394_start_iso_write(raw1394handle_t handle, unsigned int channel,
                             unsigned int tag, unsigned int sy,
                             unsigned int speed, size_t length, quadlet_t *data,
-                            unsigned long rawtag);
+                            u_int64_t rawtag);
 
 
 /* This starts sending an arbitrary async packet. It gets an array of quadlets consisting of
@@ -438,7 +438,7 @@
 */
 int raw1394_start_async_send(raw1394handle_t handle,
                              size_t length, size_t header_length, unsigned int expect_response,
-                             quadlet_t *data, unsigned long rawtag);
+                             quadlet_t *data, u_int64_t rawtag);
 
 /*
  * This does the complete transaction and will return when it's finished.  It
Index: src/main.c
===================================================================
--- src/main.c	(revision 129)
+++ src/main.c	(working copy)
@@ -39,20 +39,20 @@
         return 0;
 }
 
-static int tag_handler_default(struct raw1394_handle *handle, unsigned long tag,
+static int tag_handler_default(struct raw1394_handle *handle, u_int64_t tag,
                                int error)
 {
         struct raw1394_reqhandle *rh;
 
         if (tag) {
-                rh = (struct raw1394_reqhandle *)tag;
+                rh = (struct raw1394_reqhandle *) (unsigned long) tag;
                 return rh->callback(handle, rh->data, error);
         } else {
                 return -1;
         }
 }
 
-static int arm_tag_handler_default(struct raw1394_handle *handle, unsigned long tag,
+static int arm_tag_handler_default(struct raw1394_handle *handle, u_int64_t tag,
                                byte_t request_type, unsigned int requested_length,
 			       void *data)
 {
@@ -60,7 +60,7 @@
         struct raw1394_arm_request_response *arm_req_resp;
 
         if (tag) {
-                rh = (struct raw1394_arm_reqhandle *)tag;
+                rh = (struct raw1394_arm_reqhandle *) (unsigned long) tag;
                 arm_req_resp  = (struct raw1394_arm_request_response *) data;
                 return rh->arm_callback(handle, arm_req_resp, 
                                         requested_length, rh->pcontext, 
Index: src/readwrite.c
===================================================================
--- src/readwrite.c	(revision 129)
+++ src/readwrite.c	(working copy)
@@ -52,7 +52,7 @@
  **/
 int raw1394_start_read(struct raw1394_handle *handle, nodeid_t node,
                        nodeaddr_t addr, size_t length, quadlet_t *buffer,
-                       unsigned long tag)
+                       u_int64_t tag)
 {
         struct raw1394_request req;
 
@@ -91,7 +91,7 @@
  **/
 int raw1394_start_write(struct raw1394_handle *handle, nodeid_t node,
                         nodeaddr_t addr, size_t length, quadlet_t *data,
-                        unsigned long tag)
+                        u_int64_t tag)
 {
         struct raw1394_request req;
 
@@ -131,7 +131,7 @@
  **/
 int raw1394_start_lock(struct raw1394_handle *handle, nodeid_t node,
                        nodeaddr_t addr, unsigned int extcode, quadlet_t data,
-                       quadlet_t arg, quadlet_t *result, unsigned long tag)
+                       quadlet_t arg, quadlet_t *result, u_int64_t tag)
 {
         struct raw1394_request req;
         quadlet_t sendbuf[2];
@@ -169,7 +169,7 @@
 
 int raw1394_start_lock64(struct raw1394_handle *handle, nodeid_t node,
                          nodeaddr_t addr, unsigned int extcode, octlet_t data,
-                         octlet_t arg, octlet_t *result, unsigned long tag)
+                         octlet_t arg, octlet_t *result, u_int64_t tag)
 {
         struct raw1394_request req;
         octlet_t sendbuf[2];
@@ -231,7 +231,7 @@
 int raw1394_start_iso_write(struct raw1394_handle *handle, unsigned int channel,
                             unsigned int tag, unsigned int sy,
                             unsigned int speed, size_t length, quadlet_t *data,
-                            unsigned long rawtag)
+                            u_int64_t rawtag)
 {
         struct raw1394_request req;
 
@@ -251,7 +251,7 @@
 
 int raw1394_start_async_send(struct raw1394_handle *handle,
                              size_t length, size_t header_length, unsigned int expect_response,
-                             quadlet_t *data, unsigned long rawtag)
+                             quadlet_t *data, u_int64_t rawtag)
 {
         struct raw1394_request req;
 
@@ -358,7 +358,7 @@
 
 
 int raw1394_start_phy_packet_write(struct raw1394_handle *handle, 
-	quadlet_t data, unsigned long tag)
+	quadlet_t data, u_int64_t tag)
 {
         struct raw1394_request req;
 

--------------030804020205000508070004--




