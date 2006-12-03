Date: Sun, 3 Dec 2006 17:58:46 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 2/4] ieee1394: raw1394: reduce brace nesting depth, part 1
In-Reply-To: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
Message-ID: <tkrat.7471b430897aceb2@s5r6.in-berlin.de>
References: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Return early where possible, to reduce nested { } blocks.  Note, the
last lines in iso_receive() and fcp_request() are now skipped if !hi.
But these had no effect in this case anyway.

Also remove a few redundant braces and parentheses.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/raw1394.c |  241 +++++++++++++++++--------------------
 1 files changed, 117 insertions(+), 124 deletions(-)

Index: linux/drivers/ieee1394/raw1394.c
===================================================================
--- linux.orig/drivers/ieee1394/raw1394.c	2006-12-03 15:04:02.000000000 +0100
+++ linux/drivers/ieee1394/raw1394.c	2006-12-03 17:05:47.000000000 +0100
@@ -184,15 +184,14 @@ static void queue_complete_cb(struct pen
 		break;
 	}
 
-	if (!((packet->ack_code == ACK_PENDING) && (rcode == RCODE_COMPLETE))) {
+	if (!(packet->ack_code == ACK_PENDING && rcode == RCODE_COMPLETE))
 		req->req.length = 0;
-	}
 
-	if ((req->req.type == RAW1394_REQ_ASYNC_READ) ||
-	    (req->req.type == RAW1394_REQ_ASYNC_WRITE) ||
-	    (req->req.type == RAW1394_REQ_ASYNC_STREAM) ||
-	    (req->req.type == RAW1394_REQ_LOCK) ||
-	    (req->req.type == RAW1394_REQ_LOCK64))
+	if (req->req.type == RAW1394_REQ_ASYNC_READ ||
+	    req->req.type == RAW1394_REQ_ASYNC_WRITE ||
+	    req->req.type == RAW1394_REQ_ASYNC_STREAM ||
+	    req->req.type == RAW1394_REQ_LOCK ||
+	    req->req.type == RAW1394_REQ_LOCK64)
 		hpsb_free_tlabel(packet);
 
 	queue_complete_req(req);
@@ -237,27 +236,24 @@ static void remove_host(struct hpsb_host
 
 	spin_lock_irqsave(&host_info_lock, flags);
 	hi = find_host_info(host);
-
-	if (hi != NULL) {
-		list_del(&hi->list);
-		host_count--;
-		/*
-		   FIXME: address ranges should be removed
-		   and fileinfo states should be initialized
-		   (including setting generation to
-		   internal-generation ...)
-		 */
-	}
-	spin_unlock_irqrestore(&host_info_lock, flags);
-
-	if (hi == NULL) {
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, flags);
 		printk(KERN_ERR "raw1394: attempt to remove unknown host "
 		       "0x%p\n", host);
 		return;
 	}
 
-	kfree(hi);
+	list_del(&hi->list);
+	host_count--;
+	spin_unlock_irqrestore(&host_info_lock, flags);
+
+	/*
+	 * FIXME:
+	 * address ranges should be removed and fileinfo states should be
+	 * initialized (including setting generation to internal generation...)
+	 */
 
+	kfree(hi);
 	atomic_inc(&internal_generation);
 }
 
@@ -270,31 +266,29 @@ static void host_reset(struct hpsb_host 
 
 	spin_lock_irqsave(&host_info_lock, flags);
 	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, flags);
+		return;
+	}
 
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			if (fi->notification == RAW1394_NOTIFY_ON) {
-				req = __alloc_pending_request(SLAB_ATOMIC);
-
-				if (req != NULL) {
-					req->file_info = fi;
-					req->req.type = RAW1394_REQ_BUS_RESET;
-					req->req.generation =
-					    get_hpsb_generation(host);
-					req->req.misc = (host->node_id << 16)
-					    | host->node_count;
-					if (fi->protocol_version > 3) {
-						req->req.misc |=
-						    (NODEID_TO_NODE
-						     (host->irm_id)
-						     << 8);
-					}
+	list_for_each_entry(fi, &hi->file_info_list, list)
+		if (fi->notification == RAW1394_NOTIFY_ON) {
+			req = __alloc_pending_request(SLAB_ATOMIC);
 
-					queue_complete_req(req);
-				}
+			if (req != NULL) {
+				req->file_info = fi;
+				req->req.type = RAW1394_REQ_BUS_RESET;
+				req->req.generation = get_hpsb_generation(host);
+				req->req.misc = (host->node_id << 16)
+						| host->node_count;
+				if (fi->protocol_version > 3)
+					req->req.misc |=
+					    NODEID_TO_NODE(host->irm_id) << 8;
+
+				queue_complete_req(req);
 			}
 		}
-	}
+
 	spin_unlock_irqrestore(&host_info_lock, flags);
 }
 
@@ -315,44 +309,46 @@ static void iso_receive(struct hpsb_host
 
 	spin_lock_irqsave(&host_info_lock, flags);
 	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, flags);
+		return;
+	}
 
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			if (!(fi->listen_channels & (1ULL << channel)))
-				continue;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		if (!(fi->listen_channels & (1ULL << channel)))
+			continue;
 
-			req = __alloc_pending_request(SLAB_ATOMIC);
-			if (!req)
-				break;
+		req = __alloc_pending_request(SLAB_ATOMIC);
+		if (!req)
+			break;
 
+		if (!ibs) {
+			ibs = kmalloc(sizeof(*ibs) + length, SLAB_ATOMIC);
 			if (!ibs) {
-				ibs = kmalloc(sizeof(*ibs) + length,
-					      SLAB_ATOMIC);
-				if (!ibs) {
-					kfree(req);
-					break;
-				}
-
-				atomic_add(length, &iso_buffer_size);
-				atomic_set(&ibs->refcount, 0);
-				ibs->data_size = length;
-				memcpy(ibs->data, data, length);
+				kfree(req);
+				break;
 			}
 
-			atomic_inc(&ibs->refcount);
+			atomic_add(length, &iso_buffer_size);
+			atomic_set(&ibs->refcount, 0);
+			ibs->data_size = length;
+			memcpy(ibs->data, data, length);
+		}
 
-			req->file_info = fi;
-			req->ibs = ibs;
-			req->data = ibs->data;
-			req->req.type = RAW1394_REQ_ISO_RECEIVE;
-			req->req.generation = get_hpsb_generation(host);
-			req->req.misc = 0;
-			req->req.recvb = ptr2int(fi->iso_buffer);
-			req->req.length = min(length, fi->iso_buffer_length);
+		atomic_inc(&ibs->refcount);
 
-			list_add_tail(&req->list, &reqs);
-		}
+		req->file_info = fi;
+		req->ibs = ibs;
+		req->data = ibs->data;
+		req->req.type = RAW1394_REQ_ISO_RECEIVE;
+		req->req.generation = get_hpsb_generation(host);
+		req->req.misc = 0;
+		req->req.recvb = ptr2int(fi->iso_buffer);
+		req->req.length = min(length, fi->iso_buffer_length);
+
+		list_add_tail(&req->list, &reqs);
 	}
+
 	spin_unlock_irqrestore(&host_info_lock, flags);
 
 	list_for_each_entry_safe(req, req_next, &reqs, list)
@@ -376,44 +372,46 @@ static void fcp_request(struct hpsb_host
 
 	spin_lock_irqsave(&host_info_lock, flags);
 	hi = find_host_info(host);
+	if (!hi) {
+		spin_unlock_irqrestore(&host_info_lock, flags);
+		return;
+	}
 
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
-			if (!fi->fcp_buffer)
-				continue;
+	list_for_each_entry(fi, &hi->file_info_list, list) {
+		if (!fi->fcp_buffer)
+			continue;
 
-			req = __alloc_pending_request(SLAB_ATOMIC);
-			if (!req)
-				break;
+		req = __alloc_pending_request(SLAB_ATOMIC);
+		if (!req)
+			break;
 
+		if (!ibs) {
+			ibs = kmalloc(sizeof(*ibs) + length, SLAB_ATOMIC);
 			if (!ibs) {
-				ibs = kmalloc(sizeof(*ibs) + length,
-					      SLAB_ATOMIC);
-				if (!ibs) {
-					kfree(req);
-					break;
-				}
-
-				atomic_add(length, &iso_buffer_size);
-				atomic_set(&ibs->refcount, 0);
-				ibs->data_size = length;
-				memcpy(ibs->data, data, length);
+				kfree(req);
+				break;
 			}
 
-			atomic_inc(&ibs->refcount);
+			atomic_add(length, &iso_buffer_size);
+			atomic_set(&ibs->refcount, 0);
+			ibs->data_size = length;
+			memcpy(ibs->data, data, length);
+		}
 
-			req->file_info = fi;
-			req->ibs = ibs;
-			req->data = ibs->data;
-			req->req.type = RAW1394_REQ_FCP_REQUEST;
-			req->req.generation = get_hpsb_generation(host);
-			req->req.misc = nodeid | (direction << 16);
-			req->req.recvb = ptr2int(fi->fcp_buffer);
-			req->req.length = length;
+		atomic_inc(&ibs->refcount);
 
-			list_add_tail(&req->list, &reqs);
-		}
+		req->file_info = fi;
+		req->ibs = ibs;
+		req->data = ibs->data;
+		req->req.type = RAW1394_REQ_FCP_REQUEST;
+		req->req.generation = get_hpsb_generation(host);
+		req->req.misc = nodeid | (direction << 16);
+		req->req.recvb = ptr2int(fi->fcp_buffer);
+		req->req.length = length;
+
+		list_add_tail(&req->list, &reqs);
 	}
+
 	spin_unlock_irqrestore(&host_info_lock, flags);
 
 	list_for_each_entry_safe(req, req_next, &reqs, list)
@@ -482,14 +480,13 @@ raw1394_compat_read(const char __user *b
 static inline struct pending_request *__next_complete_req(struct file_info *fi)
 {
 	struct list_head *lh;
-	struct pending_request *req = NULL;
 
-	if (!list_empty(&fi->req_complete)) {
-		lh = fi->req_complete.next;
-		list_del(lh);
-		req = list_entry(lh, struct pending_request, list);
-	}
-	return req;
+	if (list_empty(&fi->req_complete))
+		return NULL;
+
+	lh = fi->req_complete.next;
+	list_del(lh);
+	return list_entry(lh, struct pending_request, list);
 }
 
 /* atomically get next completed request */
@@ -516,13 +513,11 @@ static ssize_t raw1394_read(struct file 
 		/* ok */
 	} else
 #endif
-	if (count != sizeof(struct raw1394_request)) {
+	if (count != sizeof(struct raw1394_request))
 		return -EINVAL;
-	}
 
-	if (!access_ok(VERIFY_WRITE, buffer, count)) {
+	if (!access_ok(VERIFY_WRITE, buffer, count))
 		return -EFAULT;
-	}
 
 	if (file->f_flags & O_NONBLOCK) {
 		if (!(req = next_complete_req(fi)))
@@ -675,7 +670,7 @@ static void handle_iso_listen(struct fil
 {
 	int channel = req->req.misc;
 
-	if ((channel > 63) || (channel < -64)) {
+	if (channel > 63 || channel < -64) {
 		req->req.error = RAW1394_ERROR_INVALID_ARG;
 	} else if (channel >= 0) {
 		/* allocate channel req.misc */
@@ -711,17 +706,15 @@ static void handle_iso_listen(struct fil
 static void handle_fcp_listen(struct file_info *fi, struct pending_request *req)
 {
 	if (req->req.misc) {
-		if (fi->fcp_buffer) {
+		if (fi->fcp_buffer)
 			req->req.error = RAW1394_ERROR_ALREADY;
-		} else {
+		else
 			fi->fcp_buffer = int2ptr(req->req.recvb);
-		}
 	} else {
-		if (!fi->fcp_buffer) {
+		if (!fi->fcp_buffer)
 			req->req.error = RAW1394_ERROR_ALREADY;
-		} else {
+		else
 			fi->fcp_buffer = NULL;
-		}
 	}
 
 	req->req.length = 0;
@@ -793,8 +786,8 @@ static int handle_async_request(struct f
 
 	case RAW1394_REQ_LOCK:
 		DBGMSG("lock_request called");
-		if ((req->req.misc == EXTCODE_FETCH_ADD)
-		    || (req->req.misc == EXTCODE_LITTLE_ADD)) {
+		if (req->req.misc == EXTCODE_FETCH_ADD ||
+		    req->req.misc == EXTCODE_LITTLE_ADD) {
 			if (req->req.length != 4) {
 				req->req.error = RAW1394_ERROR_INVALID_ARG;
 				break;
@@ -823,8 +816,8 @@ static int handle_async_request(struct f
 
 	case RAW1394_REQ_LOCK64:
 		DBGMSG("lock64_request called");
-		if ((req->req.misc == EXTCODE_FETCH_ADD)
-		    || (req->req.misc == EXTCODE_LITTLE_ADD)) {
+		if (req->req.misc == EXTCODE_FETCH_ADD ||
+		    req->req.misc == EXTCODE_LITTLE_ADD) {
 			if (req->req.length != 8) {
 				req->req.error = RAW1394_ERROR_INVALID_ARG;
 				break;
@@ -929,7 +922,7 @@ static int handle_async_send(struct file
 	int header_length = req->req.misc & 0xffff;
 	int expect_response = req->req.misc >> 16;
 
-	if ((header_length > req->req.length) || (header_length < 12)) {
+	if (header_length > req->req.length || header_length < 12) {
 		req->req.error = RAW1394_ERROR_INVALID_ARG;
 		req->req.length = 0;
 		queue_complete_req(req);



-- 
Stefan Richter
-=====-=-==- ==-- ---==
http://arcgraph.de/sr/




