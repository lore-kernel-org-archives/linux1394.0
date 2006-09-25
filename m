From: Dan Dennedy <dan@dennedy.org>
Subject: RFC: raw1394 security sandbox patch
Date: Sun, 24 Sep 2006 17:01:23 -0700
MIME-Version: 1.0
Message-Id: <200609241701.23365.dan@dennedy.org>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Here is another submission of the raw1394 sandbox patch based on Linux 
Capabilities to continue dialog. The next submission will be a more proper 
patch submission including Documentation updates.

This includes some of Stefan's suggestions as well as preventing access to the 
space above configROM when the node is using the SBP-2 driver. Hmm... I just 
thought of something, should we be concerned wehn ignore_driver is set on the 
SBP-2 unit directory of a node?

It might be better design to have a framework where protocol drivers can 
indicate what is accessible, but again, this is purely meant to scratch a 
very irritating itch and practically speaking I do not see much need for  
flexibility.

--- raw1394.c.orig      2006-07-24 20:36:01.000000000 -0700
+++ raw1394.c   2006-09-24 16:53:59.000000000 -0700
@@ -42,6 +42,7 @@
 #include <asm/uaccess.h>
 #include <asm/atomic.h>
 #include <linux/compat.h>
+#include <linux/capability.h>

 #include "csr1212.h"
 #include "ieee1394.h"
@@ -694,12 +695,34 @@ static void handle_fcp_listen(struct fil
        queue_complete_req(req);
 }

+static int is_device_sbp2(struct device *dev, void *data)
+{
+       struct unit_directory *ud =
+               container_of(dev, struct unit_directory, device);
+       nodeid_t *nodeid = data;
+       return (ud->ne->nodeid == *nodeid);
+}
+
 static int handle_async_request(struct file_info *fi,
                                struct pending_request *req, int node)
 {
        unsigned long flags;
        struct hpsb_packet *packet = NULL;
        u64 addr = req->req.address & 0xffffffffffffULL;
+       struct device_driver *sbp2_driver =
+               driver_find("sbp2", &ieee1394_bus_type);
+
+       /* A comprehensive and concise security/privacy rule to disallow
+        * access to initial memory and private memory spaces of nodes unless
+        * SYS_RAWIO capability is present! Also, prevent access to SBP-2
+        * unit space that could allow bypassing filesystem security.
+        */
+       if (!capable(CAP_SYS_RAWIO) &&
+           req->req.type != RAW1394_REQ_ASYNC_STREAM && /* addr undefined */
+           (addr < CSR1212_REGISTER_SPACE_BASE || /* initial memory */
+            (addr >= CSR1212_UNITS_SPACE_BASE && sbp2_driver && /* sbp2 unit 
*/
+             driver_find_device(sbp2_driver, NULL, &node, is_device_sbp2))))
+               return -EPERM;

        switch (req->req.type) {
        case RAW1394_REQ_ASYNC_READ:
@@ -2277,15 +2300,23 @@ static int state_connected(struct file_i
                return handle_iso_send(fi, req, node);

        case RAW1394_REQ_ARM_REGISTER:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_register(fi, req);

        case RAW1394_REQ_ARM_UNREGISTER:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_unregister(fi, req);

        case RAW1394_REQ_ARM_SET_BUF:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_set_buf(fi, req);

        case RAW1394_REQ_ARM_GET_BUF:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_get_buf(fi, req);

        case RAW1394_REQ_RESET_NOTIFY:
@@ -2300,6 +2331,8 @@ static int state_connected(struct file_i
                return sizeof(struct raw1394_request);

        case RAW1394_REQ_RESET_BUS:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                if (req->req.misc == RAW1394_LONG_RESET) {
                        DBGMSG("busreset called (type: LONG)");
                        hpsb_reset_bus(fi->host, LONG_RESET);
@@ -2318,9 +2351,13 @@ static int state_connected(struct file_i
                return get_config_rom(fi, req);

        case RAW1394_REQ_UPDATE_ROM:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return update_config_rom(fi, req);

        case RAW1394_REQ_MODIFY_ROM:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return modify_config_rom(fi, req);
        }

@@ -2334,6 +2371,8 @@ static int state_connected(struct file_i

        switch (req->req.type) {
        case RAW1394_REQ_PHYPACKET:
+               if (!capable(CAP_SYS_RAWIO))
+                       return -EPERM;
                return write_phypacket(fi, req);
        case RAW1394_REQ_ASYNC_SEND:
                return handle_async_send(fi, req);



