Date: Sat, 30 Jun 2012 19:33:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 3/5] Trivial whitespace normalization in
	ieee1394.h and raw1394.h
Message-ID: <20120630193324.55803d4a@stein>
In-Reply-To: <20120630192925.2cb40fb3@stein>
References: <20120630192925.2cb40fb3@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 src/ieee1394.h |    6 +-
 src/raw1394.h  |  302 +++++++++++++++++++++++++++-----------------------------
 2 files changed, 151 insertions(+), 157 deletions(-)

diff --git a/src/ieee1394.h b/src/ieee1394.h
index 1423744..4d6c74f 100644
--- a/src/ieee1394.h
+++ b/src/ieee1394.h
@@ -13,11 +13,11 @@
 #define L1394_ACK_BUSY_A               0x5
 #define L1394_ACK_BUSY_B               0x6
 #define L1394_ACK_DATA_ERROR           0xd
-#define L1394_ACK_TYPE_ERROR           0xe 
+#define L1394_ACK_TYPE_ERROR           0xe
 
 #define L1394_SPEED_100                0x0
 #define L1394_SPEED_200                0x1
-#define L1394_SPEED_400                0x2 
+#define L1394_SPEED_400                0x2
 /* added in libraw1394 v2.1.0: */
 #define L1394_SPEED_BETA               0x3
 #define L1394_SPEED_800                0x3
@@ -36,6 +36,6 @@
 #define L1394_SELFID_PORT_CHILD        0x3
 #define L1394_SELFID_PORT_PARENT       0x2
 #define L1394_SELFID_PORT_NCONN        0x1
-#define L1394_SELFID_PORT_NONE         0x0   
+#define L1394_SELFID_PORT_NONE         0x0
 
 #endif /* _LIBRAW1394_IEEE1394_H */
diff --git a/src/raw1394.h b/src/raw1394.h
index e1e34a3..486ba65 100644
--- a/src/raw1394.h
+++ b/src/raw1394.h
@@ -54,26 +54,26 @@ typedef u_int16_t arm_length_t;
 typedef struct raw1394_handle *raw1394handle_t;
 
 typedef struct raw1394_arm_request {
-        nodeid_t        destination_nodeid;
-        nodeid_t        source_nodeid;
-        nodeaddr_t      destination_offset;
-        u_int8_t        tlabel;
-        u_int8_t        tcode;
-        u_int8_t        extended_transaction_code;
-        u_int32_t       generation;
-        arm_length_t    buffer_length;
-        byte_t          *buffer;
+	nodeid_t	destination_nodeid;
+	nodeid_t	source_nodeid;
+	nodeaddr_t	destination_offset;
+	u_int8_t	tlabel;
+	u_int8_t	tcode;
+	u_int8_t	extended_transaction_code;
+	u_int32_t	generation;
+	arm_length_t	buffer_length;
+	byte_t		*buffer;
 } *raw1394_arm_request_t;
 
 typedef struct raw1394_arm_response {
-        int             response_code;
-        arm_length_t    buffer_length;
-        byte_t          *buffer;
+	int             response_code;
+	arm_length_t    buffer_length;
+	byte_t          *buffer;
 } *raw1394_arm_response_t;
 
 typedef struct raw1394_arm_request_response {
-        struct raw1394_arm_request  *request;
-        struct raw1394_arm_response *response;
+	struct raw1394_arm_request  *request;
+	struct raw1394_arm_response *response;
 } *raw1394_arm_request_response_t;
 
 /* new ISO API */
@@ -166,12 +166,12 @@ typedef enum raw1394_iso_disposition (*raw1394_iso_recv_handler_t)(
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_iso_xmit_init(raw1394handle_t handle,
-                          raw1394_iso_xmit_handler_t handler,
-                          unsigned int buf_packets,
-                          unsigned int max_packet_size,
-                          unsigned char channel,
-                          enum raw1394_iso_speed speed,
-                          int irq_interval);
+			  raw1394_iso_xmit_handler_t handler,
+			  unsigned int buf_packets,
+			  unsigned int max_packet_size,
+			  unsigned char channel,
+			  enum raw1394_iso_speed speed,
+			  int irq_interval);
 
 /**
  * raw1394_iso_recv_init - initialize isochronous reception
@@ -190,12 +190,12 @@ int raw1394_iso_xmit_init(raw1394handle_t handle,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_iso_recv_init(raw1394handle_t handle,
-                          raw1394_iso_recv_handler_t handler,
-                          unsigned int buf_packets,
-                          unsigned int max_packet_size,
-                          unsigned char channel,
-                          enum raw1394_iso_dma_recv_mode mode,
-                          int irq_interval);
+			  raw1394_iso_recv_handler_t handler,
+			  unsigned int buf_packets,
+			  unsigned int max_packet_size,
+			  unsigned char channel,
+			  enum raw1394_iso_dma_recv_mode mode,
+			  int irq_interval);
 
 /**
  * raw1394_iso_multichannel_recv_init - initialize multi-channel iso reception
@@ -211,10 +211,10 @@ int raw1394_iso_recv_init(raw1394handle_t handle,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_iso_multichannel_recv_init(raw1394handle_t handle,
-                                       raw1394_iso_recv_handler_t handler,
-                                       unsigned int buf_packets,
-                                       unsigned int max_packet_size,
-                                       int irq_interval);
+				       raw1394_iso_recv_handler_t handler,
+				       unsigned int buf_packets,
+				       unsigned int max_packet_size,
+				       int irq_interval);
 
 /**
  * raw1394_iso_recv_listen_channel - listen to a specific channel in multi-channel mode
@@ -225,8 +225,8 @@ int raw1394_iso_multichannel_recv_init(raw1394handle_t handle,
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_iso_recv_listen_channel(raw1394handle_t handle, 
-                                    unsigned char channel);
+int raw1394_iso_recv_listen_channel(raw1394handle_t handle,
+				    unsigned char channel);
 
 /**
  * raw1394_iso_recv_unlisten_channel - stop listening  to a specific channel in multi-channel mode
@@ -235,8 +235,8 @@ int raw1394_iso_recv_listen_channel(raw1394handle_t handle,
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_iso_recv_unlisten_channel(raw1394handle_t handle, 
-                                      unsigned char channel);
+int raw1394_iso_recv_unlisten_channel(raw1394handle_t handle,
+				      unsigned char channel);
 
 /**
  * raw1394_iso_recv_set_channel_mask - listen or unlisten to a whole bunch of channels at once
@@ -253,7 +253,7 @@ int raw1394_iso_recv_set_channel_mask(raw1394handle_t handle, u_int64_t mask);
 /**
  * raw1394_iso_xmit_start - begin isochronous transmission
  * @handle: libraw1394 handle
- * @start_on_cycle: isochronous cycle number on which to start 
+ * @start_on_cycle: isochronous cycle number on which to start
  * (-1 if you don't care)
  * @prebuffer_packets: number of packets to queue up before starting transmission
  * (-1 if you don't care)
@@ -261,20 +261,20 @@ int raw1394_iso_recv_set_channel_mask(raw1394handle_t handle, u_int64_t mask);
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
-                           int prebuffer_packets);
+			   int prebuffer_packets);
 
 /**
  * raw1394_iso_recv_start - begin isochronous reception
  * @handle: libraw1394 handle
- * @start_on_cycle: isochronous cycle number on which to start 
+ * @start_on_cycle: isochronous cycle number on which to start
  * (-1 if you don't care)
  * @tag_mask: mask of tag fields to match (-1 to receive all packets)
  * @sync: not used, reserved for future implementation
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_iso_recv_start(raw1394handle_t handle, int start_on_cycle, 
-                           int tag_mask, int sync);
+int raw1394_iso_recv_start(raw1394handle_t handle, int start_on_cycle,
+			   int tag_mask, int sync);
 
 /**
  * raw1394_iso_xmit_write - alternative blocking-write API for ISO transmission
@@ -291,9 +291,9 @@ int raw1394_iso_recv_start(raw1394handle_t handle, int start_on_cycle,
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_iso_xmit_write(raw1394handle_t handle, unsigned char *data, 
-                           unsigned int len, unsigned char tag, 
-                           unsigned char sy);
+int raw1394_iso_xmit_write(raw1394handle_t handle, unsigned char *data,
+			   unsigned int len, unsigned char tag,
+			   unsigned char sy);
 
 /**
  * raw1394_iso_xmit_sync - wait until all queued packets have been sent
@@ -475,7 +475,7 @@ raw1394handle_t raw1394_new_handle_on_port(int port);
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_busreset_notify (raw1394handle_t handle, int off_on_switch);
+int raw1394_busreset_notify(raw1394handle_t handle, int off_on_switch);
 
 /**
  * raw1394_get_fd - get the communication file descriptor
@@ -535,9 +535,8 @@ nodeid_t raw1394_get_irm_id(raw1394handle_t handle);
  * raw1394_get_nodecount - get number of nodes on the bus
  * @handle: libraw1394 handle
  *
- * Since the root node always has
- * the highest node ID, this number can be used to determine that ID (it's
- * LOCAL_BUS|(count-1)).
+ * Since the root node always has the highest node ID, this number can be used
+ * to determine that ID.  (It is LOCAL_BUS|(count - 1).)
  *
  * Returns: the number of nodes on the bus to which the handle is connected.
  * This value can change with every bus reset.
@@ -545,8 +544,8 @@ nodeid_t raw1394_get_irm_id(raw1394handle_t handle);
 int raw1394_get_nodecount(raw1394handle_t handle);
 
 struct raw1394_portinfo {
-        int nodes;
-        char name[32];
+	int nodes;
+	char name[32];
 };
 
 /**
@@ -568,7 +567,7 @@ struct raw1394_portinfo {
  * not into more than @maxports elements.
  **/
 int raw1394_get_port_info(raw1394handle_t handle, struct raw1394_portinfo *pinf,
-                          int maxports);
+			  int maxports);
 
 /**
  * raw1394_set_port - choose port for handle
@@ -601,11 +600,11 @@ int raw1394_set_port(raw1394handle_t handle, int port);
 int raw1394_reset_bus(raw1394handle_t handle);
 
 /**
- * raw1394_reset_bus_new - Reset the connected bus (with certain type). 
+ * raw1394_reset_bus_new - Reset the connected bus (with certain type).
  * @handle: libraw1394 handle
  * @type: RAW1394_SHORT_RESET or RAW1394_LONG_RESET
  *
- * Returns: %0 for success or -1 for failure 
+ * Returns: %0 for success or -1 for failure
  **/
 int raw1394_reset_bus_new(raw1394handle_t handle, int type);
 
@@ -614,8 +613,8 @@ int raw1394_reset_bus_new(raw1394handle_t handle, int type);
  * @handle: libraw1394 handle
  *
  * Get one new message through handle and process it with the registered message
- * handler. Note that some other library functions may call this function 
- * multiple times to wait for their completion, some handler return values may 
+ * handler. Note that some other library functions may call this function
+ * multiple times to wait for their completion, some handler return values may
  * get lost if you use these.
  *
  * Returns: %-1 for an error or the return value of
@@ -636,7 +635,7 @@ typedef int (*bus_reset_handler_t)(raw1394handle_t, unsigned int generation);
  * Returns: the old handler or NULL on failure (sets errno)
  **/
 bus_reset_handler_t raw1394_set_bus_reset_handler(raw1394handle_t handle,
-                                                  bus_reset_handler_t new_h);
+						  bus_reset_handler_t new_h);
 
 /**
  * raw1394_get_generation - get generation number of handle
@@ -649,7 +648,7 @@ bus_reset_handler_t raw1394_set_bus_reset_handler(raw1394handle_t handle,
  * raw1394_update_generation() has to be used for this.
  *
  * Returns: the generation number associated with the handle or UINT_MAX on
-* failure.
+ * failure.
  **/
 unsigned int raw1394_get_generation(raw1394handle_t handle);
 
@@ -669,7 +668,7 @@ unsigned int raw1394_get_generation(raw1394handle_t handle);
 void raw1394_update_generation(raw1394handle_t handle, unsigned int generation);
 
 typedef int (*tag_handler_t)(raw1394handle_t, unsigned long tag,
-                             raw1394_errcode_t err);
+			     raw1394_errcode_t err);
 
 /**
  * raw1394_set_tag_handler - set request completion handler
@@ -688,11 +687,11 @@ typedef int (*tag_handler_t)(raw1394handle_t, unsigned long tag,
  * Returns: the old handler or NULL on failure (sets errno)
  **/
 tag_handler_t raw1394_set_tag_handler(raw1394handle_t handle,
-                                      tag_handler_t new_h);
+				      tag_handler_t new_h);
 
 typedef int (*arm_tag_handler_t)(raw1394handle_t handle, unsigned long arm_tag,
-                             byte_t request_type, unsigned int requested_length,
-                             void *data); 
+				 byte_t request_type,
+				 unsigned int requested_length, void *data);
 
 /**
  * raw1394_set_arm_tag_handler - set the async request handler
@@ -700,16 +699,16 @@ typedef int (*arm_tag_handler_t)(raw1394handle_t handle, unsigned long arm_tag,
  * @new_h: pointer to new handler
  *
  * Set the handler that will be called when an async read/write/lock arm_request
- * arrived. The default action is to call the arm_callback in the 
+ * arrived. The default action is to call the arm_callback in the
  * raw1394_arm_reqhandle pointed to by arm_tag.
  *
  * Returns: old handler or NULL on failure (sets errno)
  **/
 arm_tag_handler_t raw1394_set_arm_tag_handler(raw1394handle_t handle,
-                                      arm_tag_handler_t new_h);
+					      arm_tag_handler_t new_h);
 
 typedef int (*fcp_handler_t)(raw1394handle_t, nodeid_t nodeid, int response,
-                             size_t length, unsigned char *data);
+			     size_t length, unsigned char *data);
 
 /**
  * raw1394_set_fcp_handler - set FCP handler
@@ -725,7 +724,8 @@ typedef int (*fcp_handler_t)(raw1394handle_t, nodeid_t nodeid, int response,
  *
  * Returns: the old handler or NULL on failure (sets errno)
  **/
-fcp_handler_t raw1394_set_fcp_handler(raw1394handle_t handle, fcp_handler_t new_h);
+fcp_handler_t raw1394_set_fcp_handler(raw1394handle_t handle,
+				      fcp_handler_t new_h);
 
 /**
  * typedef req_callback_t - This is the general request handler
@@ -735,11 +735,11 @@ fcp_handler_t raw1394_set_fcp_handler(raw1394handle_t handle, fcp_handler_t new_
  * and the error code of the request.
  **/
 typedef int (*req_callback_t)(raw1394handle_t, void *data,
-                              raw1394_errcode_t err);
+			      raw1394_errcode_t err);
 
 struct raw1394_reqhandle {
-        req_callback_t callback;
-        void *data;
+	req_callback_t callback;
+	void *data;
 };
 
 /**
@@ -748,36 +748,36 @@ struct raw1394_reqhandle {
  * Used by the default arm-tag handler (arm = address range mapping).
  * Called when a request has been received.
  **/
-typedef int (*arm_req_callback_t) (raw1394handle_t,
-                                   struct raw1394_arm_request_response *arm_req_resp,
-                                   unsigned int requested_length,
-                                   void *pcontext, byte_t request_type);
+typedef int (*arm_req_callback_t)(raw1394handle_t,
+				  struct raw1394_arm_request_response *arm_req_resp,
+				  unsigned int requested_length,
+				  void *pcontext, byte_t request_type);
 
 struct raw1394_arm_reqhandle {
-        arm_req_callback_t arm_callback;
-        void *pcontext;
+	arm_req_callback_t arm_callback;
+	void *pcontext;
 };
 
 /**
- * raw1394_arm_register - register an AddressRangeMapping
+ * raw1394_arm_register - register an address range mapping
  * @handle: libraw1394 handle
- * @start:            identifies addressrange
- * @length:           identifies addressrange
+ * @start:            identifies address range
+ * @length:           identifies address range
  * @initial_value:    pointer to buffer containing (if necessary) initial value
  *                    NULL means undefined
- * @arm_tag:          identifier for arm_tag_handler 
+ * @arm_tag:          identifier for arm_tag_handler
  *                    (usually pointer to raw1394_arm_reqhandle)
- * @access_rights:    access-rights for registered addressrange handled 
- *                    by kernel-part. Value is one or more binary or of the 
+ * @access_rights:    access-rights for registered address range handled
+ *                    by kernel-part. Value is one or more binary or of the
  *                    following flags - ARM_READ, ARM_WRITE, ARM_LOCK
  * @notification_options: identifies for which type of request you want
- *                    to be notified. Value is one or more binary or of the 
+ *                    to be notified. Value is one or more binary or of the
  *                    following flags - ARM_READ, ARM_WRITE, ARM_LOCK
  * @client_transactions: identifies for which type of request you want
  *                    to handle the request by the client application.
  *                    for those requests no response will be generated, but
  *                    has to be generated by the application.
- *                    Value is one or more binary or of the 
+ *                    Value is one or more binary or of the
  *                    following flags - ARM_READ, ARM_WRITE, ARM_LOCK
  *                    For each bit set here, notification_options and
  *                    access_rights will be ignored.
@@ -786,18 +786,18 @@ struct raw1394_arm_reqhandle {
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_arm_register(raw1394handle_t handle, nodeaddr_t start, 
-                         size_t length, byte_t *initial_value,
-                         octlet_t arm_tag, arm_options_t access_rights,
-                         arm_options_t notification_options,
-                         arm_options_t client_transactions);
+int raw1394_arm_register(raw1394handle_t handle, nodeaddr_t start,
+			 size_t length, byte_t *initial_value,
+			 octlet_t arm_tag, arm_options_t access_rights,
+			 arm_options_t notification_options,
+			 arm_options_t client_transactions);
 /**
- * raw1394_arm_unregister - unregister an AddressRangeMapping
+ * raw1394_arm_unregister - unregister an address range mapping
  * @handle: libraw1394 handle
- * @start:            identifies addressrange for unregistering 
- *                    (value of start have to be the same value 
+ * @start:            identifies address range for unregistering
+ *                    (value of start have to be the same value
  *                    used for registering this adressrange)
- * 
+ *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_arm_unregister(raw1394handle_t handle, nodeaddr_t start);
@@ -805,8 +805,8 @@ int raw1394_arm_unregister(raw1394handle_t handle, nodeaddr_t start);
 /**
  * raw1394_arm_set_buf - set the buffer of an AdressRangeMapping
  * @handle: libraw1394 handle
- * @start: identifies addressrange
- * @length: identifies addressrange
+ * @start: identifies address range
+ * @length: identifies address range
  * @buf: pointer to buffer
  *
  * This function copies @length bytes from user memory area @buf
@@ -815,14 +815,14 @@ int raw1394_arm_unregister(raw1394handle_t handle, nodeaddr_t start);
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_arm_set_buf (raw1394handle_t handle, nodeaddr_t start,
-                         size_t length, void *buf);
+int raw1394_arm_set_buf(raw1394handle_t handle, nodeaddr_t start,
+			size_t length, void *buf);
 
 /**
- * raw1394_arm_get_buf - get the buffer of an AdressRangeMapping
+ * raw1394_arm_get_buf - get the buffer of an address range mapping
  * @handle: libraw1394 handle
- * @start: identifies addressrange
- * @length: identifies addressrange
+ * @start: identifies address range
+ * @length: identifies address range
  * @buf: pointer to buffer
  *
  * This function copies @length bytes from one
@@ -831,8 +831,8 @@ int raw1394_arm_set_buf (raw1394handle_t handle, nodeaddr_t start,
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_arm_get_buf (raw1394handle_t handle, nodeaddr_t start,
-                         size_t length, void *buf);
+int raw1394_arm_get_buf(raw1394handle_t handle, nodeaddr_t start,
+			size_t length, void *buf);
 
 /**
  * raw1394_echo_request - send an echo request to the driver
@@ -841,7 +841,7 @@ int raw1394_arm_get_buf (raw1394handle_t handle, nodeaddr_t start,
  *
  * the driver then send back the
  * same request. raw1394_loop_iterate will return data as return value,
- * when it processes the echo. 
+ * when it processes the echo.
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
@@ -852,13 +852,12 @@ int raw1394_echo_request(raw1394handle_t handle, quadlet_t data);
  * @handle: libraw1394 handle
  *
  * (or a blocking read from the device
- * file). actually this calls raw1394_echo_request with 0 as data. 
+ * file). actually this calls raw1394_echo_request with 0 as data.
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_wake_up(raw1394handle_t handle);
 
- 
 /**
  * raw1394_phy_packet_write - send physical request
  * @handle: libraw1394 handle
@@ -868,7 +867,7 @@ int raw1394_wake_up(raw1394handle_t handle);
  *
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data);
+int raw1394_phy_packet_write(raw1394handle_t handle, quadlet_t data);
 
 /**
  * raw1394_start_phy_packet_write - initiate sending a physical request
@@ -880,8 +879,8 @@ int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data);
  *
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
-int raw1394_start_phy_packet_write(raw1394handle_t handle, 
-        quadlet_t data, unsigned long tag);
+int raw1394_start_phy_packet_write(raw1394handle_t handle,
+				   quadlet_t data, unsigned long tag);
 
 /**
  * raw1394_start_read - initiate a read transaction
@@ -905,7 +904,7 @@ int raw1394_start_phy_packet_write(raw1394handle_t handle,
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                       size_t length, quadlet_t *buffer, unsigned long tag);
+		       size_t length, quadlet_t *buffer, unsigned long tag);
 
 /**
  * raw1394_start_write - initiate a write transaction
@@ -929,7 +928,7 @@ int raw1394_start_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                        size_t length, quadlet_t *data, unsigned long tag);
+			size_t length, quadlet_t *data, unsigned long tag);
 
 /**
  * raw1394_start_lock - initiate a 32-bit compare-swap lock transaction
@@ -953,8 +952,8 @@ int raw1394_start_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                       unsigned int extcode, quadlet_t data, quadlet_t arg,
-                       quadlet_t *result, unsigned long tag);
+		       unsigned int extcode, quadlet_t data, quadlet_t arg,
+		       quadlet_t *result, unsigned long tag);
 
 /**
  * raw1394_start_lock64 - initiate a 64-bit compare-swap lock transaction
@@ -978,8 +977,8 @@ int raw1394_start_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                       unsigned int extcode, octlet_t data, octlet_t arg,
-                       octlet_t *result, unsigned long tag);
+			 unsigned int extcode, octlet_t data, octlet_t arg,
+			 octlet_t *result, unsigned long tag);
 
 /**
  * raw1394_start_async_stream - initiate asynchronous stream
@@ -998,9 +997,9 @@ int raw1394_start_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_async_stream(raw1394handle_t handle, unsigned int channel,
-                               unsigned int tag, unsigned int sy,
-                               unsigned int speed, size_t length, quadlet_t *data,
-                               unsigned long rawtag);
+			       unsigned int tag, unsigned int sy,
+			       unsigned int speed, size_t length,
+			       quadlet_t *data, unsigned long rawtag);
 
 
 /**
@@ -1012,24 +1011,24 @@ int raw1394_start_async_stream(raw1394handle_t handle, unsigned int channel,
  * @data: pointer to data to send
  * @rawtag: data to identify the request to completion handler
  *
- * This starts sending an arbitrary async packet. It gets an array of quadlets 
- * consisting of header and data (without CRC in between). Header information 
- * is always in machine byte order, data (data block as well as quadlet data 
- * in a read response for data quadlet) shall be in big endian byte order. 
- * expect_response indicates, if we expect a response (i.e. if we will get the 
- * tag back after the packet was sent or after a response arrived). length is 
+ * This starts sending an arbitrary async packet. It gets an array of quadlets
+ * consisting of header and data (without CRC in between). Header information
+ * is always in machine byte order, data (data block as well as quadlet data
+ * in a read response for data quadlet) shall be in big endian byte order.
+ * expect_response indicates, if we expect a response (i.e. if we will get the
+ * tag back after the packet was sent or after a response arrived). length is
  * the length of the complete packet (header_length + length of the data block).
- * The main purpose of this function is to send responses for incoming 
+ * The main purpose of this function is to send responses for incoming
  * transactions, that are handled by the application.
- * Do not use that function, unless you really know, what you do! Sending 
+ * Do not use that function, unless you really know, what you do! Sending
  * corrupt packet may lead to weird results.
  *
  * Returns: >= 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_start_async_send(raw1394handle_t handle,
-                             size_t length, size_t header_length, 
-                             unsigned int expect_response,
-                             quadlet_t *data, unsigned long rawtag);
+			     size_t length, size_t header_length,
+			     unsigned int expect_response,
+			     quadlet_t *data, unsigned long rawtag);
 
 /**
  * raw1394_read - send async read request to a node and wait for response.
@@ -1048,7 +1047,7 @@ int raw1394_start_async_send(raw1394handle_t handle,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                 size_t length, quadlet_t *buffer);
+		 size_t length, quadlet_t *buffer);
 
 /**
  * raw1394_write - send async write request to a node and wait for response.
@@ -1067,7 +1066,7 @@ int raw1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                  size_t length, quadlet_t *data);
+		  size_t length, quadlet_t *data);
 
 /**
  * raw1394_lock - send 32-bit compare-swap lock request and wait for response.
@@ -1086,8 +1085,8 @@ int raw1394_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                 unsigned int extcode, quadlet_t data, quadlet_t arg,
-                 quadlet_t *result);
+		 unsigned int extcode, quadlet_t data, quadlet_t arg,
+		 quadlet_t *result);
 
 /**
  * raw1394_lock64 - send 64-bit compare-swap lock request and wait for response.
@@ -1106,8 +1105,8 @@ int raw1394_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
-                 unsigned int extcode, octlet_t data, octlet_t arg,
-                 octlet_t *result);
+		   unsigned int extcode, octlet_t data, octlet_t arg,
+		   octlet_t *result);
 
 /**
  * raw1394_async_stream
@@ -1122,8 +1121,8 @@ int raw1394_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_async_stream(raw1394handle_t handle, unsigned int channel,
-                         unsigned int tag, unsigned int sy, unsigned int speed,
-                         size_t length, quadlet_t *data);
+			 unsigned int tag, unsigned int sy, unsigned int speed,
+			 size_t length, quadlet_t *data);
 
 /**
  * raw1394_async_send
@@ -1136,9 +1135,9 @@ int raw1394_async_stream(raw1394handle_t handle, unsigned int channel,
  * Returns: 0 on success or -1 on failure (sets errno)
  **/
 int raw1394_async_send(raw1394handle_t handle,
-                       size_t length, size_t header_length,
-                       unsigned int expect_response,
-                       quadlet_t *data);
+		       size_t length, size_t header_length,
+		       unsigned int expect_response,
+		       quadlet_t *data);
 
 /**
  * raw1394_start_fcp_listen - enable reception of FCP events
@@ -1164,7 +1163,6 @@ int raw1394_start_fcp_listen(raw1394handle_t handle);
  **/
 int raw1394_stop_fcp_listen(raw1394handle_t handle);
 
-
 /**
  * raw1394_get_libversion - Returns the version string
  *
@@ -1175,7 +1173,6 @@ int raw1394_stop_fcp_listen(raw1394handle_t handle);
  */
 const char *raw1394_get_libversion(void);
 
-
 /**
  * raw1394_update_config_rom - updates the configuration ROM of a host
  * @handle: libraw1394 handle
@@ -1184,17 +1181,16 @@ const char *raw1394_get_libversion(void);
  * @rom_version: the version numer of the current version, not the new
  *
  * @rom_version must be the current
- * version, otherwise it will fail with return value -1. 
+ * version, otherwise it will fail with return value -1.
  *
- * Returns: -1 (failure) if the version is incorrect, 
+ * Returns: -1 (failure) if the version is incorrect,
  * -2 (failure) if the new rom version is too big, or
  * 0 for success
  *
  * This function always fails on current kernels.
  **/
-
-int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
-        *new_rom, size_t size, unsigned char rom_version);
+int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t *new_rom,
+			      size_t size, unsigned char rom_version);
 
 /**
  * raw1394_add_config_rom_descriptor - add contents to local Configuration ROM
@@ -1240,8 +1236,8 @@ int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
  * History: New function in libraw1394 v2.1.0.
  **/
 int raw1394_add_config_rom_descriptor(raw1394handle_t handle, u_int32_t *token,
-	quadlet_t immediate_key, quadlet_t key,
-	const quadlet_t *data, size_t size);
+				      quadlet_t immediate_key, quadlet_t key,
+				      const quadlet_t *data, size_t size);
 
 /**
  * raw1394_remove_config_rom_descriptor - remove contents from Configuration ROM
@@ -1253,7 +1249,7 @@ int raw1394_add_config_rom_descriptor(raw1394handle_t handle, u_int32_t *token,
  * History: New function in libraw1394 v2.1.0.
  **/
 int raw1394_remove_config_rom_descriptor(raw1394handle_t handle,
-	u_int32_t token);
+					 u_int32_t token);
 
 /**
  * raw1394_get_config_rom - reads the current version of the configuration ROM of a host
@@ -1269,8 +1265,9 @@ int raw1394_remove_config_rom_descriptor(raw1394handle_t handle,
  * Return: -1 (failure) if the buffer was too small or 0 for success
  **/
 
-int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
-        size_t buffersize, size_t *rom_size, unsigned char *rom_version);
+int raw1394_get_config_rom(raw1394handle_t handle,
+			   quadlet_t *buffer, size_t buffersize,
+			   size_t *rom_size, unsigned char *rom_version);
 
 /**
  * raw1394_bandwidth_modify - allocate or release bandwidth
@@ -1283,9 +1280,8 @@ int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
  * Return:
  * -1 for failure, 0 for success
  **/
-int 
-raw1394_bandwidth_modify (raw1394handle_t handle, unsigned int bandwidth, 
-	enum raw1394_modify_mode mode);
+int raw1394_bandwidth_modify(raw1394handle_t handle, unsigned int bandwidth,
+			     enum raw1394_modify_mode mode);
 
 /**
  * raw1394_channel_modify - allocate or release isochronous channel
@@ -1298,10 +1294,8 @@ raw1394_bandwidth_modify (raw1394handle_t handle, unsigned int bandwidth,
  * Return:
  * -1 for failure, 0 for success
  **/
-int 
-raw1394_channel_modify (raw1394handle_t handle, unsigned int channel, 
-	enum raw1394_modify_mode mode);
-
+int raw1394_channel_modify(raw1394handle_t handle, unsigned int channel,
+			   enum raw1394_modify_mode mode);
 
 #ifdef __cplusplus
 }
-- 
1.7.10.2



-- 
Stefan Richter
-=====-===-- -==- ====-
http://arcgraph.de/sr/



