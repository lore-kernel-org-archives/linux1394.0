From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
MIME-Version: 1.0
References: <29632.1100883266@www70.gmx.net>
Subject: [PATCH]Re: complete crash with SMP
Message-ID: <21324.1102613079@www2.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  9 09:25:10 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi to all,

I found a solution for the described problem, but I am not really sure if it
may harm any other 1394 application. The problem was that in some cases the
complete PC locked up when the device sends asynchronous packages and the
user space program chrashed before. 

The patch includes a new KConfig switch to disable some spinlocks in
Raw1394.o and only this switch enables the patch. 
We tested three different isochronous devices and they worked as espected
with this patch. Actually I can't see any problem  with the other parts of
raw1394, but it may be a good idea to have more testing with this patch
before applying it. Does anyone of you has a firewire harddrive? That may be
a good Testcase. 
Unfortunately the patch was against Raw1394.c V1231 and KConfig V1204. I
will try to provide a newer patch in the next days.

best regards
Matthias

--- ieee1394_orig/Kconfig	2004-04-06 14:41:22.000000000 +0200
+++ ieee1394/Kconfig	2004-11-26 14:37:43.870860440 +0100
@@ -64,6 +64,8 @@
 	  with MacOSX and WinXP IP-over-1394), enable this option and the
 	  eth1394 option below.
 
+	    
+
 comment "Device Drivers"
 	depends on IEEE1394
 
@@ -160,6 +162,14 @@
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
 config IEEE1394_CMP
 	tristate "IEC61883-1 Plug support"
 	depends on IEEE1394
diff -u -r -N ieee1394_orig/raw1394.c ieee1394/raw1394.c
--- ieee1394_orig/raw1394.c	2004-07-08 16:29:51.000000000 +0200
+++ ieee1394/raw1394.c	2004-11-26 14:39:44.000000000 +0100
@@ -74,6 +74,10 @@
 #define DBGMSG(fmt, args...)
 #endif
 
+#ifdef CONFIG_IEEE1394_DISABLE_SPINLOCKS
+#define _DISABLE_SPINLOCKS
+#endif
+
 static LIST_HEAD(host_info_list);
 static int host_count;
 static spinlock_t host_info_lock = SPIN_LOCK_UNLOCKED;
@@ -352,7 +356,9 @@
 static void fcp_request(struct hpsb_host *host, int nodeid, int direction,
 			int cts, u8 *data, size_t length)
 {
+#ifndef _DISABLE_SPINLOCKS
         unsigned long flags;
+#endif	
         struct host_info *hi;
         struct file_info *fi;
         struct pending_request *req, *req_next;
@@ -363,8 +369,9 @@
                 HPSB_INFO("dropped fcp request");
                 return;
         }
-
+#ifndef _DISABLE_SPINLOCKS
         spin_lock_irqsave(&host_info_lock, flags);
+#endif	
         hi = find_host_info(host);
 
         if (hi != NULL) {
@@ -403,8 +410,9 @@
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
@@ -878,7 +886,9 @@
               "addr: %4.4x %8.8x length: %Zu", nodeid,
               (u16) ((addr >>32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
               length);
+#ifndef _DISABLE_SPINLOCKS	      
         spin_lock(&host_info_lock);
+#endif	
         hi = find_host_info(host); /* search address-entry */
         if (hi != NULL) {
                 list_for_each_entry(fi, &hi->file_info_list, list) {
@@ -901,7 +911,9 @@
         if (!found) {
                 printk(KERN_ERR "raw1394: arm_read FAILED addr_entry not
found"
                 " -> rcode_address_error\n");
+#ifndef _DISABLE_SPINLOCKS		
                 spin_unlock(&host_info_lock);
+#endif		
                 return (RCODE_ADDRESS_ERROR);
         } else {
                 DBGMSG("arm_read addr_entry FOUND");
@@ -928,7 +940,9 @@
                 req = __alloc_pending_request(SLAB_ATOMIC);
                 if (!req) {
                         DBGMSG("arm_read -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
                         spin_unlock(&host_info_lock);
+#endif			
                         return(RCODE_CONFLICT_ERROR); /* A resource
conflict was detected.
                                                         The request may be
retried */
                 }
@@ -944,7 +958,9 @@
                 if (!(req->data)) {
                         free_pending_request(req);
                         DBGMSG("arm_read -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
                         spin_unlock(&host_info_lock);
+#endif			
                         return(RCODE_CONFLICT_ERROR); /* A resource
conflict was detected.
                                                         The request may be
retried */
                 }
@@ -990,7 +1006,9 @@
                         sizeof (struct arm_request));
                 queue_complete_req(req);
         }
+#ifndef _DISABLE_SPINLOCKS	
         spin_unlock(&host_info_lock);
+#endif	
         return(rcode);
 }
 
@@ -1011,7 +1029,9 @@
               "addr: %4.4x %8.8x length: %Zu", nodeid,
               (u16) ((addr >>32) & 0xFFFF), (u32) (addr & 0xFFFFFFFF),
               length);
+#ifndef _DISABLE_SPINLOCKS	      
         spin_lock(&host_info_lock);
+#endif	
         hi = find_host_info(host); /* search address-entry */
         if (hi != NULL) {
                 list_for_each_entry(fi, &hi->file_info_list, list) {
@@ -1034,7 +1054,9 @@
         if (!found) {
                 printk(KERN_ERR "raw1394: arm_write FAILED addr_entry not
found"
                 " -> rcode_address_error\n");
+#ifndef _DISABLE_SPINLOCKS		
                 spin_unlock(&host_info_lock);
+#endif		
                 return (RCODE_ADDRESS_ERROR);
         } else {
                 DBGMSG("arm_write addr_entry FOUND");
@@ -1062,7 +1084,9 @@
                 req = __alloc_pending_request(SLAB_ATOMIC);
                 if (!req) {
                         DBGMSG("arm_write -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
                         spin_unlock(&host_info_lock);
+#endif			
                         return(RCODE_CONFLICT_ERROR); /* A resource
conflict was detected.
                                                         The request my be
retried */
                 }
@@ -1073,7 +1097,9 @@
                 if (!(req->data)) {
                         free_pending_request(req);
                         DBGMSG("arm_write -> rcode_conflict_error");
+#ifndef _DISABLE_SPINLOCKS			
                         spin_unlock(&host_info_lock);
+#endif			
                         return(RCODE_CONFLICT_ERROR); /* A resource
conflict was detected.
                                                         The request may be
retried */
                 }
@@ -1114,7 +1140,9 @@
                         sizeof (struct arm_request));
                 queue_complete_req(req);
         }
+#ifndef _DISABLE_SPINLOCKS	
         spin_unlock(&host_info_lock);
+#endif	
         return(rcode);
 }
 
@@ -2567,15 +2595,15 @@
                         hpsb_unlisten_channel(&raw1394_highlevel, fi->host,
i);
                 }
         }
-
-        spin_lock_irq(&host_info_lock);
+        spin_lock_irq(&host_info_lock);	
         fi->listen_channels = 0;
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
@@ -2618,7 +2646,9 @@
                 vfree(addr->addr_space_buffer);
                 kfree(addr);
         } /* while */
+#ifndef _DISABLE_SPINLOCKS	
         spin_unlock_irq(&host_info_lock);
+#endif	
         if (fail > 0) {
                 printk(KERN_ERR "raw1394: during addr_list-release "
                         "error(s) occurred \n");
@@ -2748,6 +2778,9 @@
         }
 
         HPSB_INFO("raw1394: /dev/%s device initialized",
RAW1394_DEVICE_NAME);
+#ifdef _DISABLE_SPINLOCKS
+	HPSB_INFO("raw1394: _DISABLE_SPINLOCKS patch activated!");
+#endif	
 
 	ret = hpsb_register_protocol(&raw1394_driver);
 	if (ret) {
@@ -2757,7 +2790,6 @@
 		hpsb_unregister_highlevel(&raw1394_highlevel);
 		return ret;
 	}
-
         return 0;
 }



