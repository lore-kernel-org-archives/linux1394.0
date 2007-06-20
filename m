From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Document userspace ioctl interface.
Date: Tue, 19 Jun 2007 21:47:01 -0400
Message-Id: <11823040211710-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?utf-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

From: =?utf-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>

The isochronous packet format is still not documented, but this
is a good first step.

Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 include/linux/firewire-cdev.h |  276 +++++++++++++++++++++++++++++------------
 1 files changed, 197 insertions(+), 79 deletions(-)

diff --git a/include/linux/firewire-cdev.h b/include/linux/firewire-cdev.h
index efbe1fd..8db6a18 100644
--- a/include/linux/firewire-cdev.h
+++ b/include/linux/firewire-cdev.h
@@ -40,43 +40,74 @@ struct fw_cdev_event_common {
 	__u32 type;
 };
 
+/*
+ * This event is sent when the bus the device belongs to goes through
+ * a bus reset.  It provides information about the new bus
+ * configuration, such as new node ID for this device, new root ID,
+ * and others.
+ */
 struct fw_cdev_event_bus_reset {
-	__u64 closure;
-	__u32 type;
-	__u32 node_id;
-	__u32 local_node_id;
-	__u32 bm_node_id;
-	__u32 irm_node_id;
-	__u32 root_node_id;
-	__u32 generation;
+	__u64 closure;		/* Closure as set by FW_CDEV_IOC_GET_INFO. */
+	__u32 type;		/* Always FW_CDEV_EVENT_BUS_RESET */
+	__u32 node_id;		/* New node ID for this node. */
+	__u32 local_node_id;	/* Node ID for the OHCI controller */
+	__u32 bm_node_id;	/* Node ID for the bus manager */
+	__u32 irm_node_id;	/* Node ID for the iso resource manager */
+	__u32 root_node_id;	/* Node ID for the root node */
+	__u32 generation;	/* New bus generation */
 };
 
+/*
+ * This event is sent when the stack receives a response to an
+ * outgoing request sent by FW_CDEV_IOC_SEND_REQUEST.  The payload
+ * data for responses carrying data (read and lock responses) follows
+ * immediately and can be accessed through the 'data' field.
+ */
 struct fw_cdev_event_response {
-	__u64 closure;
-	__u32 type;
-	__u32 rcode;
-	__u32 length;
-	__u32 data[0];
+	__u64 closure;	/* Closure as set by FW_CDEV_EVENT_RESPONSE */
+	__u32 type;	/* Always FW_CDEV_EVENT_RESPONSE */
+	__u32 rcode;	/* The rcode returned by the remote node */
+	__u32 length;	/* Length of the payload */
+	__u32 data[0];	/* Payload data, if any */
 };
 
+/*
+ * This event is sent when the stack receives an incoming request to
+ * an address region registered using FW_CDEV_IOC_ALLOCATE.  The
+ * request is guaranteed to be completely contained in the specified
+ * region.  Userspace is responsible for sending the response using
+ * the 'handle' field and FW_CDEV_IOC_SEND_RESPONSE.  The payload data
+ * for requests carrying data (write and lock requests) follows
+ * immediately and can be accessed through the 'data' field.
+ */
 struct fw_cdev_event_request {
-	__u64 closure;
-	__u32 type;
-	__u32 tcode;
-	__u64 offset;
-	__u32 handle;
-	__u32 length;
-	__u32 data[0];
+	__u64 closure;	/* Closure as set by FW_CDEV_IOC_ALLOCATE */
+	__u32 type;	/* Always FW_CDEV_EVENT_REQUEST */
+	__u32 tcode;	/* The tcode of the incoming request */
+	__u64 offset;	/* The offset into the 48bit per-node address space */
+	__u32 handle;	/* Reference to the kernel side pending request */
+	__u32 length;	/* Length of incoming data */
+	__u32 data[0];	/* Incoming data, if any */
 };
 
+/*
+ * This event is sent when the controller has completed an
+ * fw_cdev_iso_packet with the FW_CDEV_ISO_INTERRUPT bit set.  In the
+ * receive case, the headers stripped of each packet up until the
+ * interrupt packet are returned in the 'header' field.
+ */
 struct fw_cdev_event_iso_interrupt {
-	__u64 closure;
-	__u32 type;
-	__u32 cycle;
-	__u32 header_length;	/* Length in bytes of following headers. */
-	__u32 header[0];
+	__u64 closure;		/* Closure as set by FW_CDEV_CREATE_ISO_CONTEXT */
+	__u32 type;		/* Always FW_CDEV_EVENT_ISO_INTERRUPT */
+	__u32 cycle;		/* Cycle counter for the interrup packet */
+	__u32 header_length;	/* Length in bytes of following headers */
+	__u32 header[0];	/* Stripped headers, if any*/
 };
 
+/*
+ * Convenience union for user space use.  Events could be read(2) into
+ * a char buffer and then cast to this union for further processing.
+ */
 union fw_cdev_event {
 	struct fw_cdev_event_common common;
 	struct fw_cdev_event_bus_reset bus_reset;
@@ -105,28 +136,33 @@ union fw_cdev_event {
  */
 #define FW_CDEV_VERSION		1
 
+/*
+ * General purpose information ioctl.  
+ */
 struct fw_cdev_get_info {
-	/* The version field is just a running serial number.  We
-	 * never break backwards compatibility.  Userspace passes in
-	 * the version it expects and the kernel passes back the
-	 * highest version it can provide.  Even if the structs in
-	 * this interface are extended in a later version, the kernel
-	 * will not copy back more data than what was present in the
-	 * interface version userspace expects. */
+	/*
+	 * The version field is just a running serial number.  We
+	 * never break backwards compatibility, but may add more
+	 * structs and ioctl's in later revisions.
+	 */
 	__u32 version;
 
-	/* If non-zero, at most rom_length bytes of config rom will be
+	/*
+	 * If non-zero, at most rom_length bytes of config rom will be
 	 * copied into that user space address.  In either case,
 	 * rom_length is updated with the actual length of the config
-	 * rom. */
+	 * rom.
+	 */
 	__u32 rom_length;
 	__u64 rom;
 
-	/* If non-zero, a fw_cdev_event_bus_reset struct will be
+	/*
+	 * If non-zero, a fw_cdev_event_bus_reset struct will be
 	 * copied here with the current state of the bus.  This does
 	 * not cause a bus reset to happen.  The value of closure in
 	 * this and sub-sequent bus reset events is set to
-	 * bus_reset_closure. */
+	 * bus_reset_closure.
+	 */
 	__u64 bus_reset;
 	__u64 bus_reset_closure;
 
@@ -134,73 +170,127 @@ struct fw_cdev_get_info {
 	__u32 card;
 };
 
+/*
+ * Send a request to the device.  This ioctl implements all outgoing
+ * requests.  Both quadlet and block request specify the payload as a
+ * pointer to the data in the 'data' field.  Once the transaction
+ * completes, the kernel writes an fw_cdev_event_request event back.
+ * The 'closure' field is passed back to user space in the response
+ * event.
+ */
 struct fw_cdev_send_request {
-	__u32 tcode;
-	__u32 length;
-	__u64 offset;
-	__u64 closure;
-	__u64 data;
-	__u32 generation;
+	__u32 tcode;		/* The tcode of the request */
+	__U32 length;		/* Length of outgoing data */
+	__u64 offset;		/* 48bit offset at destination node */
+	__u64 closure;		/* Passed back to user space in the event */
+	__u64 data;		/* Userspace pointer to payload */
+	__u32 generation;	/* The bus generation where packet is valid*/
 };
 
+/*
+ * Send a response to an incoming request.  By setting up an address
+ * range in the using FW_CDEV_IOC_ALLOCATE, user space can listen for
+ * incoming requests.  An incoming request will generate an
+ * FW_CDEV_EVENT_REQUEST, and user space must send a reply using this
+ * ioctl.  The event has a handle to the kernel-side pending
+ * transaction, which should be used with this ioctl.
+ */
 struct fw_cdev_send_response {
-	__u32 rcode;
-	__u32 length;
-	__u64 data;
-	__u32 handle;
+	__u32 rcode;	/* The rcode as determined by the userspace handler */
+	__u32 length;	/* Length of payload data going out */
+	__u64 data;	/* Userspace pointer to payload */
+	__u32 handle;	/* The handle from by the request event */
 };
 
+/*
+ * Allocate an address range in the 48 bit address space on the local
+ * node (the controller).  This allows userspace to listen for
+ * requests with an offset within that address range.  When the kernel
+ * receive an request within the range, an fw_cdev_event_request event
+ * will be written back.  The 'closure' field is passed back to user
+ * space in the response event.  The 'handle' field is an out
+ * parameter, returning a handle to the allocated range.
+ */
 struct fw_cdev_allocate {
-	__u64 offset;
-	__u64 closure;
-	__u32 length;
-	__u32 handle;
+	__u64 offset;	/* Start offset of the address range */
+	__u64 closure;	/* Passed back to userspace in request events */
+	__u32 length;	/* Length of the address range */
+	__u32 handle;	/* Handle to the allocation, written by the kernel */
 };
 
+/*
+ * Free an address range allocation.  The handle returned by the
+ * kernel when the range was allocated must be passed back in this
+ * ioctl.
+ */
 struct fw_cdev_deallocate {
-	__u32 handle;
+	__u32 handle;	/* Handle to the address range allocation */
 };
 
 #define FW_CDEV_LONG_RESET	0
 #define FW_CDEV_SHORT_RESET	1
 
+/*
+ * Initiate a bus reset for the bus this device is on.  The bus reset
+ * can be either the original (long) bus reset or the arbitrated
+ * (short) bus reset introduce in 1394a-2000.
+ */
 struct fw_cdev_initiate_bus_reset {
-	__u32 type;
+	__u32 type;	/* FW_CDEV_SHORT_RESET or FW_CDEV_LONG_RESET */
 };
 
+/*
+ * Add a descriptor block and optionally a preceeding immediate key to
+ * the local node config rom.  The 'key' field specifies the upper 8
+ * bits of the descriptor root directory pointer and the 'data' and
+ * 'length' fields specify the contents.  The offset part of the root
+ * directory entry will be filled in by the kernel.  If not 0, the
+ * 'immediate' field specifies an immediate key which will be inserted
+ * before the root directory pointer.  If successful, the kernel adds
+ * the descriptor and writes back a handle to the kernel-side object.
+ */
 struct fw_cdev_add_descriptor {
-	__u32 immediate;
-	__u32 key;
-	__u64 data;
-	__u32 length;
-	__u32 handle;
+	__u32 immediate;	/* Immediate key inserted before pointer */
+	__u32 key;		/* Upper 8 bits of root directory pointer */
+	__u64 data;		/* Contents of descriptor block */
+	__u32 length;		/* Length of descriptor block data */
+	__u32 handle;		/* Handle to the descriptor */
 };
 
+/*
+ * Remove a descriptor block from the local node config rom.  The
+ * handle passed back when the desriptor was added must be passed in.
+ */
 struct fw_cdev_remove_descriptor {
-	__u32 handle;
+	__u32 handle;	/* Handle to the descriptor */
 };
 
 #define FW_CDEV_ISO_CONTEXT_TRANSMIT	0
 #define FW_CDEV_ISO_CONTEXT_RECEIVE	1
 
-#define FW_CDEV_ISO_CONTEXT_MATCH_TAG0		 1
-#define FW_CDEV_ISO_CONTEXT_MATCH_TAG1		 2
-#define FW_CDEV_ISO_CONTEXT_MATCH_TAG2		 4
-#define FW_CDEV_ISO_CONTEXT_MATCH_TAG3		 8
-#define FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS	15
-
+/*
+ * Create a context for isochronous IO.  Prior to sending or receiving
+ * isochronous IO, a context must be created.  The context records
+ * information about the transmit or receive configuration and
+ * typically maps to an underlying hardware resource.  A context is
+ * set up for either sending or receiving.  It is bound to a specific
+ * isochronous channel.  If a context was successfully created, the
+ * kernel writes back a handle to the context, which must be passed in
+ * for subsequent operations on that context.
+ */
 struct fw_cdev_create_iso_context {
-	__u32 type;
-	__u32 header_size;
-	__u32 channel;
-	__u32 speed;
-	__u64 closure;
-	__u32 handle;
+	__u32 type;		/* Receive or transmit */
+	__u32 header_size;	/* Header size to stip for receive contexts */
+	__u32 channel;		/* Channel to bind to */
+	__u32 speed;		/* Speed to transmit at */
+	__u64 closure;		/* Returned in FW_CDEV_EVENT_ISO_INTERRUPT */
+	__u32 handle;		/* Handle to context, written back by kernel */
 };
 
 #define FW_CDEV_ISO_PAYLOAD_LENGTH(v)	(v)
 #define FW_CDEV_ISO_INTERRUPT		(1 << 16)
 #define FW_CDEV_ISO_SKIP		(1 << 17)
+#define FW_CDEV_ISO_SYNC		(1 << 17)
 #define FW_CDEV_ISO_TAG(v)		((v) << 18)
 #define FW_CDEV_ISO_SY(v)		((v) << 20)
 #define FW_CDEV_ISO_HEADER_LENGTH(v)	((v) << 24)
@@ -210,22 +300,50 @@ struct fw_cdev_iso_packet {
 	__u32 header[0];
 };
 
+/*
+ * Queue a number of isochronous packets for reception or
+ * transmission.  This ioclt takes a pointer to an array of
+ * fw_cdev_iso_packet structs, which describe how to transmit from or
+ * receive into a contiguous region of a mmap()'ed payload buffer. As
+ * part of the packet descriptors, a series of headers can be
+ * supplied, which will be prepended to the payload during DMA.  The
+ * kernel may or may not queue all packets, but will write back
+ * updated values of the 'packets', 'data' and 'size' fields, so the
+ * ioctl can be resubmitted easily.
+ */
 struct fw_cdev_queue_iso {
-	__u64 packets;
-	__u64 data;
-	__u32 size;
-	__u32 handle;
+	__u64 packets;	/* Userspace pointer to packet data */
+	__u64 data;	/* Pointer into mmap()'ed payload buffer */
+	__u32 size;	/* Size of packet data in bytes */
+	__u32 handle;	/* Isochronous context handle */
 };
 
+#define FW_CDEV_ISO_CONTEXT_MATCH_TAG0		 1
+#define FW_CDEV_ISO_CONTEXT_MATCH_TAG1		 2
+#define FW_CDEV_ISO_CONTEXT_MATCH_TAG2		 4
+#define FW_CDEV_ISO_CONTEXT_MATCH_TAG3		 8
+#define FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS	15
+
+/*
+ * Start the isochronous IO for the given context.  If cycle is
+ * greater than or equal to 0, the IO will start on that cycle.  The
+ * 'sync' field determines the value to wait for for recive packets
+ * that have the FW_CDEV_ISO_SYNC bit set.  The 'tags' field is only
+ * valid for isochronous reception, and is a bit mask, which
+ * determines the tag values for which packets will be accepted.
+ */
 struct fw_cdev_start_iso {
-	__s32 cycle;
-	__u32 sync;
-	__u32 tags;
-	__u32 handle;
+	__s32 cycle;	/* Cycle in which to start IO */
+	__u32 sync;	/* Sync value to wait for for FW_CDEV_ISO_SYNC */
+	__u32 tags;	/* Tag filter bit mask */
+	__u32 handle;	/* Isochronous context handle */
 };
 
+/*
+ * Stop reception or transmission for the given context.
+ */
 struct fw_cdev_stop_iso {
-	__u32 handle;
+	__u32 handle;	/* Isochronous context handle */
 };
 
 #endif /* _LINUX_FIREWIRE_CDEV_H */
-- 
1.5.2.2.238.g7cbf2f2




