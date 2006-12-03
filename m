Date: Sun, 3 Dec 2006 18:04:46 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 4/4] ieee1394: raw1394: some code reformatting
In-Reply-To: <tkrat.6487940bc9163523@s5r6.in-berlin.de>
Message-ID: <tkrat.89f4498670395743@s5r6.in-berlin.de>
References: <tkrat.a8814bff54aadd4b@s5r6.in-berlin.de>
	<tkrat.7471b430897aceb2@s5r6.in-berlin.de>
	<tkrat.6487940bc9163523@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Remove a few redundant braces and parentheses.
Change some line wraps and other whitespace.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/ieee1394/raw1394.c |  207 ++++++++++++++++---------------------
 1 files changed, 94 insertions(+), 113 deletions(-)

Index: linux/drivers/ieee1394/raw1394.c
===================================================================
--- linux.orig/drivers/ieee1394/raw1394.c	2006-12-03 17:42:30.000000000 +0100
+++ linux/drivers/ieee1394/raw1394.c	2006-12-03 17:43:39.000000000 +0100
@@ -1697,50 +1697,46 @@ static int arm_register(struct file_info
 	       req->req.length, ((req->req.misc >> 8) & 0xFF),
 	       (req->req.misc & 0xFF), ((req->req.misc >> 16) & 0xFFFF));
 	/* check addressrange */
-	if ((((req->req.address) & ~(0xFFFFFFFFFFFFULL)) != 0) ||
-	    (((req->req.address + req->req.length) & ~(0xFFFFFFFFFFFFULL)) !=
-	     0)) {
+	if (req->req.address > 0xFFFFFFFFFFFFULL ||
+	    req->req.address + req->req.length > 0xFFFFFFFFFFFFULL) {
 		req->req.length = 0;
-		return (-EINVAL);
+		return -EINVAL;
 	}
 	/* addr-list-entry for fileinfo */
 	addr = kmalloc(sizeof(*addr), SLAB_KERNEL);
 	if (!addr) {
 		req->req.length = 0;
-		return (-ENOMEM);
+		return -ENOMEM;
 	}
 	/* allocation of addr_space_buffer */
 	addr->addr_space_buffer = vmalloc(req->req.length);
-	if (!(addr->addr_space_buffer)) {
+	if (!addr->addr_space_buffer) {
 		kfree(addr);
 		req->req.length = 0;
-		return (-ENOMEM);
+		return -ENOMEM;
 	}
 	/* initialization of addr_space_buffer */
-	if ((req->req.sendb) == (unsigned long)NULL) {
-		/* init: set 0 */
+	if (req->req.sendb == 0)
 		memset(addr->addr_space_buffer, 0, req->req.length);
-	} else {
-		/* init: user -> kernel */
-		if (copy_from_user
-		    (addr->addr_space_buffer, int2ptr(req->req.sendb),
-		     req->req.length)) {
+	else
+		if (copy_from_user(addr->addr_space_buffer,
+				   int2ptr(req->req.sendb), req->req.length)) {
 			vfree(addr->addr_space_buffer);
 			kfree(addr);
-			return (-EFAULT);
+			return -EFAULT;
 		}
-	}
+
 	INIT_LIST_HEAD(&addr->addr_list);
 	addr->arm_tag = req->req.tag;
 	addr->start = req->req.address;
 	addr->end = req->req.address + req->req.length;
-	addr->access_rights = (u8) (req->req.misc & 0x0F);
-	addr->notification_options = (u8) ((req->req.misc >> 4) & 0x0F);
-	addr->client_transactions = (u8) ((req->req.misc >> 8) & 0x0F);
+	addr->access_rights = (u8)(req->req.misc & 0x0F);
+	addr->notification_options = (u8)((req->req.misc >> 4) & 0x0F);
+	addr->client_transactions = (u8)((req->req.misc >> 8) & 0x0F);
 	addr->access_rights |= addr->client_transactions;
 	addr->notification_options |= addr->client_transactions;
 	addr->recvb = req->req.recvb;
-	addr->rec_length = (u16) ((req->req.misc >> 16) & 0xFFFF);
+	addr->rec_length = (u16)((req->req.misc >> 16) & 0xFFFF);
 
 	spin_lock_irq(&host_info_lock);
 	hi = find_host_info(fi->host);
@@ -1749,11 +1745,11 @@ static int arm_register(struct file_info
 	/* same host with address-entry containing same addressrange ? */
 	list_for_each_entry(fi_hlp, &hi->file_info_list, list) {
 		entry = fi_hlp->addr_list.next;
-		while (entry != &(fi_hlp->addr_list)) {
+		while (entry != &fi_hlp->addr_list) {
 			arm_addr =
 			    list_entry(entry, struct arm_addr, addr_list);
-			if ((arm_addr->start == addr->start)
-			    && (arm_addr->end == addr->end)) {
+			if (arm_addr->start == addr->start &&
+			    arm_addr->end == addr->end) {
 				DBGMSG("same host ownes same "
 				       "addressrange -> EALREADY");
 				same_host = 1;
@@ -1761,39 +1757,36 @@ static int arm_register(struct file_info
 			}
 			entry = entry->next;
 		}
-		if (same_host) {
+		if (same_host)
 			break;
-		}
 	}
 	if (same_host) {
 		/* addressrange occupied by same host */
 		spin_unlock_irq(&host_info_lock);
 		vfree(addr->addr_space_buffer);
 		kfree(addr);
-		return (-EALREADY);
+		return -EALREADY;
 	}
 	/* another host with valid address-entry containing same addressrange */
 	list_for_each_entry(hi, &host_info_list, list) {
 		if (hi->host != fi->host) {
 			list_for_each_entry(fi_hlp, &hi->file_info_list, list) {
 				entry = fi_hlp->addr_list.next;
-				while (entry != &(fi_hlp->addr_list)) {
+				while (entry != &fi_hlp->addr_list) {
 					arm_addr =
 					    list_entry(entry, struct arm_addr,
 						       addr_list);
-					if ((arm_addr->start == addr->start)
-					    && (arm_addr->end == addr->end)) {
-						DBGMSG
-						    ("another host ownes same "
-						     "addressrange");
+					if (arm_addr->start == addr->start &&
+					    arm_addr->end == addr->end) {
+						DBGMSG("another host ownes "
+						       "same addressrange");
 						another_host = 1;
 						break;
 					}
 					entry = entry->next;
 				}
-				if (another_host) {
+				if (another_host)
 					break;
-				}
 			}
 		}
 	}
@@ -1807,7 +1800,7 @@ static int arm_register(struct file_info
 			       " address-range-entry is invalid -> EFAULT !!!\n");
 			vfree(addr->addr_space_buffer);
 			kfree(addr);
-			return (-EFAULT);
+			return -EFAULT;
 		}
 		free_pending_request(req);	/* immediate success or fail */
 		/* INSERT ENTRY */
@@ -1816,10 +1809,9 @@ static int arm_register(struct file_info
 		spin_unlock_irq(&host_info_lock);
 		return sizeof(struct raw1394_request);
 	}
-	retval =
-	    hpsb_register_addrspace(&raw1394_highlevel, fi->host, &arm_ops,
-				    req->req.address,
-				    req->req.address + req->req.length);
+	retval = hpsb_register_addrspace(&raw1394_highlevel, fi->host, &arm_ops,
+					 req->req.address,
+					 req->req.address + req->req.length);
 	if (retval) {
 		/* INSERT ENTRY */
 		spin_lock_irq(&host_info_lock);
@@ -1829,7 +1821,7 @@ static int arm_register(struct file_info
 		DBGMSG("arm_register failed errno: %d \n", retval);
 		vfree(addr->addr_space_buffer);
 		kfree(addr);
-		return (-EALREADY);
+		return -EALREADY;
 	}
 	free_pending_request(req);	/* immediate success or fail */
 	return sizeof(struct raw1394_request);
@@ -1853,7 +1845,7 @@ static int arm_unregister(struct file_in
 	spin_lock_irq(&host_info_lock);
 	/* get addr */
 	entry = fi->addr_list.next;
-	while (entry != &(fi->addr_list)) {
+	while (entry != &fi->addr_list) {
 		addr = list_entry(entry, struct arm_addr, addr_list);
 		if (addr->start == req->req.address) {
 			found = 1;
@@ -1864,7 +1856,7 @@ static int arm_unregister(struct file_in
 	if (!found) {
 		DBGMSG("arm_Unregister addr not found");
 		spin_unlock_irq(&host_info_lock);
-		return (-EINVAL);
+		return -EINVAL;
 	}
 	DBGMSG("arm_Unregister addr found");
 	another_host = 0;
@@ -1874,7 +1866,7 @@ static int arm_unregister(struct file_in
 		if (hi->host != fi->host) {
 			list_for_each_entry(fi_hlp, &hi->file_info_list, list) {
 				entry = fi_hlp->addr_list.next;
-				while (entry != &(fi_hlp->addr_list)) {
+				while (entry != &fi_hlp->addr_list) {
 					arm_addr = list_entry(entry,
 							      struct arm_addr,
 							      addr_list);
@@ -1886,9 +1878,8 @@ static int arm_unregister(struct file_in
 					}
 					entry = entry->next;
 				}
-				if (another_host) {
+				if (another_host)
 					break;
-				}
 			}
 		}
 	}
@@ -1901,13 +1892,12 @@ static int arm_unregister(struct file_in
 		free_pending_request(req);	/* immediate success or fail */
 		return sizeof(struct raw1394_request);
 	}
-	retval =
-	    hpsb_unregister_addrspace(&raw1394_highlevel, fi->host,
-				      addr->start);
+	retval = hpsb_unregister_addrspace(&raw1394_highlevel, fi->host,
+					   addr->start);
 	if (!retval) {
 		printk(KERN_ERR "raw1394: arm_Unregister failed -> EINVAL\n");
 		spin_unlock_irq(&host_info_lock);
-		return (-EINVAL);
+		return -EINVAL;
 	}
 	DBGMSG("delete entry from list -> success");
 	list_del(&addr->addr_list);
@@ -1923,7 +1913,6 @@ static int arm_get_buf(struct file_info 
 {
 	struct arm_addr *arm_addr = NULL;
 	unsigned long offset;
-
 	struct list_head *entry;
 
 	DBGMSG("arm_get_buf "
@@ -1933,10 +1922,10 @@ static int arm_get_buf(struct file_info 
 
 	spin_lock_irq(&host_info_lock);
 	entry = fi->addr_list.next;
-	while (entry != &(fi->addr_list)) {
+	while (entry != &fi->addr_list) {
 		arm_addr = list_entry(entry, struct arm_addr, addr_list);
-		if ((arm_addr->start <= req->req.address) &&
-		    (arm_addr->end > req->req.address)) {
+		if (arm_addr->start <= req->req.address &&
+		    arm_addr->end > req->req.address) {
 			if (req->req.address + req->req.length <= arm_addr->end) {
 				offset = req->req.address - arm_addr->start;
 				spin_unlock_irq(&host_info_lock);
@@ -1950,7 +1939,7 @@ static int arm_get_buf(struct file_info 
 				    (int2ptr(req->req.recvb),
 				     arm_addr->addr_space_buffer + offset,
 				     req->req.length))
-					return (-EFAULT);
+					return -EFAULT;
 
 				/* We have to free the request, because we
 				 * queue no response, and therefore nobody
@@ -1960,13 +1949,13 @@ static int arm_get_buf(struct file_info 
 			} else {
 				DBGMSG("arm_get_buf request exceeded mapping");
 				spin_unlock_irq(&host_info_lock);
-				return (-EINVAL);
+				return -EINVAL;
 			}
 		}
 		entry = entry->next;
 	}
 	spin_unlock_irq(&host_info_lock);
-	return (-EINVAL);
+	return -EINVAL;
 }
 
 /* Copy data from user buffer to ARM buffer(s). */
@@ -1974,7 +1963,6 @@ static int arm_set_buf(struct file_info 
 {
 	struct arm_addr *arm_addr = NULL;
 	unsigned long offset;
-
 	struct list_head *entry;
 
 	DBGMSG("arm_set_buf "
@@ -1984,10 +1972,10 @@ static int arm_set_buf(struct file_info 
 
 	spin_lock_irq(&host_info_lock);
 	entry = fi->addr_list.next;
-	while (entry != &(fi->addr_list)) {
+	while (entry != &fi->addr_list) {
 		arm_addr = list_entry(entry, struct arm_addr, addr_list);
-		if ((arm_addr->start <= req->req.address) &&
-		    (arm_addr->end > req->req.address)) {
+		if (arm_addr->start <= req->req.address &&
+		    arm_addr->end > req->req.address) {
 			if (req->req.address + req->req.length <= arm_addr->end) {
 				offset = req->req.address - arm_addr->start;
 				spin_unlock_irq(&host_info_lock);
@@ -2001,7 +1989,7 @@ static int arm_set_buf(struct file_info 
 				    (arm_addr->addr_space_buffer + offset,
 				     int2ptr(req->req.sendb),
 				     req->req.length))
-					return (-EFAULT);
+					return -EFAULT;
 
 				/* We have to free the request, because we
 				 * queue no response, and therefore nobody
@@ -2011,33 +1999,32 @@ static int arm_set_buf(struct file_info 
 			} else {
 				DBGMSG("arm_set_buf request exceeded mapping");
 				spin_unlock_irq(&host_info_lock);
-				return (-EINVAL);
+				return -EINVAL;
 			}
 		}
 		entry = entry->next;
 	}
 	spin_unlock_irq(&host_info_lock);
-	return (-EINVAL);
+	return -EINVAL;
 }
 
 static int reset_notification(struct file_info *fi, struct pending_request *req)
 {
 	DBGMSG("reset_notification called - switch %s ",
-	       (req->req.misc == RAW1394_NOTIFY_OFF) ? "OFF" : "ON");
-	if ((req->req.misc == RAW1394_NOTIFY_OFF) ||
-	    (req->req.misc == RAW1394_NOTIFY_ON)) {
+	       req->req.misc == RAW1394_NOTIFY_OFF ? "OFF" : "ON");
+	if (req->req.misc == RAW1394_NOTIFY_OFF ||
+	    req->req.misc == RAW1394_NOTIFY_ON) {
 		fi->notification = (u8) req->req.misc;
 		free_pending_request(req);	/* we have to free the request, because we queue no response, and therefore nobody will free it */
 		return sizeof(struct raw1394_request);
 	}
-	/* error EINVAL (22) invalid argument */
-	return (-EINVAL);
+	return -EINVAL;
 }
 
 static int write_phypacket(struct file_info *fi, struct pending_request *req)
 {
-	struct hpsb_packet *packet = NULL;
-	int retval = 0;
+	struct hpsb_packet *packet;
+	int retval;
 	quadlet_t data;
 
 	data = be32_to_cpu((u32) req->req.sendb);
@@ -2077,9 +2064,9 @@ static int get_config_rom(struct file_in
 			 data, req->req.length);
 	if (copy_to_user(int2ptr(req->req.recvb), data, req->req.length))
 		ret = -EFAULT;
-	if (copy_to_user
-	    (int2ptr(req->req.tag), &fi->host->csr.rom->cache_head->len,
-	     sizeof(fi->host->csr.rom->cache_head->len)))
+	if (copy_to_user(int2ptr(req->req.tag),
+			 &fi->host->csr.rom->cache_head->len,
+			 sizeof(fi->host->csr.rom->cache_head->len)))
 		ret = -EFAULT;
 	if (copy_to_user(int2ptr(req->req.address), &fi->host->csr.generation,
 			 sizeof(fi->host->csr.generation)))
@@ -2087,32 +2074,37 @@ static int get_config_rom(struct file_in
 	if (copy_to_user(int2ptr(req->req.sendb), &status, sizeof(status)))
 		ret = -EFAULT;
 	kfree(data);
-	if (ret >= 0) {
-		free_pending_request(req);	/* we have to free the request, because we queue no response, and therefore nobody will free it */
-	}
+
+	/* We have to free the request because we queue no response
+	 * and therefore nobody will free it. */
+	if (ret >= 0)
+		free_pending_request(req);
+
 	return ret;
 }
 
 static int update_config_rom(struct file_info *fi, struct pending_request *req)
 {
-	int ret = sizeof(struct raw1394_request);
+	int status, ret = sizeof(struct raw1394_request);
 	quadlet_t *data = kmalloc(req->req.length, SLAB_KERNEL);
+
 	if (!data)
 		return -ENOMEM;
-	if (copy_from_user(data, int2ptr(req->req.sendb), req->req.length)) {
+	if (copy_from_user(data, int2ptr(req->req.sendb), req->req.length))
 		ret = -EFAULT;
-	} else {
-		int status = hpsb_update_config_rom(fi->host,
-						    data, req->req.length,
-						    (unsigned char)req->req.
-						    misc);
-		if (copy_to_user
-		    (int2ptr(req->req.recvb), &status, sizeof(status)))
+	else {
+		status = hpsb_update_config_rom(fi->host, data, req->req.length,
+						(unsigned char)req->req.misc);
+		if (copy_to_user(int2ptr(req->req.recvb), &status,
+				 sizeof(status)))
 			ret = -ENOMEM;
 	}
 	kfree(data);
+
+	/* We have to free the request because we queue no response
+	 * and therefore nobody will free it. */
 	if (ret >= 0) {
-		free_pending_request(req);	/* we have to free the request, because we queue no response, and therefore nobody will free it */
+		free_pending_request(req);
 		fi->cfgrom_upd = 1;
 	}
 	return ret;
@@ -2295,8 +2287,7 @@ static int state_connected(struct file_i
 			free_pending_request(req);	/* we have to free the request, because we queue no response, and therefore nobody will free it */
 			return sizeof(struct raw1394_request);
 		}
-		/* error EINVAL (22) invalid argument */
-		return (-EINVAL);
+		return -EINVAL;
 	case RAW1394_REQ_GET_ROM:
 		return get_config_rom(fi, req);
 
@@ -2347,14 +2338,13 @@ static ssize_t raw1394_write(struct file
 			return PTR_ERR(buffer);
 	} else
 #endif
-	if (count != sizeof(struct raw1394_request)) {
+	if (count != sizeof(struct raw1394_request))
 		return -EINVAL;
-	}
 
 	req = alloc_pending_request();
-	if (req == NULL) {
+	if (req == NULL)
 		return -ENOMEM;
-	}
+
 	req->file_info = fi;
 
 	if (copy_from_user(&req->req, buffer, sizeof(struct raw1394_request))) {
@@ -2376,9 +2366,8 @@ static ssize_t raw1394_write(struct file
 		break;
 	}
 
-	if (retval < 0) {
+	if (retval < 0)
 		free_pending_request(req);
-	}
 
 	return retval;
 }
@@ -2417,9 +2406,8 @@ static void queue_rawiso_event(struct fi
 			__queue_complete_req(req);
 		} else {
 			/* on allocation failure, signal an overflow */
-			if (fi->iso_handle) {
+			if (fi->iso_handle)
 				atomic_inc(&fi->iso_handle->overflows);
-			}
 		}
 	}
 	spin_unlock_irqrestore(&fi->reqlists_lock, flags);
@@ -2434,12 +2422,10 @@ static void rawiso_activity_cb(struct hp
 	spin_lock_irqsave(&host_info_lock, flags);
 	hi = find_host_info(iso->host);
 
-	if (hi != NULL) {
-		list_for_each_entry(fi, &hi->file_info_list, list) {
+	if (hi != NULL)
+		list_for_each_entry(fi, &hi->file_info_list, list)
 			if (fi->iso_handle == iso)
 				queue_rawiso_event(fi);
-		}
-	}
 
 	spin_unlock_irqrestore(&host_info_lock, flags);
 }
@@ -2779,11 +2765,9 @@ static int raw1394_release(struct inode 
 	if (fi->iso_state != RAW1394_ISO_INACTIVE)
 		raw1394_iso_shutdown(fi);
 
-	for (i = 0; i < 64; i++) {
-		if (fi->listen_channels & (1ULL << i)) {
+	for (i = 0; i < 64; i++)
+		if (fi->listen_channels & (1ULL << i))
 			hpsb_unlisten_channel(&raw1394_highlevel, fi->host, i);
-		}
-	}
 
 	spin_lock_irq(&host_info_lock);
 	fi->listen_channels = 0;
@@ -2802,7 +2786,7 @@ static int raw1394_release(struct inode 
 				list_for_each_entry(fi_hlp, &hi->file_info_list,
 						    list) {
 					entry = fi_hlp->addr_list.next;
-					while (entry != &(fi_hlp->addr_list)) {
+					while (entry != &fi_hlp->addr_list) {
 						arm_addr = list_entry(entry, struct
 								      arm_addr,
 								      addr_list);
@@ -2817,9 +2801,8 @@ static int raw1394_release(struct inode 
 						}
 						entry = entry->next;
 					}
-					if (another_host) {
+					if (another_host)
 						break;
-					}
 				}
 			}
 		}
@@ -2840,10 +2823,9 @@ static int raw1394_release(struct inode 
 		kfree(addr);
 	}			/* while */
 	spin_unlock_irq(&host_info_lock);
-	if (fail > 0) {
+	if (fail > 0)
 		printk(KERN_ERR "raw1394: during addr_list-release "
 		       "error(s) occurred \n");
-	}
 
 	for (;;) {
 		/* This locked section guarantees that neither
@@ -2876,18 +2858,17 @@ static int raw1394_release(struct inode 
 			continue;
 		for (dentry =
 		     fi->csr1212_dirs[i]->value.directory.dentries_head; dentry;
-		     dentry = dentry->next) {
+		     dentry = dentry->next)
 			csr1212_detach_keyval_from_directory(fi->host->csr.rom->
 							     root_kv,
 							     dentry->kv);
-		}
 		csr1212_release_keyval(fi->csr1212_dirs[i]);
 		fi->csr1212_dirs[i] = NULL;
 		csr_mod = 1;
 	}
 
-	if ((csr_mod || fi->cfgrom_upd)
-	    && hpsb_update_config_rom_image(fi->host) < 0)
+	if ((csr_mod || fi->cfgrom_upd) &&
+	    hpsb_update_config_rom_image(fi->host) < 0)
 		HPSB_ERR
 		    ("Failed to generate Configuration ROM image for host %d",
 		     fi->host->id);


-- 
Stefan Richter
-=====-=-==- ==-- ---==
http://arcgraph.de/sr/




