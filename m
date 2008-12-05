Date: Fri, 5 Dec 2008 22:43:41 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: cdev: documentation fixlet
Message-ID: <tkrat.9005beb898fe7c83@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reported-by: Jay Fenlason <fenlason@redhat.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 include/linux/firewire-cdev.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Index: linux/include/linux/firewire-cdev.h
===================================================================
--- linux.orig/include/linux/firewire-cdev.h
+++ linux/include/linux/firewire-cdev.h
@@ -220,25 +220,25 @@ struct fw_cdev_get_info {
 /**
  * struct fw_cdev_send_request - Send an asynchronous request packet
  * @tcode:	Transaction code of the request
  * @length:	Length of outgoing payload, in bytes
  * @offset:	48-bit offset at destination node
  * @closure:	Passed back to userspace in the response event
  * @data:	Userspace pointer to payload
  * @generation:	The bus generation where packet is valid
  *
  * Send a request to the device.  This ioctl implements all outgoing requests.
  * Both quadlet and block request specify the payload as a pointer to the data
  * in the @data field.  Once the transaction completes, the kernel writes an
- * &fw_cdev_event_request event back.  The @closure field is passed back to
+ * &fw_cdev_event_response event back.  The @closure field is passed back to
  * user space in the response event.
  */
 struct fw_cdev_send_request {
 	__u32 tcode;
 	__u32 length;
 	__u64 offset;
 	__u64 closure;
 	__u64 data;
 	__u32 generation;
 };
 
 /**

-- 
Stefan Richter
-=====-==--- ==-- --=-=
http://arcgraph.de/sr/




