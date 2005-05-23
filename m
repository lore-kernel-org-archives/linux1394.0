From: t-stop@gmx.de
MIME-Version: 1.0
References: <200505151708.46087.matthias@php-site.de>
Subject: Re: [PATCH] Rules for Dropping packages?
Message-ID: <720.1116865569@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 23 09:28:34 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
 
> > today I realized probably a conceptional problem in the raw1394
> > infrastructure. What happens if raw1394_loop_iterate isn't called
> > frequently enough? In my case ARM (async transfer) feature + FCP
> handling
> > it seems to acumulate the incomming packages in some kind of a queue
> inside
> > the Raw1394 kernel mode driver. Do you think it is the right way? In my
> > opinion there should be a hyphenation point. How about dropping some
> entire
> > buffers? The problem with the current implementation is after beeing
> pretty
> > slowly the PC starts to write these buffers to disk and then it never
> > returns. So the computer becomes unusable. The same behaviour is the
> case
> > if some you try to debug raw1394 code with gdb. The entire user space
> > process is halted by SIGINT and the kernel driver goes on with data
> > acquisition and the buffers are still filled. My software is build on
> top
> > of the libraw1394 and it uses a Thread to call raw1394_loop_iterate.
> This
> > thread is gone to sleep in this case, too. Any ideas for this problem?
> > Maybe I am doing something wrong.
> 
> I wrote a patch to raw1394.c that restricts the incomming packages to some
> amount of packages in my current case it is 32 MB. I used almost the same 
> package dropping mechanism as the isochronous transfer. Actually, I think
> we 
> don't have any chance to workaround this problem as to drop some packages 
> otherwise PC may lock up in some cases. It's not a real lock up but a 
> statical swapping to disk. The only way to get out of this is to unplug
> the 
> device and to wait until the data was read back ;) I don't think it is
> good 
> in all cases. Maybe it is good to make a switch in raw1394 and libraw1394
> to 
> distinguish witch version is used. What is your opinion about this?

As I wrote in my two prevoius mails I found some weird behaviour in async
transmission when slowing down the user space. The buffers are never
dropped. Personally, I think it is not a good behaviour. How are your
opinions? Attached you will find a patch that contains the package dropping
for asynchronous packages and my old _DISABLE_SPIN_LOCK patch. I found that
on Hyperthreading and SMP-systems this patch is essential to work without
complete lockup. How about applying this to the trunk? Both patches are
configurable via kernel config and so they shouldn't harm anything. Both
patches leave isochronous transfer untouched. The only thing in the
_DROP_PACKAGES patch is the maximum queue size of 32 MB. Maybe it is a good
idea to make it configurable through the kernel configuration tool?

best regards
Matthias

here is the patch:

diff -a -u -N -r ieee1394_orig/Kconfig ieee1394/Kconfig
--- ieee1394_orig/Kconfig	2005-04-21 22:42:44.000000000 +0200
+++ ieee1394/Kconfig	2005-05-23 17:32:50.000000000 +0200
@@ -157,6 +157,26 @@
 	  To compile this driver as a module, say M here: the
 	  module will be called raw1394.
 
+config IEEE1394_DISABLE_SPINLOCKS
+	bool "disable unused spinlocks"
+	depends on IEEE1394_RAWIO
+	help
+	  Say Y here if you have problems with lockups when using SMP-systems.
+		  
+	  If you are unsure say N.
+
+config IEEE1394_DROP_ASYNC_PACKAGES
+	bool "drops asynchronous packages"
+	depends on IEEE1394_RAWIO
+	help
+	  Say Y here if you have problems with debugging while asynchronous
+	  packages are still transfered. The queue is restricted to 32 MB. 
+	  !Maybe it is a good idea to make it configurable here in the kernel
+	  configuration!
+
+	  If you are unsure say N.
+
+
 config IEEE1394_CMP
 	tristate "IEC61883-1 Plug support"
 	depends on IEEE1394
diff -a -u -N -r ieee1394_orig/raw1394.c ieee1394/raw1394.c
--- ieee1394_orig/raw1394.c	2005-04-19 19:54:37.000000000 +0200
+++ ieee1394/raw1394.c	2005-05-23 17:57:29.000000000 +0200
@@ -69,6 +69,14 @@
 #define DBGMSG(fmt, args...)
 #endif
 
+#ifdef CONFIG_IEEE1394_DISABLE_SPINLOCKS
+#define _DISABLE_SPINLOCKS 	1
+#endif
+
+#ifdef CONFIG_IEEE1394_DROP_ASYNC_PACKAGES
+#define _DROP_PACKAGES		1
+#endif
+
 static LIST_HEAD(host_info_list);
 static int host_count;
 static DEFINE_SPINLOCK(host_info_lock);
@@ -77,6 +85,11 @@
 static atomic_t iso_buffer_size;
 static const int iso_buffer_max = 4 * 1024 * 1024;	/* 4 MB */
 
+#if _DROP_PACKAGES
+static atomic_t arm_buffer_size;
+static const int arm_buffer_max = 32 * 1024 * 1024; 	/* 32 MB */
+#endif
+
 static struct hpsb_highlevel raw1394_highlevel;
 
 static int arm_read(struct hpsb_host *host, int nodeid, quadlet_t * buffer,
@@ -119,12 +132,22 @@
 
 static void free_pending_request(struct pending_request *req)
 {
+#if _DROP_PACKAGES
+	struct arm_request  *arm_req = NULL;
+#endif	
 	if (req->ibs) {
 		if (atomic_dec_and_test(&req->ibs->refcount)) {
 			atomic_sub(req->ibs->data_size, &iso_buffer_size);
 			kfree(req->ibs);
 		}
 	} else if (req->free_data) {
+#if _DROP_PACKAGES 	
+		arm_req  = (struct arm_request *) ((byte_t *)(req->data) +
+                        (sizeof (struct arm_request_response)));
+					            	    
+		if(atomic_read(&arm_buffer_size)>0)
+		    atomic_sub(arm_req->buffer_length, &arm_buffer_size);
+#endif	
 		kfree(req->data);
 	}
 	hpsb_free_packet(req->packet);
@@ -351,7 +374,9 @@
 static void fcp_request(struct hpsb_host *host, int nodeid, int direction,
 			int cts, u8 * data, size_t length)
 {
+#ifndef _DISABLE_SPINLOCKS
 	unsigned long flags;
+#endif	
 	struct host_info *hi;
 	struct file_info *fi;
 	struct pending_request *req, *req_next;
@@ -362,8 +387,9 @@
 		HPSB_INFO("dropped fcp request");
 		return;
 	}
-
+#ifndef _DISABLE_SPINLOCKS
 	spin_lock_irqsave(&host_info_lock, flags);
+#endif	
 	hi = find_host_info(host);
 
 	if (hi != NULL) {
@@ -403,8 +429,9 @@
 			list_add_tail(&req->list, &reqs);
 		}
 	}
+#ifndef _DISABLE_SPINLOCKS	
 	spin_unlock_irqrestore(&host_info_lock, flags);
-
+#endif
 	list_for_each_entry_safe(req, req_next, &reqs, list)
 	    queue_complete_req(req);
 }
@@ -899,7 +926,9 @@
 	       "addr: %4.4x %8.8x length: %Zu", nodeid,
 	       (u16) ((addr >> 32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
 	       length);
+#ifndef _DISABLE_SPINLOCKS	       
 	spin_lock(&host_info_lock);
+#endif	
 	hi = find_host_info(host);	/* search address-entry */
 	if (hi != NULL) {
 		list_for_each_entry(fi, &hi->file_info_list, list) {
@@ -924,7 +953,9 @@
 	if (!found) {
 		printk(KERN_ERR "raw1394: arm_read FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
+#ifndef _DISABLE_SPINLOCKS		       
 		spin_unlock(&host_info_lock);
+#endif		
 		return (RCODE_ADDRESS_ERROR);
 	} else {
 		DBGMSG("arm_read addr_entry FOUND");
@@ -954,7 +985,9 @@
 		req = __alloc_pending_request(SLAB_ATOMIC);
 		if (!req) {
 			DBGMSG("arm_read -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
 			spin_unlock(&host_info_lock);
+#endif			
 			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
 							   The request may be retried */
 		}
@@ -974,7 +1007,9 @@
 		if (!(req->data)) {
 			free_pending_request(req);
 			DBGMSG("arm_read -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
 			spin_unlock(&host_info_lock);
+#endif			
 			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
 							   The request may be retried */
 		}
@@ -1031,7 +1066,9 @@
 			    sizeof(struct arm_request));
 		queue_complete_req(req);
 	}
+#ifndef _DISABLE_SPINLOCKS	
 	spin_unlock(&host_info_lock);
+#endif	
 	return (rcode);
 }
 
@@ -1052,7 +1089,19 @@
 	       "addr: %4.4x %8.8x length: %Zu", nodeid,
 	       (u16) ((addr >> 32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
 	       length);
+	       
+#if _DROP_PACKAGES 
+	// new arm drop packages	
+	if ((atomic_read(&arm_buffer_size) + length) > arm_buffer_max) {
+	        HPSB_INFO("dropped arm_write request");
+	        return RCODE_DATA_ERROR;
+	}
+#endif
+	       
+	       
+#ifndef _DISABLE_SPINLOCKS	       
 	spin_lock(&host_info_lock);
+#endif	
 	hi = find_host_info(host);	/* search address-entry */
 	if (hi != NULL) {
 		list_for_each_entry(fi, &hi->file_info_list, list) {
@@ -1077,7 +1126,9 @@
 	if (!found) {
 		printk(KERN_ERR "raw1394: arm_write FAILED addr_entry not found"
 		       " -> rcode_address_error\n");
+#ifndef _DISABLE_SPINLOCKS		       
 		spin_unlock(&host_info_lock);
+#endif		
 		return (RCODE_ADDRESS_ERROR);
 	} else {
 		DBGMSG("arm_write addr_entry FOUND");
@@ -1106,7 +1157,9 @@
 		req = __alloc_pending_request(SLAB_ATOMIC);
 		if (!req) {
 			DBGMSG("arm_write -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
 			spin_unlock(&host_info_lock);
+#endif			
 			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
 							   The request my be retried */
 		}
@@ -1118,10 +1171,17 @@
 		if (!(req->data)) {
 			free_pending_request(req);
 			DBGMSG("arm_write -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
 			spin_unlock(&host_info_lock);
+#endif			
 			return (RCODE_CONFLICT_ERROR);	/* A resource conflict was detected.
 							   The request may be retried */
 		}
+#if _DROP_PACKAGES 		
+		// new data block dropping		
+                atomic_add(length, &arm_buffer_size);
+#endif	
+		
 		req->free_data = 1;
 		req->file_info = fi;
 		req->req.type = RAW1394_REQ_ARM;
@@ -1165,7 +1225,9 @@
 			    sizeof(struct arm_request));
 		queue_complete_req(req);
 	}
+#ifndef _DISABLE_SPINLOCKS	
 	spin_unlock(&host_info_lock);
+#endif	
 	return (rcode);
 }
 
@@ -1849,6 +1911,11 @@
 	vfree(addr->addr_space_buffer);
 	kfree(addr);
 	free_pending_request(req);	/* immediate success or fail */
+	
+#if _DROP_PACKAGES
+        atomic_set(&arm_buffer_size, 0);
+#endif
+	
 	return sizeof(struct raw1394_request);
 }
 
@@ -2722,9 +2789,10 @@
 	spin_unlock_irq(&host_info_lock);
 
 	fail = 0;
+#ifndef _DISABLE_SPINLOCKS	
 	/* set address-entries invalid */
 	spin_lock_irq(&host_info_lock);
-
+#endif
 	while (!list_empty(&fi->addr_list)) {
 		another_host = 0;
 		lh = fi->addr_list.next;
@@ -2774,7 +2842,9 @@
 		vfree(addr->addr_space_buffer);
 		kfree(addr);
 	}			/* while */
+#ifndef _DISABLE_SPINLOCKS	
 	spin_unlock_irq(&host_info_lock);
+#endif	
 	if (fail > 0) {
 		printk(KERN_ERR "raw1394: during addr_list-release "
 		       "error(s) occurred \n");
@@ -2923,6 +2993,15 @@
 
 	HPSB_INFO("raw1394: /dev/%s device initialized", RAW1394_DEVICE_NAME);
 
+#if _DROP_PACKAGES
+	HPSB_INFO("raw1394: _DROP_PACKAGES patch activated!");
+	atomic_set(&arm_buffer_size, 0);
+#endif  
+
+#ifdef _DISABLE_SPINLOCKS
+        HPSB_INFO("raw1394: _DISABLE_SPINLOCKS patch activated!");
+#endif	
+
 	ret = hpsb_register_protocol(&raw1394_driver);
 	if (ret) {
 		HPSB_ERR("raw1394: failed to register protocol");








