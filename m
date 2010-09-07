Date: Tue, 7 Sep 2010 13:18:11 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: git pull: libraw1394 fixes
In-Reply-To: <tkrat.f44d70c3a13d4b21@s5r6.in-berlin.de>
Message-ID: <tkrat.150666412e8a1434@s5r6.in-berlin.de>
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>
	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>
	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>
	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>
	<4C57CDD0.3000104@s5r6.in-berlin.de>
	<AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
	<4C5A8968.1090805@s5r6.in-berlin.de>
	<tkrat.f44d70c3a13d4b21@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On  7 Sep, Stefan Richter wrote:
> I will post the changelog and full diff in a follow-up, just in case that
> anyone wants to comment on them.  Shortlog and diffstat:
> 
> Peter Hurley (1):
>       Fix for overlooked device HUP with 'firewire' stack
> 
> Stefan Richter (12):
>       Add missing malloc failure checks
>       Fix raw1394_iso_stop on firewire-core
>       Treat the kernel's iso context handle as opaque item
>       Always imply iso shutdown in fw_destroy_handle
>       tools/testlibraw: Fix a harmless format string bug
>       tools/dumpiso: Add write() return code checks, fix harmless format string bug
>       Do not use a random FW_CDEV_VERSION as our implemented ABI version
>       Rename a few kernel ABI testing helpers
>       Fix FCP and ARM source node ID on firewire-core
>       Filter incoming requests per card
>       Implement raw1394_(start_)phy_packet_write() on firewire-core
>       Be more careful when copying response payloads on firewire-core
> 
>  src/dispatch.c     |    2 +-
>  src/fw-iso.c       |   37 +++++---
>  src/fw.c           |  276 +++++++++++++++++++++++++++++++++++++--------------
>  src/fw.h           |    9 +-
>  tools/dumpiso.c    |   22 +++--
>  tools/testlibraw.c |    4 +-
>  6 files changed, 244 insertions(+), 106 deletions(-)

commit 7416da61128cfc880ba2c4cf38cb4e2e22904e74
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sun Sep 5 01:32:16 2010 +0200

    Be more careful when copying response payloads on firewire-core
    
    When faced with bogus config ROM read responses from an audio device
    that did not support block requests as advertized, libffado's csr1212
    code was able to recover when running on top of raw1394 but corrupted
    its config ROM cache when running on top of firewire-core.
    http://subversion.ffado.org/ticket/299
    
    While the actual cause was a combination of firmware bug of the device
    and flaw in csr1212.c of libffado, the much less graceful behavior when
    running on firewire-core was obviously due to libraw1394's
    firewire-core backend.  Hence,
      - do not write into the client's buffer if rcode != RCODE_COMPLETE,
      - do not copy more data than the actual response contained.
    
    The latter safeguard is not overly effective though.  The libraw1394 API
    has no means to inform a client about the error case that a responder
    node sent less bytes than were requested.  (The case that the responder
    sent more bytes than requested is covered up by the kernel already.)
    Should we synthesize an I/O failure?  Does not sound ideal either.
    However, such a size mismatch should never happen; the important part of
    this change is the RCODE_COMPLETE check.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw.c b/src/fw.c
index d53a50e..9e942da 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -303,8 +303,9 @@ handle_device_event(raw1394handle_t handle,
 	case FW_CDEV_EVENT_RESPONSE:
 		rc = u64_to_ptr(u->response.closure);
 
-		if (rc->data != NULL)
-			memcpy(rc->data, u->response.data, rc->length);
+		/* Kernel ensures that u->response.length does not overflow. */
+		if (rc->data != NULL && u->response.rcode == RCODE_COMPLETE)
+			memcpy(rc->data, u->response.data, u->response.length);
 
 		errcode = fw_to_raw1394_errcode(u->response.rcode);
 		tag = rc->tag;
@@ -1058,9 +1059,8 @@ node_id_ok:
 		return -1;
 	}
 
-	closure->data   = out;
-	closure->length = out_length;
-	closure->tag    = tag;
+	closure->data = out;
+	closure->tag  = tag;
 
 	request = (struct fw_cdev_send_request *) handle->buffer;
 	request->tcode      = tcode;
@@ -1239,9 +1239,8 @@ fw_start_phy_packet_write(fw_handle_t handle, quadlet_t data, unsigned long tag)
 		return -1;
 	}
 
-	closure->data   = NULL;
-	closure->length = 0;
-	closure->tag    = tag;
+	closure->data = NULL;
+	closure->tag  = tag;
 
 	send_phy_packet.closure    = ptr_to_u64(closure);
 	send_phy_packet.data[0]    =  be32_to_cpu(data);
diff --git a/src/fw.h b/src/fw.h
index bc374d5..b17d857 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -69,7 +69,6 @@ struct device {
 
 struct request_closure {
 	void *data;
-	size_t length;
 	unsigned long tag;
 };
 

commit 824ababa4dfe80df6598f2125e343a5f29222163
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Wed Jul 14 17:33:37 2010 +0200

    Implement raw1394_(start_)phy_packet_write() on firewire-core
    
    Requires kernel 2.6.36 or newer at runtime and linux-headers 2.6.36 or newer
    at build time.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/dispatch.c b/src/dispatch.c
index 17eb28d..72a45a4 100644
--- a/src/dispatch.c
+++ b/src/dispatch.c
@@ -292,7 +292,7 @@ int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data)
 		return -1;
 	}
 	if (handle->is_fw)
-		return fw_phy_packet_write(handle->mode.fw, data);
+		return fw_phy_packet_write(handle, data);
 	else
 		return ieee1394_phy_packet_write(handle, data);
 }
diff --git a/src/fw.c b/src/fw.c
index 03974a2..d53a50e 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -340,6 +340,16 @@ handle_device_event(raw1394handle_t handle,
 		       sizeof u->iso_resource);
 		return 0;
 #endif
+
+#ifdef FW_CDEV_EVENT_PHY_PACKET_SENT /* added in kernel 2.6.36 */
+	case FW_CDEV_EVENT_PHY_PACKET_SENT:
+		rc = u64_to_ptr(u->phy_packet.closure);
+		errcode = fw_to_raw1394_errcode(u->phy_packet.rcode);
+		tag = rc->tag;
+		free(rc);
+
+		return fwhandle->tag_handler(handle, tag, errcode);
+#endif
 	default:
 	case FW_CDEV_EVENT_ISO_INTERRUPT:
 		/* Never happens. */
@@ -987,20 +997,6 @@ int fw_wake_up(fw_handle_t handle)
 	return fw_echo_request(handle, 0);
 }
 
-int fw_phy_packet_write (fw_handle_t handle, quadlet_t data)
-{
-	errno = ENOSYS;
-	return -1;
-}
-
-int
-fw_start_phy_packet_write(fw_handle_t handle,
-			       quadlet_t data, unsigned long tag)
-{
-	errno = ENOSYS;
-	return -1;
-}
-
 static int
 send_request(fw_handle_t handle, int tcode,
 	     nodeid_t node, nodeaddr_t addr,
@@ -1222,6 +1218,47 @@ fw_start_async_stream(fw_handle_t handle, unsigned int channel,
 			    0, addr, length, data, 0, NULL, rawtag);
 }
 
+int
+fw_start_phy_packet_write(fw_handle_t handle, quadlet_t data, unsigned long tag)
+{
+#ifdef FW_CDEV_IOC_SEND_PHY_PACKET /* added in kernel 2.6.36 */
+	struct fw_cdev_send_phy_packet send_phy_packet;
+	struct request_closure *closure;
+	int retval;
+
+	if (handle->local_device == NULL) {
+		handle->err = -EPERM;
+		errno = EPERM;
+		return -1;
+	}
+
+	closure = malloc(sizeof *closure);
+	if (closure == NULL) {
+		handle->err = -RCODE_SEND_ERROR;
+		errno = fw_errcode_to_errno(handle->err);
+		return -1;
+	}
+
+	closure->data   = NULL;
+	closure->length = 0;
+	closure->tag    = tag;
+
+	send_phy_packet.closure    = ptr_to_u64(closure);
+	send_phy_packet.data[0]    =  be32_to_cpu(data);
+	send_phy_packet.data[1]    = ~be32_to_cpu(data);
+	send_phy_packet.generation = handle->local_device->generation;
+	retval = ioctl(handle->local_device->fd, FW_CDEV_IOC_SEND_PHY_PACKET,
+		       &send_phy_packet);
+	if (retval < 0)
+		free(closure);
+
+	return retval;
+#else
+	errno = ENOSYS;
+	handle->err = -errno;
+	return -1;
+#endif
+}
 
 int
 fw_start_async_send(fw_handle_t handle,
@@ -1358,6 +1395,32 @@ fw_async_stream(raw1394handle_t handle, unsigned int channel,
 }
 
 int
+fw_phy_packet_write(raw1394handle_t handle, quadlet_t data)
+{
+	fw_handle_t fwhandle = handle->mode.fw;
+	struct raw1394_reqhandle reqhandle;
+	struct sync_data sd = { 0, 0 };
+	int err;
+
+	reqhandle.callback = sync_callback;
+	reqhandle.data = &sd;
+
+	err = fw_start_phy_packet_write(fwhandle, data,
+					(unsigned long) &reqhandle);
+
+	while (!sd.done) {
+		if (err < 0)
+			return err;
+		err = fw_loop_iterate(handle);
+	}
+
+	fwhandle->err = sd.err;
+	errno = fw_errcode_to_errno(sd.err);
+
+	return (errno ? -1 : 0);
+}
+
+int
 fw_async_send(fw_handle_t handle,
 		   size_t length, size_t header_length,
 		   unsigned int expect_response,
diff --git a/src/fw.h b/src/fw.h
index b0ff169..bc374d5 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -159,9 +159,6 @@ int fw_arm_get_buf(fw_handle_t handle, nodeaddr_t start,
 		   size_t length, void *buf);
 int fw_echo_request(fw_handle_t handle, quadlet_t data);
 int fw_wake_up(fw_handle_t handle);
-int fw_phy_packet_write (fw_handle_t handle, quadlet_t data);
-int fw_start_phy_packet_write(fw_handle_t handle,
-		   quadlet_t data, unsigned long tag);
 int fw_start_read(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
 		   size_t length, quadlet_t *buffer, unsigned long tag);
 int fw_start_write(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
@@ -176,6 +173,8 @@ int fw_start_async_stream(fw_handle_t handle, unsigned int channel,
 		   unsigned int tag, unsigned int sy,
 		   unsigned int speed, size_t length, quadlet_t *data,
 		   unsigned long rawtag);
+int fw_start_phy_packet_write(fw_handle_t handle,
+		   quadlet_t data, unsigned long tag);
 int fw_start_async_send(fw_handle_t handle,
 		   size_t length, size_t header_length,
 		   unsigned int expect_response,
@@ -193,6 +192,7 @@ int fw_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
 int fw_async_stream(raw1394handle_t handle, unsigned int channel,
 		   unsigned int tag, unsigned int sy, unsigned int speed,
 		   size_t length, quadlet_t *data);
+int fw_phy_packet_write(raw1394handle_t handle, quadlet_t data);
 int fw_async_send(fw_handle_t handle,
 		   size_t length, size_t header_length,
 		   unsigned int expect_response,

commit 926e9ea3ad43b3db4f5fea96699718677d747bac
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sun Jun 20 21:50:09 2010 +0200

    Filter incoming requests per card
    
    If multiple cards are installed, firewire-core will emit requests from
    nodes on any of the cards to clients.  This is not expected by
    libraw1394 clients since a raw1394handle_t is bound to a single card
    alias port.
    
    On kernel 2.6.36 and newer we can filter out requests from other cards.
    Note that we still need to call the response ioctl in order to release
    kernel resources associated with an inbound transaction.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw.c b/src/fw.c
index e5c23d1..03974a2 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -220,14 +220,14 @@ handle_lost_device(fw_handle_t handle, int i)
 struct address_closure {
 	int (*callback)(raw1394handle_t handle, struct address_closure *ac,
 			int tcode, unsigned long long offset,
-			int source_node_id, unsigned kernel_handle,
+			int source_node_id, int card, unsigned kernel_handle,
 			size_t length, void *data);
 };
 
 static int
 handle_fcp_request(raw1394handle_t handle, struct address_closure *ac,
 		   int tcode, unsigned long long offset, int source_node_id,
-		   unsigned kernel_handle, size_t length, void *data)
+		   int card, unsigned kernel_handle, size_t length, void *data)
 {
 	struct fw_cdev_send_response response;
 	int is_response;
@@ -247,6 +247,9 @@ handle_fcp_request(raw1394handle_t handle, struct address_closure *ac,
 		  FW_CDEV_IOC_SEND_RESPONSE, &response) < 0)
 		return -1;
 
+	if (card != handle->mode.fw->card)
+		return 0;
+
 	if (response.rcode != RCODE_COMPLETE)
 		return 0;
 
@@ -315,6 +318,7 @@ handle_device_event(raw1394handle_t handle,
 				    u->request.offset,
 				    /* wild guess, but can't do better */
 				    fwhandle->devices[i].node_id,
+				    fwhandle->card,
 				    u->request.handle,
 				    u->request.length, u->request.data);
 
@@ -324,6 +328,7 @@ handle_device_event(raw1394handle_t handle,
 		return ac->callback(handle, ac, u->request2.tcode,
 				    u->request2.offset,
 				    u->request2.source_node_id,
+				    u->request2.card,
 				    u->request2.handle,
 				    u->request2.length, u->request2.data);
 #endif
@@ -673,6 +678,7 @@ int fw_set_port(fw_handle_t handle, int port)
 		if (reset.node_id == reset.local_node_id)
 			handle->local_device = &handle->devices[i];
 
+		handle->card = get_info.card;
 		handle->generation = reset.generation;
 		handle->abi_version = get_info.version;
 
@@ -730,7 +736,7 @@ struct allocation {
 static int
 handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 		   int tcode, unsigned long long offset, int source_node_id,
-		   unsigned kernel_handle, size_t length, void *data)
+		   int card, unsigned kernel_handle, size_t length, void *data)
 {
 	fw_handle_t fwhandle = handle->mode.fw;
 	struct allocation *allocation = (struct allocation *) ac;
@@ -809,6 +815,13 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 			return -1;
 	}
 
+	/*
+	 * libraw1394 clients do not expect requests from nodes on
+	 * a card other than the one set by raw1394_set_port().
+	 */
+	if (card != fwhandle->card)
+		return 0;
+
 	if (!(allocation->notification_options & type))
 		return 0;
 
diff --git a/src/fw.h b/src/fw.h
index fe61b20..b0ff169 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -79,6 +79,7 @@ struct fw_handle {
 	struct port ports[MAX_PORTS];
 	int port_count;
 	int err;
+	int card;
 	int generation;
 	int abi_version;
 	void *userdata;

commit d3ace3dfb4a14aea275fda605d2856e307afddc1
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Thu Aug 5 11:50:32 2010 +0200

    Fix FCP and ARM source node ID on firewire-core
    
    The firewire-core (juju) backend of libraw1394 installs address range
    mappings on the default ioctl fd, i.e. a file that represents a random
    device on the chosen port.  It receives incoming requests from any
    sender node via this address range mapping.  Due to a kernel ABI
    limitation, the sender node ID is not known though.  So far libraw1394
    simply assumed the node ID of the device that provided the default
    ioctl fd.  This only works if there is only one accessible fd on the
    entire bus.
    
    This limitation caused for example libffado to fail to work with
    another AV/C or IIDC device attached to the bus, because node IDs of
    FCP requests and FCP responses did not match since the latter were
    wrong.  FCP clients which did not check sender node IDs were seemingly
    not affected by this bug.  The bug is fixed by a kernel ABI extension
    in Linux 2.6.36.  This libraw1394 change implements libraw1394's
    counterpart to this ABI extension.
    
    Hence this libraw1394 fix requires
      - kernel-headers 2.6.36 or later at build time of libraw1394
      - kernel 2.6.36 or later at runtime.
    Otherwise, libraw1394 simply degrades to the faulty previous behaviour.
    
    Side note:  The change of IMPLEMENTED_CDEV_ABI_VERSION to 4 requires
    that we fill in struct fw_cdev_allocate.region_end which was added in
    the ABI v4.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw.c b/src/fw.c
index 5f5bc69..e5c23d1 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -28,7 +28,11 @@
 /*
  * ABI version history is documented in linux/firewire-cdev.h.
  */
+#ifdef FW_CDEV_EVENT_REQUEST2
+#define IMPLEMENTED_CDEV_ABI_VERSION	4
+#else
 #define IMPLEMENTED_CDEV_ABI_VERSION	2
+#endif
 
 int
 fw_errcode_to_errno(raw1394_errcode_t errcode)
@@ -215,41 +219,41 @@ handle_lost_device(fw_handle_t handle, int i)
 
 struct address_closure {
 	int (*callback)(raw1394handle_t handle, struct address_closure *ac,
-			struct fw_cdev_event_request *request, int i);
+			int tcode, unsigned long long offset,
+			int source_node_id, unsigned kernel_handle,
+			size_t length, void *data);
 };
 
 static int
 handle_fcp_request(raw1394handle_t handle, struct address_closure *ac,
-		   struct fw_cdev_event_request *request, int i)
+		   int tcode, unsigned long long offset, int source_node_id,
+		   unsigned kernel_handle, size_t length, void *data)
 {
 	struct fw_cdev_send_response response;
 	int is_response;
 
-	response.handle = request->handle;
-	response.rcode  = RCODE_COMPLETE;
-	response.length = 0;
-	response.data   = 0;
+	response.handle	= kernel_handle;
+	response.rcode	= RCODE_COMPLETE;
+	response.length	= 0;
+	response.data	= 0;
 
 	if (handle->mode.fw->fcp_handler == NULL)
 		response.rcode = RCODE_ADDRESS_ERROR;
 
-	if (request->tcode >= TCODE_WRITE_RESPONSE)
+	if (tcode >= TCODE_WRITE_RESPONSE)
 		response.rcode = RCODE_CONFLICT_ERROR;
 
-	if (ioctl(handle->mode.fw->devices[i].fd,
+	if (ioctl(handle->mode.fw->ioctl_fd,
 		  FW_CDEV_IOC_SEND_RESPONSE, &response) < 0)
 		return -1;
 
 	if (response.rcode != RCODE_COMPLETE)
 		return 0;
 
-	is_response = request->offset >= CSR_REGISTER_BASE + CSR_FCP_RESPONSE;
+	is_response = offset >= CSR_REGISTER_BASE + CSR_FCP_RESPONSE;
 
-	return handle->mode.fw->fcp_handler(handle,
-				   handle->mode.fw->devices[i].node_id,
-				   is_response,
-				   request->length,
-				   (unsigned char *) request->data);
+	return handle->mode.fw->fcp_handler(handle, source_node_id,
+					    is_response, length, data);
 }
 
 static int
@@ -307,7 +311,22 @@ handle_device_event(raw1394handle_t handle,
 
 	case FW_CDEV_EVENT_REQUEST:
 		ac = u64_to_ptr(u->request.closure);
-		return ac->callback(handle, ac, &u->request, i);
+		return ac->callback(handle, ac, u->request.tcode,
+				    u->request.offset,
+				    /* wild guess, but can't do better */
+				    fwhandle->devices[i].node_id,
+				    u->request.handle,
+				    u->request.length, u->request.data);
+
+#ifdef FW_CDEV_EVENT_REQUEST2 /* added in kernel 2.6.36 */
+	case FW_CDEV_EVENT_REQUEST2:
+		ac = u64_to_ptr(u->request.closure);
+		return ac->callback(handle, ac, u->request2.tcode,
+				    u->request2.offset,
+				    u->request2.source_node_id,
+				    u->request2.handle,
+				    u->request2.length, u->request2.data);
+#endif
 
 #ifdef FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED /* added in kernel 2.6.30 */
 	case FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED:
@@ -695,7 +714,7 @@ struct request_response_block {
 };
 
 struct allocation {
-	struct address_closure closure;
+	struct address_closure closure; /* must be first member */
 	struct allocation *next;
 	__u32 handle;
 	byte_t *buffer;
@@ -710,7 +729,8 @@ struct allocation {
 
 static int
 handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
-		   struct fw_cdev_event_request *request, int i)
+		   int tcode, unsigned long long offset, int source_node_id,
+		   unsigned kernel_handle, size_t length, void *data)
 {
 	fw_handle_t fwhandle = handle->mode.fw;
 	struct allocation *allocation = (struct allocation *) ac;
@@ -718,19 +738,19 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 	struct fw_cdev_send_response response;
 	arm_options_t type;
 	size_t in_length;
-	int offset;
+	int pos;
 
-	offset = request->offset - allocation->offset;
-	response.handle = request->handle;
+	pos = offset - allocation->offset;
+	response.handle = kernel_handle;
 
-	switch (request->tcode) {
+	switch (tcode) {
 	case TCODE_WRITE_QUADLET_REQUEST:
 	case TCODE_WRITE_BLOCK_REQUEST:
 		printf("got write request, offset=0x%012llx, length=%d\n",
-		       request->offset, request->length);
+		       offset, (int)length);
 
 		type = RAW1394_ARM_WRITE;
-		in_length = request->length;
+		in_length = length;
 		response.rcode  = RCODE_COMPLETE;
 		response.length = 0;
 		response.data   = 0;
@@ -739,18 +759,29 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 	case TCODE_READ_QUADLET_REQUEST:
 	case TCODE_READ_BLOCK_REQUEST:
 		printf("got read request, offset=0x%012llx, length=%d\n",
-		       request->offset, request->length);
+		       offset, (int)length);
 
 		type = RAW1394_ARM_READ;
 		in_length = 0;
 		response.rcode = RCODE_COMPLETE;
-		response.length = request->length;
-		response.data = ptr_to_u64(allocation->data + offset);
+		response.length = length;
+		response.data = ptr_to_u64(allocation->data + pos);
 		break;
 
 	case TCODE_LOCK_REQUEST:
+		/*
+		 * TCODE_LOCK_REQUEST is generated by ABI v3 and older, cannot
+		 * be handled.  Fall through for now.  FIXME.
+		 */
+	case TCODE_LOCK_MASK_SWAP:
+	case TCODE_LOCK_COMPARE_SWAP:
+	case TCODE_LOCK_FETCH_ADD:
+	case TCODE_LOCK_LITTLE_ADD:
+	case TCODE_LOCK_BOUNDED_ADD:
+	case TCODE_LOCK_WRAP_ADD:
+	case TCODE_LOCK_VENDOR_DEPENDENT:
 		type = RAW1394_ARM_LOCK;
-		in_length = request->length;
+		in_length = length;
 		response.length = 4;
 		break;
 
@@ -764,17 +795,16 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 		response.rcode  = RCODE_TYPE_ERROR;
 		response.length = 0;
 		response.data   = 0;
-		if (ioctl(fwhandle->devices[i].fd,
+		if (ioctl(fwhandle->ioctl_fd,
 			  FW_CDEV_IOC_SEND_RESPONSE, &response) < 0)
 			return -1;
 	} else if (!(allocation->client_transactions & type)) {
 		if (type == RAW1394_ARM_WRITE)
-			memcpy(allocation->data + offset,
-			       request->data, request->length);
+			memcpy(allocation->data + pos, data, length);
 		else if (type == RAW1394_ARM_LOCK)
 			/* FIXME: do lock ops here */;
 
-		if (ioctl(fwhandle->devices[i].fd,
+		if (ioctl(fwhandle->ioctl_fd,
 			  FW_CDEV_IOC_SEND_RESPONSE, &response) < 0)
 			return -1;
 	}
@@ -792,30 +822,28 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 	rrb->request_response.response = &rrb->response;
 
 	rrb->request.destination_nodeid = fwhandle->reset.local_node_id;
-	rrb->request.source_nodeid = fwhandle->devices[i].node_id;
-	rrb->request.destination_offset = request->offset;
+	rrb->request.source_nodeid      = source_node_id;
+	rrb->request.destination_offset = offset;
 	rrb->request.tlabel = 0;
-	if (request->tcode < 0x10) {
-		rrb->request.tcode = request->tcode;
+	if (tcode < 0x10) {
+		rrb->request.tcode = tcode;
 		rrb->request.extended_transaction_code = 0;
 	} else {
 		rrb->request.tcode = TCODE_LOCK_REQUEST;
-		rrb->request.extended_transaction_code = request->tcode - 0x10;
+		rrb->request.extended_transaction_code = tcode - 0x10;
 	}
 	rrb->request.generation = fwhandle->reset.generation;
 	rrb->request.buffer_length = in_length;
 	rrb->request.buffer = rrb->data;
-	memcpy(rrb->request.buffer, request->data, in_length);
+	memcpy(rrb->request.buffer, data, in_length);
 
 	rrb->response.response_code = response.rcode;
 	rrb->response.buffer_length = response.length;
 	rrb->response.buffer = rrb->data + in_length;
-	memcpy(rrb->response.buffer,
-	       allocation->data + offset, response.length);
+	memcpy(rrb->response.buffer, allocation->data + pos, response.length);
 
 	return fwhandle->arm_tag_handler(handle, allocation->tag, type,
-				       request->length,
-				       &rrb->request_response);
+					 length, &rrb->request_response);
 }
 
 int
@@ -849,7 +877,9 @@ fw_arm_register(fw_handle_t handle, nodeaddr_t start,
 	request.offset = start;
 	request.length = length;
 	request.closure = ptr_to_u64(&allocation->closure);
-
+#if IMPLEMENTED_CDEV_ABI_VERSION >= 4
+	request.region_end = start + length;
+#endif
 	retval = ioctl(handle->ioctl_fd, FW_CDEV_IOC_ALLOCATE, &request);
 	if (retval < 0) {
 		free(allocation);
@@ -1343,6 +1373,9 @@ fw_start_fcp_listen(fw_handle_t handle)
 	request.offset = CSR_REGISTER_BASE + CSR_FCP_COMMAND;
 	request.length = CSR_FCP_END - CSR_FCP_COMMAND;
 	request.closure = ptr_to_u64(closure);
+#if IMPLEMENTED_CDEV_ABI_VERSION >= 4
+	request.region_end = CSR_REGISTER_BASE + CSR_FCP_END;
+#endif
 	if (ioctl(handle->ioctl_fd, FW_CDEV_IOC_ALLOCATE, &request) < 0)
 		return -1;
 

commit 3fc1f00be39abe13d603f020d3f257c62d9f97ea
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sun Jun 20 19:02:53 2010 +0200

    Rename a few kernel ABI testing helpers
    
    Use more uniform names along the lines of abi_has_some_feature(...).
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 5193b9a..253ce1d 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -156,9 +156,14 @@ int fw_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
 	return 0;
 }
 
+static inline int abi_has_iso_rx_timestamps(fw_handle_t handle)
+{
+	return handle->abi_version >= 2;
+}
+
 static inline int recv_header_length(fw_handle_t handle)
 {
-	return handle->abi_version >= 2 ? 8 : 4;
+	return abi_has_iso_rx_timestamps(handle) ? 8 : 4;
 }
 
 static int
@@ -179,11 +184,9 @@ flush_recv_packets(raw1394handle_t handle,
 	quadlet_t header, *p, *end;
 	unsigned int len, cycle, dropped;
 	unsigned char channel, tag, sy;
-	int header_has_timestamp;
 
 	p = interrupt->header;
 	end = (void *) interrupt->header + interrupt->header_length;
-	header_has_timestamp = fwhandle->abi_version >= 2;
 	/*
 	 * This is bogus, but it's the best we can do without accurate
 	 * timestamps.  Assume that the first packet was received
@@ -192,7 +195,7 @@ flush_recv_packets(raw1394handle_t handle,
 	 * later.  This also assumes that the interrupt event happened
 	 * immediately after the last packet was received.
 	 */
-	if (!header_has_timestamp) {
+	if (!abi_has_iso_rx_timestamps(fwhandle)) {
 		cycle = interrupt->cycle;
 		cycle &= 0x1fff;
 		cycle += 8000;
@@ -209,7 +212,7 @@ flush_recv_packets(raw1394handle_t handle,
 		channel = (header >> 8) & 0x3f;
 		sy = header & 0x0f;
 
-		if (header_has_timestamp)
+		if (abi_has_iso_rx_timestamps(fwhandle))
 			cycle = be32_to_cpu(*p++) & 0x1fff;
 		else {
 			cycle++;
@@ -293,6 +296,8 @@ static int handle_iso_event(raw1394handle_t handle,
 		int cycle;
 
 		fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
+
+		/* Check whether the ABI version provides iso tx timestamps. */
 		if (interrupt->header_length) {
 			/*
 			 * Take the cycle of the last packet transmitted, add
diff --git a/src/fw.c b/src/fw.c
index df825c9..5f5bc69 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -1445,7 +1445,7 @@ iso_resource_modify(raw1394handle_t handle, unsigned int bandwidth,
 	return 0;
 }
 
-static inline int abi_v2_available(raw1394handle_t handle)
+static inline int abi_has_iso_resource_management(raw1394handle_t handle)
 {
 	return handle->mode.fw->abi_version >= 2;
 }
@@ -1459,7 +1459,7 @@ iso_resource_modify(raw1394handle_t handle, unsigned int bandwidth,
 	return -1;
 }
 
-static inline int abi_v2_available(raw1394handle_t handle)
+static inline int abi_has_iso_resource_management(raw1394handle_t handle)
 {
 	return 0;
 }
@@ -1470,7 +1470,7 @@ int
 fw_bandwidth_modify(raw1394handle_t handle, unsigned int bandwidth,
 		    enum raw1394_modify_mode mode)
 {
-	if (abi_v2_available(handle))
+	if (abi_has_iso_resource_management(handle))
 		return iso_resource_modify(handle, bandwidth, -1, mode);
 	else
 		return ieee1394_bandwidth_modify(handle, bandwidth, mode);
@@ -1480,7 +1480,7 @@ int
 fw_channel_modify(raw1394handle_t handle, unsigned int channel,
 		  enum raw1394_modify_mode mode)
 {
-	if (abi_v2_available(handle))
+	if (abi_has_iso_resource_management(handle))
 		return iso_resource_modify(handle, 0, channel, mode);
 	else
 		return ieee1394_channel_modify(handle, channel, mode);

commit a29d69af5d8fa981722a92a058c24f4af4059702
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sun Jun 20 18:03:33 2010 +0200

    Do not use a random FW_CDEV_VERSION as our implemented ABI version
    
    Since linux/firewire-cdev.h header file and libraw1394 sources are
    distributed separately, it is wrong to fill in a constant from that
    header into the FW_CDEV_IOC_GET_INFO ioctl as the ABI version which
    libraw1394 supports.  This may not be forward compatible if an old
    libraw1394 is compiled with a new kernel header and ran on top of a
    kernel that implements new features that require a compatible
    userland.
    
    OK, the damage is already done in released versions of libraw1394.
    Hence the FW_CDEV_VERSION of the kernel header file is not going to
    be updated anymore in future kernel versions.  (Only the version
    internally to firewire-core will be incremented further.)
    
    But let's remove the buggy usage of FW_CDEV_VERSION nevertheless.
    Developers of other firewire-cdev client programs might look at
    libraw1394 sources.  The libraw1394 sources should not teach them
    how to do it wrong.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw.c b/src/fw.c
index 6c851e0..df825c9 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -25,6 +25,11 @@
 #include "fw.h"
 #include "raw1394_private.h"
 
+/*
+ * ABI version history is documented in linux/firewire-cdev.h.
+ */
+#define IMPLEMENTED_CDEV_ABI_VERSION	2
+
 int
 fw_errcode_to_errno(raw1394_errcode_t errcode)
 {
@@ -150,7 +155,7 @@ scan_devices(fw_handle_t handle)
 			continue;
 		memset(&get_info, 0, sizeof(get_info));
 		memset(&reset, 0, sizeof(reset));
-		get_info.version = FW_CDEV_VERSION;
+		get_info.version = IMPLEMENTED_CDEV_ABI_VERSION;
 		get_info.rom = 0;
 		get_info.rom_length = 0;
 		get_info.bus_reset = ptr_to_u64(&reset);
@@ -355,7 +360,7 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
 		}
 	}
 
-	info.version = FW_CDEV_VERSION;
+	info.version = IMPLEMENTED_CDEV_ABI_VERSION;
 	info.rom = 0;
 	info.rom_length = 0;
 	info.bus_reset = ptr_to_u64(&reset);
@@ -607,7 +612,7 @@ int fw_set_port(fw_handle_t handle, int port)
 
 		memset(&get_info, 0, sizeof(get_info));
 		memset(&reset, 0, sizeof(reset));
-		get_info.version = FW_CDEV_VERSION;
+		get_info.version = IMPLEMENTED_CDEV_ABI_VERSION;
 		get_info.rom = 0;
 		get_info.rom_length = 0;
 		get_info.bus_reset = ptr_to_u64(&reset);
@@ -1378,7 +1383,7 @@ fw_get_config_rom(fw_handle_t handle, quadlet_t *buffer,
 	}
 
 	memset(&get_info, 0, sizeof(get_info));
-	get_info.version = FW_CDEV_VERSION;
+	get_info.version = IMPLEMENTED_CDEV_ABI_VERSION;
 	get_info.rom = ptr_to_u64(buffer);
 	get_info.rom_length = buffersize;
 	get_info.bus_reset = 0;

commit 8af54fd97d43de388b687115f4ca5e6645c3777e
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sat Jun 5 16:55:55 2010 +0200

    tools/dumpiso: Add write() return code checks, fix harmless format string bug
    
    Addresses a few compiler warnings about unused results and format string
    mismatch.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/tools/dumpiso.c b/tools/dumpiso.c
index 02d84c0..d4b2c1b 100644
--- a/tools/dumpiso.c
+++ b/tools/dumpiso.c
@@ -163,13 +163,12 @@ void open_dumpfile()
                 return;
         }
 
-        file = open(filename, O_CREAT | O_WRONLY, 0666);
+        file = creat(filename, 0666);
         if (file < 0) {
                 perror("dumpfile open");
                 exit(1);
         }
-        
-        ftruncate(file, 0);
+
         write_header();
 }
 
@@ -180,18 +179,21 @@ iso_handler(raw1394handle_t handle, unsigned char *data,
         unsigned int dropped)
 {
         int ret;
+        unsigned char pad = 0;
         static unsigned int counter = 0;
 
         if (++counter % 1000 == 0)
                 fprintf(stderr, "\r%uK packets", counter/1000);
 
         /* write header */
-        write(file, &length, sizeof(length));
-        write(file, &channel, sizeof(channel));
-        write(file, &tag, sizeof(tag));
-        write(file, &sy, sizeof(sy));
-        sy = 0;
-        write(file, &sy, sizeof(sy));
+        if (write(file, &length,  sizeof(length))  != sizeof(length)  ||
+            write(file, &channel, sizeof(channel)) != sizeof(channel) ||
+            write(file, &tag,     sizeof(tag))     != sizeof(tag)     ||
+            write(file, &sy,      sizeof(sy))      != sizeof(sy)      ||
+            write(file, &pad,     sizeof(pad))     != sizeof(pad)) {
+                perror("data write");
+                return RAW1394_ISO_ERROR;
+        }
 
         while (length) {
                 ret = write(file, data, length);
@@ -215,7 +217,7 @@ int main(int argc, char **argv)
         parse_args(argc, argv);
 
         fprintf(stderr, "port: %ld\nchannels: %#016llx\nfile: %s\n", which_port,
-                listen_channels, filename);
+                (long long unsigned)listen_channels, filename);
 
         handle = raw1394_new_handle();
         if (!handle) {

commit b40bb768916a4c8da5ab49ea2df68c693a53ccc3
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sat Jun 5 16:36:35 2010 +0200

    tools/testlibraw: Fix a harmless format string bug
    
    The compiler warned that size_t and %d don't go well together.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index ea79bc7..6547c00 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -55,7 +55,7 @@ int my_fcp_handler(raw1394handle_t handle, nodeid_t nodeid, int response,
                    size_t length, unsigned char *data)
 {
 	printf("    got fcp %s from node %d of %d bytes:",
-	       (response ? "response" : "command"), nodeid & 0x3f, length);
+	       (response ? "response" : "command"), nodeid & 0x3f, (int)length);
 
 	if (memcmp(fcp_data, data, sizeof fcp_data) != 0)
 		printf("ERROR: fcp payload not correct\n");
@@ -129,7 +129,7 @@ test_config_rom(raw1394handle_t handle)
 	retval = raw1394_get_config_rom(handle, rom, 0x100,
 					&rom_size, &rom_version);
 	printf("    get_config_rom returned %d, romsize %d, rom_version %d\n",
-	       retval, rom_size, rom_version);
+	       retval, (int)rom_size, rom_version);
 	printf("    here are the first 10 quadlets:\n");
 	for (i = 0; i < 10; i++)
 		printf("    0x%08x\n", rom[i]);

commit 808cc7ee2cbca2ce560770d6bc35ee70b3a4ae22
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sat Jun 5 15:21:00 2010 +0200

    Always imply iso shutdown in fw_destroy_handle
    
    because ieee1394_destroy_handle does it too.  Otherwise, clients which
    rely on the ieee1394 backend behaviour leak memory when running on the
    juju backend.
    
    Also add the ability to call fw_iso_shutdown multiple times or before
    a successful context initialization.  Faulty clients might rely on it
    based on ieee1394 backend behaviour.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 1829fd0..5193b9a 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -602,6 +602,9 @@ void fw_iso_stop(fw_handle_t handle)
 
 void fw_iso_shutdown(fw_handle_t handle)
 {
+	if (handle->iso.packets == NULL)
+		return;
+
 	munmap(handle->iso.buffer,
 	       handle->iso.buf_packets * handle->iso.max_packet_size);
 	if (handle->iso.state != ISO_STOPPED)
diff --git a/src/fw.c b/src/fw.c
index f92c1b6..6c851e0 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -502,9 +502,8 @@ void fw_destroy_handle(fw_handle_t handle)
 
 		close(handle->devices[i].fd);
 	}
-
+	fw_iso_shutdown(handle);
 	close(handle->epoll_fd);
-
 	free(handle);
 
 	return;

commit c18094afb2a2bb826dc93bedd4301aab0024ef80
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sat Jun 5 16:11:57 2010 +0200

    Treat the kernel's iso context handle as opaque item
    
    Libraw1394 must not rely on the kernel always handing out the value 0
    as handle of the (first) allocated isochronous I/O context.  For now
    this assumption is true but it may not stay that way forever.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 7f2fbc3..1829fd0 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -58,7 +58,7 @@ queue_packet(fw_handle_t handle,
 		queue_iso.packets = ptr_to_u64(handle->iso.packets);
 		queue_iso.size    = handle->iso.packet_index * sizeof handle->iso.packets[0];
 		queue_iso.data    = ptr_to_u64(handle->iso.first_payload);
-		queue_iso.handle  = 0;
+		queue_iso.handle  = handle->iso.kernel_handle;
 		handle->iso.packet_index = 0;
 		handle->iso.first_payload = handle->iso.head;
 
@@ -143,7 +143,7 @@ int fw_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
 		start_iso.sync   = 0; /* unused */
 		start_iso.tags   = 0; /* unused */
 		start_iso.cycle  = start_on_cycle;
-		start_iso.handle = 0;
+		start_iso.handle = fwhandle->iso.kernel_handle;
 
 		retval = ioctl(fwhandle->iso.fd,
 			       FW_CDEV_IOC_START_ISO, &start_iso);
@@ -262,7 +262,7 @@ int fw_iso_recv_start(fw_handle_t handle, int start_on_cycle,
 		tag_mask == -1 ? FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS : tag_mask;
 	/* sync is documented as 'not used' */
 	start_iso.sync = 0;
-	start_iso.handle = 0;
+	start_iso.handle = handle->iso.kernel_handle;
 
 	if (ioctl(handle->iso.fd, FW_CDEV_IOC_START_ISO, &start_iso))
 		return -1;
@@ -351,7 +351,7 @@ int fw_iso_xmit_write(raw1394handle_t handle, unsigned char *data,
 		/* Set this to 0 to indicate that we're running. */
 		fwhandle->iso.prebuffer = 0;
 		start_iso.cycle  = fwhandle->iso.start_on_cycle;
-		start_iso.handle = 0;
+		start_iso.handle = fwhandle->iso.kernel_handle;
 
 		retval = ioctl(fwhandle->iso.fd,
 			       FW_CDEV_IOC_START_ISO, &start_iso);
@@ -373,7 +373,7 @@ int fw_iso_xmit_sync(raw1394handle_t handle)
 	queue_iso.packets = ptr_to_u64(&skip);
 	queue_iso.size    = sizeof skip;
 	queue_iso.data    = 0;
-	queue_iso.handle  = 0;
+	queue_iso.handle  = fwhandle->iso.kernel_handle;
 
 	len = ioctl(fwhandle->iso.fd, FW_CDEV_IOC_QUEUE_ISO, &queue_iso);
 	if (len < 0)
@@ -501,6 +501,7 @@ iso_init(fw_handle_t handle, int type,
 		handle->iso.packets = NULL;
 		return retval;
 	}
+	handle->iso.kernel_handle = create.handle;
 
 	handle->iso.buffer =
 		mmap(NULL, buf_packets * handle->iso.max_packet_size,
@@ -587,7 +588,7 @@ void fw_iso_stop(fw_handle_t handle)
 {
 	struct fw_cdev_stop_iso stop_iso;
 
-	stop_iso.handle = 0;
+	stop_iso.handle = handle->iso.kernel_handle;
 	ioctl(handle->iso.fd, FW_CDEV_IOC_STOP_ISO, &stop_iso);
 
 	handle->iso.head = handle->iso.buffer;
diff --git a/src/fw.h b/src/fw.h
index c9596fd..fe61b20 100644
--- a/src/fw.h
+++ b/src/fw.h
@@ -109,6 +109,7 @@ struct fw_handle {
 		char *filename;
 		struct epoll_closure closure;
 		int fd;
+		unsigned kernel_handle;
 		int type;
 		int irq_interval;
 		int packet_phase;

commit c321058ae33d156ec45ac8fec7355cb57462bff8
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Thu Aug 5 11:50:32 2010 +0200

    Fix raw1394_iso_stop on firewire-core
    
    The argument to FW_CDEV_IOC_STOP_ISO was missing.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 5aac9fe..7f2fbc3 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -588,7 +588,7 @@ void fw_iso_stop(fw_handle_t handle)
 	struct fw_cdev_stop_iso stop_iso;
 
 	stop_iso.handle = 0;
-	ioctl(handle->iso.fd, FW_CDEV_IOC_STOP_ISO);
+	ioctl(handle->iso.fd, FW_CDEV_IOC_STOP_ISO, &stop_iso);
 
 	handle->iso.head = handle->iso.buffer;
 	handle->iso.tail = handle->iso.buffer;

commit 9d47becf251d8601e834e777d6f7f10eb62ec8dc
Author: Stefan Richter <stefanr@s5r6.in-berlin.de>
Date:   Sat Jun 5 14:55:53 2010 +0200

    Add missing malloc failure checks
    
    Also add errno = ENOMEM because it is said that that some malloc
    implementations might miss to do so.
    
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 88909dc..5aac9fe 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -463,8 +463,10 @@ iso_init(fw_handle_t handle, int type,
 	handle->iso.packet_count = 0;
 	handle->iso.packets =
 		malloc(handle->iso.irq_interval * sizeof handle->iso.packets[0]);
-	if (handle->iso.packets == NULL)
+	if (handle->iso.packets == NULL) {
+		errno = ENOMEM;
 		return -1;
+	}
 
 	handle->iso.fd = open(handle->iso.filename, O_RDWR);
 	if (handle->iso.fd < 0) {
diff --git a/src/fw.c b/src/fw.c
index d525ac9..f92c1b6 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -419,9 +419,13 @@ fw_handle_t fw_new_handle(void)
 	struct epoll_event ep;
 	int i;
 
-	memset(&ep, 0, sizeof(ep));
-
 	handle = malloc(sizeof *handle);
+	if (handle == NULL) {
+		errno = ENOMEM;
+		return NULL;
+	}
+
+	memset(&ep, 0, sizeof(ep));
 	memset(handle, 0, sizeof(*handle));
 
 	handle->tag_handler = default_tag_handler;
@@ -775,6 +779,10 @@ handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
 		return 0;
 
 	rrb = malloc(sizeof *rrb + in_length + response.length);
+	if (rrb == NULL) {
+		errno == ENOMEM;
+		return -1;
+	}
 
 	rrb->request_response.request = &rrb->request;
 	rrb->request_response.response = &rrb->response;
@@ -818,8 +826,10 @@ fw_arm_register(fw_handle_t handle, nodeaddr_t start,
 	int retval;
 
 	allocation = malloc(sizeof *allocation + length);
-	if (allocation == NULL)
+	if (allocation == NULL) {
+		errno = ENOMEM;
 		return -1;
+	}
 
 	allocation->closure.callback = handle_arm_request;
 	allocation->buffer = initial_value;
@@ -1318,8 +1328,10 @@ fw_start_fcp_listen(fw_handle_t handle)
 	struct address_closure *closure;
 
 	closure = malloc(sizeof *closure);
-	if (closure == NULL)
+	if (closure == NULL) {
+		errno = ENOMEM;
 		return -1;
+	}
 
 	closure->callback = handle_fcp_request;
 

commit b15039ceb814ee4c685deec554f342480391b775
Author: Peter Hurley <phurley@charter.net>
Date:   Fri Apr 16 14:15:40 2010 -0400

    Fix for overlooked device HUP with 'firewire' stack
    
    When EPOLLHUP event is received in fw_loop_iterate(), it is or'd
    with EPOLLERR. The EPOLLHUP event was then overlooked in
    handle_device_event() with unpredictable-but-generally bad results.
    
    This problem has been rediscovered several times.
    http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13330
    http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13779
    
    Reported-by: B.J. Buchalter <bj@mhlabs.com>
    Reported-by: Michael Thireos <mthireos@vanteon.com>
    Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

diff --git a/src/fw.c b/src/fw.c
index 7277253..d525ac9 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -262,7 +262,7 @@ handle_device_event(raw1394handle_t handle,
 	int i;
 
 	i = device - fwhandle->devices;
-	if (events == EPOLLHUP)
+	if (events & EPOLLHUP)
 		return handle_lost_device(fwhandle, i);
 
 	len = read(fwhandle->devices[i].fd,

-- 
Stefan Richter
-=====-==-=- =--= --===
http://arcgraph.de/sr/




