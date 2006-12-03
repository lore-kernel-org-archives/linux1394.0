Date: Sun, 3 Dec 2006 18:00:36 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 3/4] ieee1394: raw1394: reduce brace nesting depth, part 2
In-Reply-To: <tkrat.7471b430897aceb2@s5r6.in-berlin.de>
Message-ID: <tkrat.6487940bc9163523@s5r6.in-berlin.de>
References: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
	<tkrat.7471b430897aceb2@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Return early where possible, to reduce nested { } blocks.
Also remove a few redundant braces, parentheses, and initializations.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/raw1394.c | 1062 +++++++++++++++++--------------------
 1 files changed, 513 insertions(+), 549 deletions(-)

Index: linux/drivers/ieee1394/raw1394.c
===================================================================
--- linux.orig/drivers/ieee1394/raw1394.c	2006-12-03 17:42:30.000000000 +0100
+++ linux/drivers/ieee1394/raw1394.c	2006-12-03 17:42:30.000000000 +0100
@@ -990,43 +990,45 @@ static int arm_read(struct hpsb_host *ho
 	struct arm_addr *arm_addr = NULL;
 	struct arm_request *arm_req = NULL;
 	struct arm_response *arm_resp = NULL;
-	int found = 0, size = 0, rcode = -1;
-	struct arm_request_response *arm_req_resp = NULL;
+	int found, size, rcode;
+	struct arm_request_response *arm_req_resp;
 
 	DBGMSG("arm_read  called by node: %X"
 	       "addr: %4.4x %8.8x length: %Zu", nodeid,
 	       (u16) ((addr >> 32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
 	       length);
 	spin_lock_irqsave(&host_info_lock, irqflags);
-	hi = find_host_info(host);	/* search address-entry */
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			entry = fi->addr_list.next;
-			while (entry != &(fi->addr_list)) {
-				arm_addr =
-				    list_entry(entry, struct arm_addr,
-					       addr_list);
-				if (((arm_addr->start) <= (addr))
-				    && ((arm_addr->end) >= (addr + length))) {
-					found = 1;
-					break;
-				}
-				entry = entry->next;
-			}
-			if (found) {
+	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_ADDRESS_ERROR;
+	}
+
+	found = 0;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		entry = fi->addr_list.next;
+		while (entry != &fi->addr_list) {
+			arm_addr =
+			    list_entry(entry, struct arm_addr, addr_list);
+			if (arm_addr->start <= addr &&
+			    arm_addr->end >= addr + length) {
+				found = 1;
 				break;
 			}
+			entry = entry->next;
 		}
+		if (found)
+			break;
 	}
-	rcode = -1;
 	if (!found) {
 		printk(KERN_ERR "raw1394: arm_read FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
 		spin_unlock_irqrestore(&host_info_lock, irqflags);
-		return (RCODE_ADDRESS_ERROR);
-	} else {
+		return RCODE_ADDRESS_ERROR;
+	} else
 		DBGMSG("arm_read addr_entry FOUND");
-	}
+
+	rcode = -1;
 	if (arm_addr->rec_length < length) {
 		DBGMSG("arm_read blocklength too big -> rcode_data_error");
 		rcode = RCODE_DATA_ERROR;	/* hardware error, data is unavailable */
@@ -1034,10 +1036,8 @@ static int arm_read(struct hpsb_host *ho
 	if (rcode == -1) {
 		if (arm_addr->access_rights & ARM_READ) {
 			if (!(arm_addr->client_transactions & ARM_READ)) {
-				memcpy(buffer,
-				       (arm_addr->addr_space_buffer) + (addr -
-									(arm_addr->
-									 start)),
+				memcpy(buffer, arm_addr->addr_space_buffer +
+							addr - arm_addr->start,
 				       length);
 				DBGMSG("arm_read -> (rcode_complete)");
 				rcode = RCODE_COMPLETE;
@@ -1047,90 +1047,79 @@ static int arm_read(struct hpsb_host *ho
 			DBGMSG("arm_read -> rcode_type_error (access denied)");
 		}
 	}
-	if (arm_addr->notification_options & ARM_READ) {
-		DBGMSG("arm_read -> entering notification-section");
-		req = __alloc_pending_request(SLAB_ATOMIC);
-		if (!req) {
-			DBGMSG("arm_read -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		if (rcode == RCODE_COMPLETE) {
-			size =
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response) +
-			    length * sizeof(byte_t) +
-			    sizeof(struct arm_request_response);
-		} else {
-			size =
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response) +
-			    sizeof(struct arm_request_response);
-		}
-		req->data = kmalloc(size, SLAB_ATOMIC);
-		if (!(req->data)) {
-			free_pending_request(req);
-			DBGMSG("arm_read -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		req->free_data = 1;
-		req->file_info = fi;
-		req->req.type = RAW1394_REQ_ARM;
-		req->req.generation = get_hpsb_generation(host);
-		req->req.misc =
-		    (((length << 16) & (0xFFFF0000)) | (ARM_READ & 0xFF));
-		req->req.tag = arm_addr->arm_tag;
-		req->req.recvb = arm_addr->recvb;
-		req->req.length = size;
-		arm_req_resp = (struct arm_request_response *)(req->data);
-		arm_req = (struct arm_request *)((byte_t *) (req->data) +
-						 (sizeof
-						  (struct
-						   arm_request_response)));
-		arm_resp =
-		    (struct arm_response *)((byte_t *) (arm_req) +
-					    (sizeof(struct arm_request)));
-		arm_req->buffer = NULL;
-		arm_resp->buffer = NULL;
-		if (rcode == RCODE_COMPLETE) {
-			byte_t *buf =
-			    (byte_t *) arm_resp + sizeof(struct arm_response);
-			memcpy(buf,
-			       (arm_addr->addr_space_buffer) + (addr -
-								(arm_addr->
-								 start)),
-			       length);
-			arm_resp->buffer =
-			    int2ptr((arm_addr->recvb) +
-				    sizeof(struct arm_request_response) +
-				    sizeof(struct arm_request) +
-				    sizeof(struct arm_response));
-		}
-		arm_resp->buffer_length =
-		    (rcode == RCODE_COMPLETE) ? length : 0;
-		arm_resp->response_code = rcode;
-		arm_req->buffer_length = 0;
-		arm_req->generation = req->req.generation;
-		arm_req->extended_transaction_code = 0;
-		arm_req->destination_offset = addr;
-		arm_req->source_nodeid = nodeid;
-		arm_req->destination_nodeid = host->node_id;
-		arm_req->tlabel = (flags >> 10) & 0x3f;
-		arm_req->tcode = (flags >> 4) & 0x0f;
-		arm_req_resp->request = int2ptr((arm_addr->recvb) +
-						sizeof(struct
-						       arm_request_response));
-		arm_req_resp->response =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request));
-		queue_complete_req(req);
+
+	if (!(arm_addr->notification_options & ARM_READ)) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return rcode;
 	}
+
+	DBGMSG("arm_read -> entering notification-section");
+
+	req = __alloc_pending_request(SLAB_ATOMIC);
+	if (!req) {
+		DBGMSG("arm_read -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	size = sizeof(struct arm_request) +
+	       sizeof(struct arm_response) +
+	       sizeof(struct arm_request_response);
+	if (rcode == RCODE_COMPLETE)
+		size += length * sizeof(byte_t);
+
+	req->data = kmalloc(size, SLAB_ATOMIC);
+	if (!req->data) {
+		free_pending_request(req);
+		DBGMSG("arm_read -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	req->free_data = 1;
+	req->file_info = fi;
+	req->req.type = RAW1394_REQ_ARM;
+	req->req.generation = get_hpsb_generation(host);
+	req->req.misc = (((length << 16) & (0xFFFF0000)) | (ARM_READ & 0xFF));
+	req->req.tag = arm_addr->arm_tag;
+	req->req.recvb = arm_addr->recvb;
+	req->req.length = size;
+	arm_req_resp = (struct arm_request_response *)(req->data);
+	arm_req = (struct arm_request *)((byte_t *)(req->data) +
+					 sizeof(struct arm_request_response));
+	arm_resp = (struct arm_response *)((byte_t *)arm_req +
+					   sizeof(struct arm_request));
+	arm_req->buffer = NULL;
+	arm_resp->buffer = NULL;
+	if (rcode == RCODE_COMPLETE) {
+		byte_t *buf = (byte_t *)arm_resp + sizeof(struct arm_response);
+		memcpy(buf,
+		       arm_addr->addr_space_buffer + addr - arm_addr->start,
+		       length);
+		arm_resp->buffer = int2ptr(arm_addr->recvb +
+					   sizeof(struct arm_request_response) +
+					   sizeof(struct arm_request) +
+					   sizeof(struct arm_response));
+	}
+	arm_resp->buffer_length = rcode == RCODE_COMPLETE ? length : 0;
+	arm_resp->response_code = rcode;
+	arm_req->buffer_length = 0;
+	arm_req->generation = req->req.generation;
+	arm_req->extended_transaction_code = 0;
+	arm_req->destination_offset = addr;
+	arm_req->source_nodeid = nodeid;
+	arm_req->destination_nodeid = host->node_id;
+	arm_req->tlabel = (flags >> 10) & 0x3f;
+	arm_req->tcode = (flags >> 4) & 0x0f;
+	arm_req_resp->request = int2ptr(arm_addr->recvb +
+					sizeof(struct arm_request_response));
+	arm_req_resp->response = int2ptr(arm_addr->recvb +
+					 sizeof(struct arm_request_response) +
+					 sizeof(struct arm_request));
+	queue_complete_req(req);
+
 	spin_unlock_irqrestore(&host_info_lock, irqflags);
-	return (rcode);
+	return rcode;
 }
 
 static int arm_write(struct hpsb_host *host, int nodeid, int destid,
@@ -1144,43 +1133,46 @@ static int arm_write(struct hpsb_host *h
 	struct arm_addr *arm_addr = NULL;
 	struct arm_request *arm_req = NULL;
 	struct arm_response *arm_resp = NULL;
-	int found = 0, size = 0, rcode = -1, length_conflict = 0;
-	struct arm_request_response *arm_req_resp = NULL;
+	int found, size, rcode, length_conflict;
+	struct arm_request_response *arm_req_resp;
 
 	DBGMSG("arm_write called by node: %X"
 	       "addr: %4.4x %8.8x length: %Zu", nodeid,
 	       (u16) ((addr >> 32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
 	       length);
 	spin_lock_irqsave(&host_info_lock, irqflags);
-	hi = find_host_info(host);	/* search address-entry */
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			entry = fi->addr_list.next;
-			while (entry != &(fi->addr_list)) {
-				arm_addr =
-				    list_entry(entry, struct arm_addr,
-					       addr_list);
-				if (((arm_addr->start) <= (addr))
-				    && ((arm_addr->end) >= (addr + length))) {
-					found = 1;
-					break;
-				}
-				entry = entry->next;
-			}
-			if (found) {
+	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_ADDRESS_ERROR;
+	}
+
+	found = 0;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		entry = fi->addr_list.next;
+		while (entry != &fi->addr_list) {
+			arm_addr =
+			    list_entry(entry, struct arm_addr, addr_list);
+			if (arm_addr->start <= addr &&
+			    arm_addr->end >= addr + length) {
+				found = 1;
 				break;
 			}
+			entry = entry->next;
 		}
+		if (found)
+			break;
 	}
-	rcode = -1;
 	if (!found) {
 		printk(KERN_ERR "raw1394: arm_write FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
 		spin_unlock_irqrestore(&host_info_lock, irqflags);
-		return (RCODE_ADDRESS_ERROR);
-	} else {
+		return RCODE_ADDRESS_ERROR;
+	} else
 		DBGMSG("arm_write addr_entry FOUND");
-	}
+
+	length_conflict = 0;
+	rcode = -1;
 	if (arm_addr->rec_length < length) {
 		DBGMSG("arm_write blocklength too big -> rcode_data_error");
 		length_conflict = 1;
@@ -1189,9 +1181,8 @@ static int arm_write(struct hpsb_host *h
 	if (rcode == -1) {
 		if (arm_addr->access_rights & ARM_WRITE) {
 			if (!(arm_addr->client_transactions & ARM_WRITE)) {
-				memcpy((arm_addr->addr_space_buffer) +
-				       (addr - (arm_addr->start)), data,
-				       length);
+				memcpy(arm_addr->addr_space_buffer +
+				       addr - arm_addr->start, data, length);
 				DBGMSG("arm_write -> (rcode_complete)");
 				rcode = RCODE_COMPLETE;
 			}
@@ -1200,72 +1191,69 @@ static int arm_write(struct hpsb_host *h
 			DBGMSG("arm_write -> rcode_type_error (access denied)");
 		}
 	}
-	if (arm_addr->notification_options & ARM_WRITE) {
-		DBGMSG("arm_write -> entering notification-section");
-		req = __alloc_pending_request(SLAB_ATOMIC);
-		if (!req) {
-			DBGMSG("arm_write -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request my be retried */
-		}
-		size =
-		    sizeof(struct arm_request) + sizeof(struct arm_response) +
-		    (length) * sizeof(byte_t) +
-		    sizeof(struct arm_request_response);
-		req->data = kmalloc(size, SLAB_ATOMIC);
-		if (!(req->data)) {
-			free_pending_request(req);
-			DBGMSG("arm_write -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		req->free_data = 1;
-		req->file_info = fi;
-		req->req.type = RAW1394_REQ_ARM;
-		req->req.generation = get_hpsb_generation(host);
-		req->req.misc =
-		    (((length << 16) & (0xFFFF0000)) | (ARM_WRITE & 0xFF));
-		req->req.tag = arm_addr->arm_tag;
-		req->req.recvb = arm_addr->recvb;
-		req->req.length = size;
-		arm_req_resp = (struct arm_request_response *)(req->data);
-		arm_req = (struct arm_request *)((byte_t *) (req->data) +
-						 (sizeof
-						  (struct
-						   arm_request_response)));
-		arm_resp =
-		    (struct arm_response *)((byte_t *) (arm_req) +
-					    (sizeof(struct arm_request)));
-		arm_resp->buffer = NULL;
-		memcpy((byte_t *) arm_resp + sizeof(struct arm_response),
-		       data, length);
-		arm_req->buffer = int2ptr((arm_addr->recvb) +
-					  sizeof(struct arm_request_response) +
-					  sizeof(struct arm_request) +
-					  sizeof(struct arm_response));
-		arm_req->buffer_length = length;
-		arm_req->generation = req->req.generation;
-		arm_req->extended_transaction_code = 0;
-		arm_req->destination_offset = addr;
-		arm_req->source_nodeid = nodeid;
-		arm_req->destination_nodeid = destid;
-		arm_req->tlabel = (flags >> 10) & 0x3f;
-		arm_req->tcode = (flags >> 4) & 0x0f;
-		arm_resp->buffer_length = 0;
-		arm_resp->response_code = rcode;
-		arm_req_resp->request = int2ptr((arm_addr->recvb) +
-						sizeof(struct
-						       arm_request_response));
-		arm_req_resp->response =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request));
-		queue_complete_req(req);
+	if (!(arm_addr->notification_options & ARM_WRITE)) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return rcode;
+	}
+
+	DBGMSG("arm_write -> entering notification-section");
+	req = __alloc_pending_request(SLAB_ATOMIC);
+	if (!req) {
+		DBGMSG("arm_write -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request my be retried */
 	}
+	size = sizeof(struct arm_request) +
+	       sizeof(struct arm_response) +
+	       length * sizeof(byte_t) +
+	       sizeof(struct arm_request_response);
+	req->data = kmalloc(size, SLAB_ATOMIC);
+	if (!req->data) {
+		free_pending_request(req);
+		DBGMSG("arm_write -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	req->free_data = 1;
+	req->file_info = fi;
+	req->req.type = RAW1394_REQ_ARM;
+	req->req.generation = get_hpsb_generation(host);
+	req->req.misc = (((length << 16) & (0xFFFF0000)) | (ARM_WRITE & 0xFF));
+	req->req.tag = arm_addr->arm_tag;
+	req->req.recvb = arm_addr->recvb;
+	req->req.length = size;
+	arm_req_resp = (struct arm_request_response *)(req->data);
+	arm_req = (struct arm_request *)((byte_t *)(req->data) +
+					 sizeof(struct arm_request_response));
+	arm_resp = (struct arm_response *)((byte_t *)arm_req +
+					   sizeof(struct arm_request));
+	arm_resp->buffer = NULL;
+	memcpy((byte_t *)arm_resp + sizeof(struct arm_response), data, length);
+	arm_req->buffer = int2ptr(arm_addr->recvb +
+				  sizeof(struct arm_request_response) +
+				  sizeof(struct arm_request) +
+				  sizeof(struct arm_response));
+	arm_req->buffer_length = length;
+	arm_req->generation = req->req.generation;
+	arm_req->extended_transaction_code = 0;
+	arm_req->destination_offset = addr;
+	arm_req->source_nodeid = nodeid;
+	arm_req->destination_nodeid = destid;
+	arm_req->tlabel = (flags >> 10) & 0x3f;
+	arm_req->tcode = (flags >> 4) & 0x0f;
+	arm_resp->buffer_length = 0;
+	arm_resp->response_code = rcode;
+	arm_req_resp->request = int2ptr(arm_addr->recvb +
+					sizeof(struct arm_request_response));
+	arm_req_resp->response = int2ptr(arm_addr->recvb +
+					 sizeof(struct arm_request_response) +
+					 sizeof(struct arm_request));
+	queue_complete_req(req);
+
 	spin_unlock_irqrestore(&host_info_lock, irqflags);
-	return (rcode);
+	return rcode;
 }
 
 static int arm_lock(struct hpsb_host *host, int nodeid, quadlet_t * store,
@@ -1280,210 +1268,199 @@ static int arm_lock(struct hpsb_host *ho
 	struct arm_addr *arm_addr = NULL;
 	struct arm_request *arm_req = NULL;
 	struct arm_response *arm_resp = NULL;
-	int found = 0, size = 0, rcode = -1;
+	int found, size, rcode;
 	quadlet_t old, new;
-	struct arm_request_response *arm_req_resp = NULL;
+	struct arm_request_response *arm_req_resp;
+	byte_t *buf1, *buf2;
 
-	if (((ext_tcode & 0xFF) == EXTCODE_FETCH_ADD) ||
-	    ((ext_tcode & 0xFF) == EXTCODE_LITTLE_ADD)) {
+	if ((ext_tcode & 0xFF) == EXTCODE_FETCH_ADD ||
+	    (ext_tcode & 0xFF) == EXTCODE_LITTLE_ADD)
 		DBGMSG("arm_lock  called by node: %X "
 		       "addr: %4.4x %8.8x extcode: %2.2X data: %8.8X",
 		       nodeid, (u16) ((addr >> 32) & 0xFFFF),
 		       (u32) (addr & 0xFFFFFFFF), ext_tcode & 0xFF,
 		       be32_to_cpu(data));
-	} else {
+	else
 		DBGMSG("arm_lock  called by node: %X "
 		       "addr: %4.4x %8.8x extcode: %2.2X data: %8.8X arg: %8.8X",
 		       nodeid, (u16) ((addr >> 32) & 0xFFFF),
 		       (u32) (addr & 0xFFFFFFFF), ext_tcode & 0xFF,
 		       be32_to_cpu(data), be32_to_cpu(arg));
-	}
+
 	spin_lock_irqsave(&host_info_lock, irqflags);
-	hi = find_host_info(host);	/* search address-entry */
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			entry = fi->addr_list.next;
-			while (entry != &(fi->addr_list)) {
-				arm_addr =
-				    list_entry(entry, struct arm_addr,
-					       addr_list);
-				if (((arm_addr->start) <= (addr))
-				    && ((arm_addr->end) >=
-					(addr + sizeof(*store)))) {
-					found = 1;
-					break;
-				}
-				entry = entry->next;
-			}
-			if (found) {
+	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_ADDRESS_ERROR;
+	}
+
+	found = 0;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		entry = fi->addr_list.next;
+		while (entry != &fi->addr_list) {
+			arm_addr =
+			    list_entry(entry, struct arm_addr, addr_list);
+			if (arm_addr->start <= addr &&
+			    arm_addr->end >= addr + sizeof(*store)) {
+				found = 1;
 				break;
 			}
+			entry = entry->next;
 		}
+		if (found)
+			break;
 	}
-	rcode = -1;
 	if (!found) {
 		printk(KERN_ERR "raw1394: arm_lock FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
 		spin_unlock_irqrestore(&host_info_lock, irqflags);
 		return (RCODE_ADDRESS_ERROR);
-	} else {
+	} else
 		DBGMSG("arm_lock addr_entry FOUND");
-	}
-	if (rcode == -1) {
-		if (arm_addr->access_rights & ARM_LOCK) {
-			if (!(arm_addr->client_transactions & ARM_LOCK)) {
-				memcpy(&old,
-				       (arm_addr->addr_space_buffer) + (addr -
-									(arm_addr->
-									 start)),
-				       sizeof(old));
-				switch (ext_tcode) {
-				case (EXTCODE_MASK_SWAP):
-					new = data | (old & ~arg);
-					break;
-				case (EXTCODE_COMPARE_SWAP):
-					if (old == arg) {
-						new = data;
-					} else {
-						new = old;
-					}
-					break;
-				case (EXTCODE_FETCH_ADD):
-					new =
-					    cpu_to_be32(be32_to_cpu(data) +
-							be32_to_cpu(old));
-					break;
-				case (EXTCODE_LITTLE_ADD):
-					new =
-					    cpu_to_le32(le32_to_cpu(data) +
-							le32_to_cpu(old));
-					break;
-				case (EXTCODE_BOUNDED_ADD):
-					if (old != arg) {
-						new =
-						    cpu_to_be32(be32_to_cpu
-								(data) +
-								be32_to_cpu
-								(old));
-					} else {
-						new = old;
-					}
-					break;
-				case (EXTCODE_WRAP_ADD):
-					if (old != arg) {
-						new =
-						    cpu_to_be32(be32_to_cpu
-								(data) +
-								be32_to_cpu
-								(old));
-					} else {
-						new = data;
-					}
-					break;
-				default:
-					rcode = RCODE_TYPE_ERROR;	/* function not allowed */
-					printk(KERN_ERR
-					       "raw1394: arm_lock FAILED "
-					       "ext_tcode not allowed -> rcode_type_error\n");
-					break;
-				}	/*switch */
-				if (rcode == -1) {
-					DBGMSG("arm_lock -> (rcode_complete)");
-					rcode = RCODE_COMPLETE;
-					memcpy(store, &old, sizeof(*store));
-					memcpy((arm_addr->addr_space_buffer) +
-					       (addr - (arm_addr->start)),
-					       &new, sizeof(*store));
-				}
+
+	rcode = -1;
+	if (arm_addr->access_rights & ARM_LOCK) {
+		if (!(arm_addr->client_transactions & ARM_LOCK)) {
+			memcpy(&old, arm_addr->addr_space_buffer + addr -
+				     arm_addr->start,
+			       sizeof(old));
+			switch (ext_tcode) {
+			case (EXTCODE_MASK_SWAP):
+				new = data | (old & ~arg);
+				break;
+			case (EXTCODE_COMPARE_SWAP):
+				if (old == arg)
+					new = data;
+				else
+					new = old;
+				break;
+			case (EXTCODE_FETCH_ADD):
+				new = cpu_to_be32(be32_to_cpu(data) +
+						  be32_to_cpu(old));
+				break;
+			case (EXTCODE_LITTLE_ADD):
+				new = cpu_to_le32(le32_to_cpu(data) +
+						  le32_to_cpu(old));
+				break;
+			case (EXTCODE_BOUNDED_ADD):
+				if (old != arg)
+					new = cpu_to_be32(be32_to_cpu(data) +
+							  be32_to_cpu(old));
+				else
+					new = old;
+				break;
+			case (EXTCODE_WRAP_ADD):
+				if (old != arg)
+					new = cpu_to_be32(be32_to_cpu(data) +
+							  be32_to_cpu(old));
+				else
+					new = data;
+				break;
+			default:
+				rcode = RCODE_TYPE_ERROR;	/* function not allowed */
+				printk(KERN_ERR "raw1394: arm_lock FAILED "
+				       "ext_tcode not allowed -> rcode_type_error\n");
+				break;
+			} /*switch */
+
+			if (rcode == -1) {
+				DBGMSG("arm_lock -> (rcode_complete)");
+				rcode = RCODE_COMPLETE;
+				memcpy(store, &old, sizeof(*store));
+				memcpy(arm_addr->addr_space_buffer + addr -
+				       arm_addr->start,
+				       &new, sizeof(*store));
 			}
-		} else {
-			rcode = RCODE_TYPE_ERROR;	/* function not allowed */
-			DBGMSG("arm_lock -> rcode_type_error (access denied)");
 		}
+	} else {
+		rcode = RCODE_TYPE_ERROR;	/* function not allowed */
+		DBGMSG("arm_lock -> rcode_type_error (access denied)");
 	}
-	if (arm_addr->notification_options & ARM_LOCK) {
-		byte_t *buf1, *buf2;
-		DBGMSG("arm_lock -> entering notification-section");
-		req = __alloc_pending_request(SLAB_ATOMIC);
-		if (!req) {
-			DBGMSG("arm_lock -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		size = sizeof(struct arm_request) + sizeof(struct arm_response) + 3 * sizeof(*store) + sizeof(struct arm_request_response);	/* maximum */
-		req->data = kmalloc(size, SLAB_ATOMIC);
-		if (!(req->data)) {
-			free_pending_request(req);
-			DBGMSG("arm_lock -> rcode_conflict_error");
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		req->free_data = 1;
-		arm_req_resp = (struct arm_request_response *)(req->data);
-		arm_req = (struct arm_request *)((byte_t *) (req->data) +
-						 (sizeof
-						  (struct
-						   arm_request_response)));
-		arm_resp =
-		    (struct arm_response *)((byte_t *) (arm_req) +
-					    (sizeof(struct arm_request)));
-		buf1 = (byte_t *) arm_resp + sizeof(struct arm_response);
-		buf2 = buf1 + 2 * sizeof(*store);
-		if ((ext_tcode == EXTCODE_FETCH_ADD) ||
-		    (ext_tcode == EXTCODE_LITTLE_ADD)) {
-			arm_req->buffer_length = sizeof(*store);
-			memcpy(buf1, &data, sizeof(*store));
 
-		} else {
-			arm_req->buffer_length = 2 * sizeof(*store);
-			memcpy(buf1, &arg, sizeof(*store));
-			memcpy(buf1 + sizeof(*store), &data, sizeof(*store));
-		}
-		if (rcode == RCODE_COMPLETE) {
-			arm_resp->buffer_length = sizeof(*store);
-			memcpy(buf2, &old, sizeof(*store));
-		} else {
-			arm_resp->buffer_length = 0;
-		}
-		req->file_info = fi;
-		req->req.type = RAW1394_REQ_ARM;
-		req->req.generation = get_hpsb_generation(host);
-		req->req.misc = ((((sizeof(*store)) << 16) & (0xFFFF0000)) |
-				 (ARM_LOCK & 0xFF));
-		req->req.tag = arm_addr->arm_tag;
-		req->req.recvb = arm_addr->recvb;
-		req->req.length = size;
-		arm_req->generation = req->req.generation;
-		arm_req->extended_transaction_code = ext_tcode;
-		arm_req->destination_offset = addr;
-		arm_req->source_nodeid = nodeid;
-		arm_req->destination_nodeid = host->node_id;
-		arm_req->tlabel = (flags >> 10) & 0x3f;
-		arm_req->tcode = (flags >> 4) & 0x0f;
-		arm_resp->response_code = rcode;
-		arm_req_resp->request = int2ptr((arm_addr->recvb) +
-						sizeof(struct
-						       arm_request_response));
-		arm_req_resp->response =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request));
-		arm_req->buffer =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response));
-		arm_resp->buffer =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response) + 2 * sizeof(*store));
-		queue_complete_req(req);
+	if (!(arm_addr->notification_options & ARM_LOCK)) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return rcode;
+	}
+
+	DBGMSG("arm_lock -> entering notification-section");
+
+	req = __alloc_pending_request(SLAB_ATOMIC);
+	if (!req) {
+		DBGMSG("arm_lock -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
 	}
+	size = sizeof(struct arm_request) +
+	       sizeof(struct arm_response) +
+	       3 * sizeof(*store) +
+	       sizeof(struct arm_request_response);	/* maximum */
+
+	req->data = kmalloc(size, SLAB_ATOMIC);
+	if (!req->data) {
+		free_pending_request(req);
+		DBGMSG("arm_lock -> rcode_conflict_error");
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	req->free_data = 1;
+	arm_req_resp = (struct arm_request_response *)(req->data);
+	arm_req = (struct arm_request *)((byte_t *)(req->data) +
+					 sizeof(struct arm_request_response));
+	arm_resp = (struct arm_response *)((byte_t *)arm_req +
+					   sizeof(struct arm_request));
+	buf1 = (byte_t *)arm_resp + sizeof(struct arm_response);
+	buf2 = buf1 + 2 * sizeof(*store);
+	if (ext_tcode == EXTCODE_FETCH_ADD ||
+	    ext_tcode == EXTCODE_LITTLE_ADD) {
+		arm_req->buffer_length = sizeof(*store);
+		memcpy(buf1, &data, sizeof(*store));
+	} else {
+		arm_req->buffer_length = 2 * sizeof(*store);
+		memcpy(buf1, &arg, sizeof(*store));
+		memcpy(buf1 + sizeof(*store), &data, sizeof(*store));
+	}
+	if (rcode == RCODE_COMPLETE) {
+		arm_resp->buffer_length = sizeof(*store);
+		memcpy(buf2, &old, sizeof(*store));
+	} else
+		arm_resp->buffer_length = 0;
+
+	req->file_info = fi;
+	req->req.type = RAW1394_REQ_ARM;
+	req->req.generation = get_hpsb_generation(host);
+	req->req.misc = ((((sizeof(*store)) << 16) & (0xFFFF0000)) |
+			 (ARM_LOCK & 0xFF));
+	req->req.tag = arm_addr->arm_tag;
+	req->req.recvb = arm_addr->recvb;
+	req->req.length = size;
+	arm_req->generation = req->req.generation;
+	arm_req->extended_transaction_code = ext_tcode;
+	arm_req->destination_offset = addr;
+	arm_req->source_nodeid = nodeid;
+	arm_req->destination_nodeid = host->node_id;
+	arm_req->tlabel = (flags >> 10) & 0x3f;
+	arm_req->tcode = (flags >> 4) & 0x0f;
+	arm_resp->response_code = rcode;
+	arm_req_resp->request = int2ptr(arm_addr->recvb +
+					sizeof(struct arm_request_response));
+	arm_req_resp->response = int2ptr(arm_addr->recvb +
+					 sizeof(struct arm_request_response) +
+					 sizeof(struct arm_request));
+	arm_req->buffer = int2ptr(arm_addr->recvb +
+				  sizeof(struct arm_request_response) +
+				  sizeof(struct arm_request) +
+				  sizeof(struct arm_response));
+	arm_resp->buffer = int2ptr(arm_addr->recvb +
+				   sizeof(struct arm_request_response) +
+				   sizeof(struct arm_request) +
+				   sizeof(struct arm_response) +
+				   2 * sizeof(*store));
+	queue_complete_req(req);
+
 	spin_unlock_irqrestore(&host_info_lock, irqflags);
-	return (rcode);
+	return rcode;
 }
 
 static int arm_lock64(struct hpsb_host *host, int nodeid, octlet_t * store,
@@ -1500,10 +1477,11 @@ static int arm_lock64(struct hpsb_host *
 	struct arm_response *arm_resp = NULL;
 	int found = 0, size = 0, rcode = -1;
 	octlet_t old, new;
-	struct arm_request_response *arm_req_resp = NULL;
+	struct arm_request_response *arm_req_resp;
+	byte_t *buf1, *buf2;
 
-	if (((ext_tcode & 0xFF) == EXTCODE_FETCH_ADD) ||
-	    ((ext_tcode & 0xFF) == EXTCODE_LITTLE_ADD)) {
+	if ((ext_tcode & 0xFF) == EXTCODE_FETCH_ADD ||
+	    (ext_tcode & 0xFF) == EXTCODE_LITTLE_ADD)
 		DBGMSG("arm_lock64 called by node: %X "
 		       "addr: %4.4x %8.8x extcode: %2.2X data: %8.8X %8.8X ",
 		       nodeid, (u16) ((addr >> 32) & 0xFFFF),
@@ -1511,7 +1489,7 @@ static int arm_lock64(struct hpsb_host *
 		       ext_tcode & 0xFF,
 		       (u32) ((be64_to_cpu(data) >> 32) & 0xFFFFFFFF),
 		       (u32) (be64_to_cpu(data) & 0xFFFFFFFF));
-	} else {
+	else
 		DBGMSG("arm_lock64 called by node: %X "
 		       "addr: %4.4x %8.8x extcode: %2.2X data: %8.8X %8.8X arg: "
 		       "%8.8X %8.8X ",
@@ -1522,196 +1500,182 @@ static int arm_lock64(struct hpsb_host *
 		       (u32) (be64_to_cpu(data) & 0xFFFFFFFF),
 		       (u32) ((be64_to_cpu(arg) >> 32) & 0xFFFFFFFF),
 		       (u32) (be64_to_cpu(arg) & 0xFFFFFFFF));
-	}
+
 	spin_lock_irqsave(&host_info_lock, irqflags);
-	hi = find_host_info(host);	/* search addressentry in file_info's for host */
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			entry = fi->addr_list.next;
-			while (entry != &(fi->addr_list)) {
-				arm_addr =
-				    list_entry(entry, struct arm_addr,
-					       addr_list);
-				if (((arm_addr->start) <= (addr))
-				    && ((arm_addr->end) >=
-					(addr + sizeof(*store)))) {
-					found = 1;
-					break;
-				}
-				entry = entry->next;
-			}
-			if (found) {
+	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return RCODE_ADDRESS_ERROR;
+	}
+
+	found = 0;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		entry = fi->addr_list.next;
+		while (entry != &fi->addr_list) {
+			arm_addr =
+			    list_entry(entry, struct arm_addr, addr_list);
+			if (arm_addr->start <= addr &&
+			    arm_addr->end >= addr + sizeof(*store)) {
+				found = 1;
 				break;
 			}
+			entry = entry->next;
 		}
+		if (found)
+			break;
 	}
-	rcode = -1;
 	if (!found) {
 		printk(KERN_ERR
 		       "raw1394: arm_lock64 FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
 		spin_unlock_irqrestore(&host_info_lock, irqflags);
-		return (RCODE_ADDRESS_ERROR);
-	} else {
+		return RCODE_ADDRESS_ERROR;
+	} else
 		DBGMSG("arm_lock64 addr_entry FOUND");
-	}
-	if (rcode == -1) {
-		if (arm_addr->access_rights & ARM_LOCK) {
-			if (!(arm_addr->client_transactions & ARM_LOCK)) {
-				memcpy(&old,
-				       (arm_addr->addr_space_buffer) + (addr -
-									(arm_addr->
-									 start)),
-				       sizeof(old));
-				switch (ext_tcode) {
-				case (EXTCODE_MASK_SWAP):
-					new = data | (old & ~arg);
-					break;
-				case (EXTCODE_COMPARE_SWAP):
-					if (old == arg) {
-						new = data;
-					} else {
-						new = old;
-					}
-					break;
-				case (EXTCODE_FETCH_ADD):
-					new =
-					    cpu_to_be64(be64_to_cpu(data) +
-							be64_to_cpu(old));
-					break;
-				case (EXTCODE_LITTLE_ADD):
-					new =
-					    cpu_to_le64(le64_to_cpu(data) +
-							le64_to_cpu(old));
-					break;
-				case (EXTCODE_BOUNDED_ADD):
-					if (old != arg) {
-						new =
-						    cpu_to_be64(be64_to_cpu
-								(data) +
-								be64_to_cpu
-								(old));
-					} else {
-						new = old;
-					}
-					break;
-				case (EXTCODE_WRAP_ADD):
-					if (old != arg) {
-						new =
-						    cpu_to_be64(be64_to_cpu
-								(data) +
-								be64_to_cpu
-								(old));
-					} else {
-						new = data;
-					}
-					break;
-				default:
-					printk(KERN_ERR
-					       "raw1394: arm_lock64 FAILED "
-					       "ext_tcode not allowed -> rcode_type_error\n");
-					rcode = RCODE_TYPE_ERROR;	/* function not allowed */
-					break;
-				}	/*switch */
-				if (rcode == -1) {
-					DBGMSG
-					    ("arm_lock64 -> (rcode_complete)");
-					rcode = RCODE_COMPLETE;
-					memcpy(store, &old, sizeof(*store));
-					memcpy((arm_addr->addr_space_buffer) +
-					       (addr - (arm_addr->start)),
-					       &new, sizeof(*store));
-				}
+
+	rcode = -1;
+	if (arm_addr->access_rights & ARM_LOCK) {
+		if (!(arm_addr->client_transactions & ARM_LOCK)) {
+			memcpy(&old, arm_addr->addr_space_buffer + addr -
+				     arm_addr->start,
+			       sizeof(old));
+			switch (ext_tcode) {
+			case (EXTCODE_MASK_SWAP):
+				new = data | (old & ~arg);
+				break;
+			case (EXTCODE_COMPARE_SWAP):
+				if (old == arg)
+					new = data;
+				else
+					new = old;
+				break;
+			case (EXTCODE_FETCH_ADD):
+				new = cpu_to_be64(be64_to_cpu(data) +
+						  be64_to_cpu(old));
+				break;
+			case (EXTCODE_LITTLE_ADD):
+				new = cpu_to_le64(le64_to_cpu(data) +
+						  le64_to_cpu(old));
+				break;
+			case (EXTCODE_BOUNDED_ADD):
+				if (old != arg)
+					new = cpu_to_be64(be64_to_cpu(data) +
+							  be64_to_cpu(old));
+				else
+					new = old;
+				break;
+			case (EXTCODE_WRAP_ADD):
+				if (old != arg)
+					new = cpu_to_be64(be64_to_cpu(data) +
+							  be64_to_cpu(old));
+				else
+					new = data;
+				break;
+			default:
+				printk(KERN_ERR "raw1394: arm_lock64 FAILED "
+				       "ext_tcode not allowed -> rcode_type_error\n");
+				rcode = RCODE_TYPE_ERROR;	/* function not allowed */
+				break;
+			} /*switch */
+
+			if (rcode == -1) {
+				DBGMSG("arm_lock64 -> (rcode_complete)");
+				rcode = RCODE_COMPLETE;
+				memcpy(store, &old, sizeof(*store));
+				memcpy(arm_addr->addr_space_buffer + addr -
+				       arm_addr->start,
+				       &new, sizeof(*store));
 			}
-		} else {
-			rcode = RCODE_TYPE_ERROR;	/* function not allowed */
-			DBGMSG
-			    ("arm_lock64 -> rcode_type_error (access denied)");
 		}
+	} else {
+		rcode = RCODE_TYPE_ERROR;	/* function not allowed */
+		DBGMSG("arm_lock64 -> rcode_type_error (access denied)");
 	}
-	if (arm_addr->notification_options & ARM_LOCK) {
-		byte_t *buf1, *buf2;
-		DBGMSG("arm_lock64 -> entering notification-section");
-		req = __alloc_pending_request(SLAB_ATOMIC);
-		if (!req) {
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			DBGMSG("arm_lock64 -> rcode_conflict_error");
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		size = sizeof(struct arm_request) + sizeof(struct arm_response) + 3 * sizeof(*store) + sizeof(struct arm_request_response);	/* maximum */
-		req->data = kmalloc(size, SLAB_ATOMIC);
-		if (!(req->data)) {
-			free_pending_request(req);
-			spin_unlock_irqrestore(&host_info_lock, irqflags);
-			DBGMSG("arm_lock64 -> rcode_conflict_error");
-			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
-							   The request may be retried */
-		}
-		req->free_data = 1;
-		arm_req_resp = (struct arm_request_response *)(req->data);
-		arm_req = (struct arm_request *)((byte_t *) (req->data) +
-						 (sizeof
-						  (struct
-						   arm_request_response)));
-		arm_resp =
-		    (struct arm_response *)((byte_t *) (arm_req) +
-					    (sizeof(struct arm_request)));
-		buf1 = (byte_t *) arm_resp + sizeof(struct arm_response);
-		buf2 = buf1 + 2 * sizeof(*store);
-		if ((ext_tcode == EXTCODE_FETCH_ADD) ||
-		    (ext_tcode == EXTCODE_LITTLE_ADD)) {
-			arm_req->buffer_length = sizeof(*store);
-			memcpy(buf1, &data, sizeof(*store));
 
-		} else {
-			arm_req->buffer_length = 2 * sizeof(*store);
-			memcpy(buf1, &arg, sizeof(*store));
-			memcpy(buf1 + sizeof(*store), &data, sizeof(*store));
-		}
-		if (rcode == RCODE_COMPLETE) {
-			arm_resp->buffer_length = sizeof(*store);
-			memcpy(buf2, &old, sizeof(*store));
-		} else {
-			arm_resp->buffer_length = 0;
-		}
-		req->file_info = fi;
-		req->req.type = RAW1394_REQ_ARM;
-		req->req.generation = get_hpsb_generation(host);
-		req->req.misc = ((((sizeof(*store)) << 16) & (0xFFFF0000)) |
-				 (ARM_LOCK & 0xFF));
-		req->req.tag = arm_addr->arm_tag;
-		req->req.recvb = arm_addr->recvb;
-		req->req.length = size;
-		arm_req->generation = req->req.generation;
-		arm_req->extended_transaction_code = ext_tcode;
-		arm_req->destination_offset = addr;
-		arm_req->source_nodeid = nodeid;
-		arm_req->destination_nodeid = host->node_id;
-		arm_req->tlabel = (flags >> 10) & 0x3f;
-		arm_req->tcode = (flags >> 4) & 0x0f;
-		arm_resp->response_code = rcode;
-		arm_req_resp->request = int2ptr((arm_addr->recvb) +
-						sizeof(struct
-						       arm_request_response));
-		arm_req_resp->response =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request));
-		arm_req->buffer =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response));
-		arm_resp->buffer =
-		    int2ptr((arm_addr->recvb) +
-			    sizeof(struct arm_request_response) +
-			    sizeof(struct arm_request) +
-			    sizeof(struct arm_response) + 2 * sizeof(*store));
-		queue_complete_req(req);
+	if (!(arm_addr->notification_options & ARM_LOCK)) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		return rcode;
 	}
+
+	DBGMSG("arm_lock64 -> entering notification-section");
+
+	req = __alloc_pending_request(SLAB_ATOMIC);
+	if (!req) {
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		DBGMSG("arm_lock64 -> rcode_conflict_error");
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	size = sizeof(struct arm_request) +
+	       sizeof(struct arm_response) +
+	       3 * sizeof(*store) +
+	       sizeof(struct arm_request_response);	/* maximum */
+
+	req->data = kmalloc(size, SLAB_ATOMIC);
+	if (!req->data) {
+		free_pending_request(req);
+		spin_unlock_irqrestore(&host_info_lock, irqflags);
+		DBGMSG("arm_lock64 -> rcode_conflict_error");
+		return RCODE_CONFLICT_ERROR;	/* A resource conflict was detected.
+						   The request may be retried */
+	}
+	req->free_data = 1;
+	arm_req_resp = (struct arm_request_response *)(req->data);
+	arm_req = (struct arm_request *)((byte_t *)(req->data) +
+					 sizeof(struct arm_request_response));
+	arm_resp = (struct arm_response *)((byte_t *)arm_req +
+					   sizeof(struct arm_request));
+	buf1 = (byte_t *)arm_resp + sizeof(struct arm_response);
+	buf2 = buf1 + 2 * sizeof(*store);
+	if (ext_tcode == EXTCODE_FETCH_ADD ||
+	    ext_tcode == EXTCODE_LITTLE_ADD) {
+		arm_req->buffer_length = sizeof(*store);
+		memcpy(buf1, &data, sizeof(*store));
+	} else {
+		arm_req->buffer_length = 2 * sizeof(*store);
+		memcpy(buf1, &arg, sizeof(*store));
+		memcpy(buf1 + sizeof(*store), &data, sizeof(*store));
+	}
+	if (rcode == RCODE_COMPLETE) {
+		arm_resp->buffer_length = sizeof(*store);
+		memcpy(buf2, &old, sizeof(*store));
+	} else
+		arm_resp->buffer_length = 0;
+
+	req->file_info = fi;
+	req->req.type = RAW1394_REQ_ARM;
+	req->req.generation = get_hpsb_generation(host);
+	req->req.misc = ((((sizeof(*store)) << 16) & (0xFFFF0000)) |
+			 (ARM_LOCK & 0xFF));
+	req->req.tag = arm_addr->arm_tag;
+	req->req.recvb = arm_addr->recvb;
+	req->req.length = size;
+	arm_req->generation = req->req.generation;
+	arm_req->extended_transaction_code = ext_tcode;
+	arm_req->destination_offset = addr;
+	arm_req->source_nodeid = nodeid;
+	arm_req->destination_nodeid = host->node_id;
+	arm_req->tlabel = (flags >> 10) & 0x3f;
+	arm_req->tcode = (flags >> 4) & 0x0f;
+	arm_resp->response_code = rcode;
+	arm_req_resp->request = int2ptr(arm_addr->recvb +
+					sizeof(struct arm_request_response));
+	arm_req_resp->response = int2ptr(arm_addr->recvb +
+					 sizeof(struct arm_request_response) +
+					 sizeof(struct arm_request));
+	arm_req->buffer = int2ptr(arm_addr->recvb +
+				  sizeof(struct arm_request_response) +
+				  sizeof(struct arm_request) +
+				  sizeof(struct arm_response));
+	arm_resp->buffer = int2ptr(arm_addr->recvb +
+				   sizeof(struct arm_request_response) +
+				   sizeof(struct arm_request) +
+				   sizeof(struct arm_response) +
+				   2 * sizeof(*store));
+	queue_complete_req(req);
+
 	spin_unlock_irqrestore(&host_info_lock, irqflags);
-	return (rcode);
+	return rcode;
 }
 
 static int arm_register(struct file_info *fi, struct pending_request *req)


-- 
Stefan Richter
-=====-=-==- ==-- ---==
http://arcgraph.de/sr/




