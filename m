From: Francois Retief <fgretief@sun.ac.za>
Subject: csr1212 support for libraw1394
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_aoVuBX3wg1GqhSp"
Message-Id: <200412101011.06628.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 10 00:12:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@denney.org
Cc: linux1394-devel@lists.sourceforge.net

--Boundary-00=_aoVuBX3wg1GqhSp
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Dan,

Currently in libraw1394-1.1.0, it is very difficult to add new csr1212 entries 
to the configuration ROM from userspace.  Attached is my attempt at fixing 
the situation.  It uses the csr1212.[ch] files from the ieee1394-2.6 tree.

The raw1394_modify_config_rom() function in raw1394.c of the ieee1394-2.6 tree
has a couple of bugs which is fixed in raw1394.modify_cfrom.patch.  It also 
improves the function by ensuring that the original entries is restored when 
an error occurs.  The current implementation deletes the entries before 
proceding and does not restore them when a failure occurs.  

The csr1212.fixes.patch file fixes a bug in the csr1212_parse_dir_entry() 
function. 

The libraw1394.modify_rom.patch adds the raw1394_modify_config_rom() function
to libraw1394.

The cfrom_test.c file demonstrates the adding/removing of csr1212 entries 
to/from the configuration ROM.  It uses the csr1212.[ch] functions to create
a keyval tree.  The functions raw1394_add_config_rom() and 
raw1394_remove_config_rom() is possible candidates for inclusion into 
libraw1394. 

Any suggestions and feedback would be appreciated. 

Cheers
  Francois
-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_aoVuBX3wg1GqhSp
Content-Type: text/x-diff;
  charset="us-ascii";
  name="csr1212.fixes.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="csr1212.fixes.patch"

Against rev. 1234

o Fix spelling/typos.
o Fix keyval parsing problem.
o Remove 'interrupt.h' header.
o If we are not checking the bus info block's CRC, then don't read 
  the rest of the data specified by crc_len. Later when we parse the
  configuration ROM, we can do a single block read (if supported) 
  to fetch the data, saving us the effort of reading the data with 
  quadlet reads.

Signed-off-by: Francois Retief <fgretief@ieee.org>

Index: ieee1394-2.6-work/csr1212.c
===================================================================
--- ieee1394-2.6-work.orig/csr1212.c	2004-07-02 18:40:16.000000000 +0200
+++ ieee1394-2.6-work/csr1212.c	2004-12-09 22:26:27.337130768 +0200
@@ -1206,7 +1206,7 @@
 {
 	struct csr1212_bus_info_block_img *bi;
 	struct csr1212_cache_region *cr;
-	int i;
+	int pos;
 	int ret;
 
 	/* IEEE 1212 says that the entire bus info block should be readable in
@@ -1214,10 +1214,10 @@
 	 * Unfortunately, many IEEE 1394 devices do not abide by that, so the
 	 * bus info block will be read 1 quadlet at a time.  The rest of the
 	 * ConfigROM will be read according to the max_rom field. */
-	for (i = 0; i < csr->bus_info_len; i += sizeof(csr1212_quad_t)) {
-		ret = csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE + i,
+	for (pos = 0; pos < csr->bus_info_len; pos += sizeof(csr1212_quad_t)) {
+		ret = csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE + pos,
 					 sizeof(csr1212_quad_t),
-					 &csr->cache_head->data[bytes_to_quads(i)],
+					 &csr->cache_head->data[bytes_to_quads(pos)],
 					 csr->private);
 		if (ret != CSR1212_SUCCESS)
 			return ret;
@@ -1226,22 +1226,22 @@
 	bi = (struct csr1212_bus_info_block_img*)csr->cache_head->data;
 	csr->crc_len = quads_to_bytes(bi->crc_length);
 
+	if (bytes_to_quads(csr->bus_info_len - sizeof(csr1212_quad_t)) != bi->length)
+		return CSR1212_EINVAL;	
+
+#if 0   
 	/* IEEE 1212 recommends that crc_len be equal to bus_info_len, but that is not
 	 * always the case, so read the rest of the crc area 1 quadlet at a time. */
-	for (i = csr->bus_info_len; i <= csr->crc_len; i += sizeof(csr1212_quad_t)) {
-		ret = csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE + i,
+	for (pos = csr->bus_info_len; pos <= csr->crc_len; pos += sizeof(csr1212_quad_t)) {
+		ret = csr->ops->bus_read(csr, CSR1212_CONFIG_ROM_SPACE_BASE + pos,
 					 sizeof(csr1212_quad_t),
-					 &csr->cache_head->data[bytes_to_quads(i)],
+					 &csr->cache_head->data[bytes_to_quads(pos)],
 					 csr->private);
 		if (ret != CSR1212_SUCCESS)
 			return ret;
 	}
-
-	if (bytes_to_quads(csr->bus_info_len - sizeof(csr1212_quad_t)) != bi->length)
-		return CSR1212_EINVAL;
-
-#if 0
-	/* Apparently there are too many differnt wrong implementations of the
+	
+	/* Apparently there are too many different wrong implementations of the
 	 * CRC algorithm that verifying them is moot. */
 	if ((csr1212_crc16(bi->data, bi->crc_length) != bi->crc) &&
 	    (csr1212_msft_crc16(bi->data, bi->crc_length) != bi->crc))
@@ -1255,7 +1255,7 @@
 	cr->next = NULL;
 	cr->prev = NULL;
 	cr->offset_start = 0;
-	cr->offset_end = csr->crc_len + 4;
+	cr->offset_end = pos;
 
 	csr->cache_head->filled_head = cr;
 	csr->cache_head->filled_tail = cr;
@@ -1324,7 +1324,8 @@
 
 		k->prev = dir;
 		k->next = dir->next;
-		dir->next->prev = k;
+		if (dir->next)
+			dir->next->prev = k;
 		dir->next = k;
 	}
 	ret = csr1212_attach_keyval_to_directory(dir, k);
@@ -1351,7 +1352,7 @@
 	kvi_len = CSR1212_BE16_TO_CPU(kvi->length);
 
 #if 0
-	/* Apparently there are too many differnt wrong implementations of the
+	/* Apparently there are too many different wrong implementations of the
 	 * CRC algorithm that verifying them is moot. */
 	if ((csr1212_crc16(kvi->data, kvi_len) != kvi->crc) &&
 	    (csr1212_msft_crc16(kvi->data, kvi_len) != kvi->crc)) {
Index: ieee1394-2.6-work/csr1212.h
===================================================================
--- ieee1394-2.6-work.orig/csr1212.h	2004-07-02 18:38:46.000000000 +0200
+++ ieee1394-2.6-work/csr1212.h	2004-12-06 22:39:44.000000000 +0200
@@ -36,7 +36,6 @@
 
 #include <linux/types.h>
 #include <linux/slab.h>
-#include <linux/interrupt.h>
 #include <linux/sched.h>
 #include <linux/vmalloc.h>
 #include <asm/pgalloc.h>

--Boundary-00=_aoVuBX3wg1GqhSp
Content-Type: text/x-diff;
  charset="us-ascii";
  name="raw1394.modify_cfrom.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="raw1394.modify_cfrom.patch"

Against rev. 1234

o Fix problem with freeing the cache using kfree, while the cache were
  allocated using vmalloc. Use CSR1212_FREE(x) macro instead.

o Fix buffer overflow condition with by ensuring that dr variable is 
  smaller than RAW1394_MAX_USER_CSR_DIRS constant.

o Improve implementation of modify_config_rom() function by ensuring
  that the original data is restored when an error occures.

Signed-off-by: Francois Retief <fgretief@ieee.org>

Index: ieee1394-2.6-work/raw1394.c
===================================================================
--- ieee1394-2.6-work.orig/raw1394.c	2004-07-15 17:53:54.000000000 +0200
+++ ieee1394-2.6-work/raw1394.c	2004-12-09 22:57:02.211187512 +0200
@@ -1941,113 +1941,186 @@
 
 static int modify_config_rom(struct file_info *fi, struct pending_request *req)
 {
+	struct csr1212_keyval *user_dir;
 	struct csr1212_keyval *kv;
 	struct csr1212_csr_rom_cache *cache;
 	struct csr1212_dentry *dentry;
 	u32 dr;
 	int ret = 0;
 
-	if (req->req.misc == ~0) {
-		if (req->req.length == 0) return -EINVAL;
+	/* When length is zero, delete user directory from the ConfigROM */
+	if (req->req.length == 0) {
+		dr = req->req.misc;
+		
+		if (dr >= RAW1394_MAX_USER_CSR_DIRS)
+			return -EINVAL;
+			
+		if (fi->csr1212_dirs[dr] == NULL)
+			return -EINVAL;
+		
+		/* Detach all the kv entries from root directory */
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head; 
+		     dentry; dentry = dentry->next)
+			csr1212_detach_keyval_from_directory(
+				fi->host->csr.rom->root_kv, dentry->kv);
+		
+		/* Remove the user directory */
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		
+		/* Update the Config ROM */
+		fi->host->update_config_rom = 1;
+		hpsb_update_config_rom_image(fi->host);
+		
+		/* we have to free the request, because we queue no response,
+		 * and therefore nobody will free it */
+		free_pending_request(req);
+		return sizeof(struct raw1394_request);
+	}
 
+	/* Buffer should be at least 8 bytes in length */
+	if (req->req.length < 8) 
+		return -EINVAL;
+	
+	if (req->req.misc == ~0) {
 		/* Find an unused slot */
-		for (dr = 0; dr < RAW1394_MAX_USER_CSR_DIRS && fi->csr1212_dirs[dr]; dr++);
-
-		if (dr == RAW1394_MAX_USER_CSR_DIRS) return -ENOMEM;
-
-		fi->csr1212_dirs[dr] = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
-		if (!fi->csr1212_dirs[dr]) return -ENOMEM;
+		for (dr = 0; dr < RAW1394_MAX_USER_CSR_DIRS; dr++)
+			if (fi->csr1212_dirs[dr] == NULL)
+				break;
 	} else {
+		/* Previously allocated slot */
 		dr = req->req.misc;
-		if (!fi->csr1212_dirs[dr]) return -EINVAL;
-
-		/* Delete old stuff */
-		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
-		     dentry; dentry = dentry->next) {
-			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv,
-							     dentry->kv);
-		}
-
-		if (req->req.length == 0) {
-			csr1212_release_keyval(fi->csr1212_dirs[dr]);
-			fi->csr1212_dirs[dr] = NULL;
-
-			hpsb_update_config_rom_image(fi->host);
-			free_pending_request(req);
-			return sizeof(struct raw1394_request);
-		}
 	}
+	
+	/* Check that the index falls within the array */
+	if (dr >= RAW1394_MAX_USER_CSR_DIRS)
+		return (req->req.misc == ~0) ? -ENOMEM : -EINVAL;
 
+	/* Store the user directory index that will be used */
+	if (copy_to_user(int2ptr(req->req.recvb), &dr, sizeof(dr)))
+		return -EFAULT;
+	
+	user_dir = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
+	if (!user_dir)
+		return -ENOMEM;
+
+	/* Create a CSR1212 cache for the data */
 	cache = csr1212_rom_cache_malloc(0, req->req.length);
 	if (!cache) {
-		csr1212_release_keyval(fi->csr1212_dirs[dr]);
-		fi->csr1212_dirs[dr] = NULL;
+		csr1212_release_keyval(user_dir);
 		return -ENOMEM;
 	}
-
-	cache->filled_head = kmalloc(sizeof(struct csr1212_cache_region), GFP_KERNEL);
+	cache->filled_head = CSR1212_MALLOC(sizeof(struct csr1212_cache_region));
 	if (!cache->filled_head) {
-		csr1212_release_keyval(fi->csr1212_dirs[dr]);
-		fi->csr1212_dirs[dr] = NULL;
 		CSR1212_FREE(cache);
+		csr1212_release_keyval(user_dir);
 		return -ENOMEM;
 	}
 	cache->filled_tail = cache->filled_head;
-
-	if (copy_from_user(cache->data, int2ptr(req->req.sendb),
-			   req->req.length)) {
-		csr1212_release_keyval(fi->csr1212_dirs[dr]);
-		fi->csr1212_dirs[dr] = NULL;
+	
+	/* Copy the data into the cache */
+	if (copy_from_user(cache->data, int2ptr(req->req.sendb), req->req.length)) {
+		CSR1212_FREE(cache->filled_head);
 		CSR1212_FREE(cache);
-		ret= -EFAULT;
-	} else {
-		cache->len = req->req.length;
-		cache->filled_head->offset_start = 0;
-		cache->filled_head->offset_end = cache->size -1;
-
-		cache->layout_head = cache->layout_tail = fi->csr1212_dirs[dr];
-
-		ret = CSR1212_SUCCESS;
-		/* parse all the items */
-		for (kv = cache->layout_head; ret == CSR1212_SUCCESS && kv;
-		     kv = kv->next) {
-			ret = csr1212_parse_keyval(kv, cache);
-		}
-
-		/* attach top level items to the root directory */
-		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
-		     ret == CSR1212_SUCCESS && dentry; dentry = dentry->next) {
-			ret = csr1212_attach_keyval_to_directory(fi->host->csr.rom->root_kv,
-								 dentry->kv);
-		}
-
-		if (ret == CSR1212_SUCCESS) {
-			ret = hpsb_update_config_rom_image(fi->host);
-
-			if (ret >= 0 && copy_to_user(int2ptr(req->req.recvb),
-						    &dr, sizeof(dr))) {
-				ret = -ENOMEM;
-			}
-		}
+		csr1212_release_keyval(user_dir);
+		return -EFAULT;
+	} 
+	cache->len = req->req.length;
+	cache->filled_head->offset_start = 0;
+	cache->filled_head->offset_end = cache->size -1;
+	cache->layout_head = cache->layout_tail = user_dir;
+	
+	ret = CSR1212_SUCCESS;
+	
+	/* Parse all the items */
+	for (kv = cache->layout_head; kv; kv = kv->next) {
+		ret = csr1212_parse_keyval(kv, cache);
+		if (ret != CSR1212_SUCCESS) 
+			break;
 	}
-	kfree(cache->filled_head);
-	kfree(cache);
-
-	if (ret >= 0) {
-		/* we have to free the request, because we queue no response,
-		 * and therefore nobody will free it */
-		free_pending_request(req);
-		return sizeof(struct raw1394_request);
-	} else {
+	
+	/* At this point we parsed the data and the user_dir is ready.
+	 * The cache will not be needed after this point, so free it. */
+	CSR1212_FREE(cache->filled_head);
+	CSR1212_FREE(cache);
+	
+	/* Parsing failed */
+	if (ret != CSR1212_SUCCESS) {
+		csr1212_release_keyval(user_dir);
+		return ret;
+	}
+	
+	if (fi->csr1212_dirs[dr]) {
+		/* Detach the previous top-level items from the root directory */
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head; 
+		     dentry; dentry = dentry->next)
+			csr1212_detach_keyval_from_directory(
+				fi->host->csr.rom->root_kv, dentry->kv);
+	}
+	
+	/* Swap the old and new directories */
+	kv = fi->csr1212_dirs[dr];
+	fi->csr1212_dirs[dr] = user_dir;
+	user_dir = kv;
+	
+	/* Attach the top-level item to the root directory */
+	for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+	     dentry; dentry = dentry->next) {
+		ret = csr1212_attach_keyval_to_directory(
+			fi->host->csr.rom->root_kv, dentry->kv);
+		if (ret != CSR1212_SUCCESS)
+			break;
+	}
+	if (ret != CSR1212_SUCCESS)
+		goto fail;
+		
+	/* Update the Config ROM image */
+	fi->host->update_config_rom = 1;
+	hpsb_update_config_rom_image(fi->host);
+
+	/* Release entries of previous directory, if any */
+	if (user_dir)
+		csr1212_release_keyval(user_dir);
+	
+	/* we have to free the request, because we queue no response,
+	 * and therefore nobody will free it */
+	free_pending_request(req);
+	return sizeof(struct raw1394_request); /* success */
+	
+fail:
+	/* Detach newly inserted items from root directory */
+	for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+	     dentry; dentry = dentry->next) {
+		csr1212_detach_keyval_from_directory(
+			fi->host->csr.rom->root_kv, dentry->kv);
+	}
+	
+	/* Release/free detached items */
+	csr1212_release_keyval(fi->csr1212_dirs[dr]);
+	
+	/* Swap the orignal directory back */
+	fi->csr1212_dirs[dr] = user_dir;
+	user_dir = NULL;
+	
+	/* Restore the original items. (Rollback point) */
+	if (fi->csr1212_dirs[dr]) {
+		int retval = CSR1212_SUCCESS;
+		
+		/* Re-attach the original items to the root directory */
 		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
 		     dentry; dentry = dentry->next) {
-			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv,
-							     dentry->kv);
-		}
-		csr1212_release_keyval(fi->csr1212_dirs[dr]);
-		fi->csr1212_dirs[dr] = NULL;
-		return ret;
+			retval = csr1212_attach_keyval_to_directory(
+				fi->host->csr.rom->root_kv, dentry->kv);
+			if (retval != CSR1212_SUCCESS)
+				break;
+		}
+		
+		/* If we get an error here, then remove the original items too,
+		 * return the first original error in ret. */
+		if (retval != CSR1212_SUCCESS)
+			goto fail;
 	}
+	return ret;
 }
 
 static int state_connected(struct file_info *fi, struct pending_request *req)
@@ -2646,19 +2719,35 @@
 	/* Remove any sub-trees left by user space programs */
 	for (i = 0; i < RAW1394_MAX_USER_CSR_DIRS; i++) {
 		struct csr1212_dentry *dentry;
-		if (!fi->csr1212_dirs[i]) continue;
+		
+		if (!fi->csr1212_dirs[i]) 
+			continue;
+			
 		for (dentry = fi->csr1212_dirs[i]->value.directory.dentries_head;
 		     dentry; dentry = dentry->next) {
-			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv, dentry->kv);
+			
+			csr1212_detach_keyval_from_directory(
+				fi->host->csr.rom->root_kv, dentry->kv);
+			
+			/* Flag to indicate that changes were made to ConfigROM */
+			fi->host->update_config_rom = 1;
 		}
+		printk(KERN_ERR "Releasing user directory #%d\n", i);
 		csr1212_release_keyval(fi->csr1212_dirs[i]);
 		fi->csr1212_dirs[i] = NULL;
-		csr_mod = 1;
+		csr_mod = 1; // obsolete, remove later
 	}
-
-	if ((csr_mod || fi->cfgrom_upd) && hpsb_update_config_rom_image(fi->host) < 0)
-		HPSB_ERR("Failed to generate Configuration ROM image for host %d", fi->host->id);
-
+	
+	/* Legacy ConfigROM update flag */
+	if (fi->cfgrom_upd) 
+		fi->host->update_config_rom = 1;
+	
+	if (fi->host->update_config_rom) {
+		if (hpsb_update_config_rom_image(fi->host) < 0) {
+			HPSB_ERR("Failed to generate Configuration ROM image for host %d", fi->host->id);
+                }
+        }
+	
         if (fi->state == connected) {
                 spin_lock_irq(&host_info_lock);
                 list_del(&fi->list);

--Boundary-00=_aoVuBX3wg1GqhSp
Content-Type: text/x-diff;
  charset="us-ascii";
  name="libraw1394.modify_rom.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="libraw1394.modify_rom.patch"


o Add the request constant for the MODIFY_ROM interface.
o Add the modify_config_rom function. 

Author: Francois Retief <fgretief@ieee.org>
Date: 04/12/2004

Index: libraw1394-work/src/kernel-raw1394.h
===================================================================
--- libraw1394-work.orig/src/kernel-raw1394.h	2004-11-11 17:43:07.000000000 +0200
+++ libraw1394-work/src/kernel-raw1394.h	2004-12-09 23:11:51.812947488 +0200
@@ -27,6 +27,7 @@
 #define RAW1394_REQ_GET_ROM         203
 #define RAW1394_REQ_UPDATE_ROM      204
 #define RAW1394_REQ_ECHO            205
+#define RAW1394_REQ_MODIFY_ROM      206
 
 #define RAW1394_REQ_ARM_REGISTER    300
 #define RAW1394_REQ_ARM_UNREGISTER  301
Index: libraw1394-work/src/main.c
===================================================================
--- libraw1394-work.orig/src/main.c	2004-12-03 16:58:56.000000000 +0200
+++ libraw1394-work/src/main.c	2004-12-09 23:11:51.813947336 +0200
@@ -367,3 +367,25 @@
 
         return status;
 }
+
+int raw1394_modify_config_rom(raw1394handle_t handle, quadlet_t *buffer,
+        size_t buffersize, u_int32_t *index)
+{
+        struct raw1394_request req;
+        int new_idx = ~0;
+
+        CLEAR_REQ(&req);
+
+        req.type = RAW1394_REQ_MODIFY_ROM;
+        req.sendb = (unsigned long) buffer;
+        req.length = buffersize;
+        req.recvb = (unsigned long)&new_idx; 
+        req.misc = index ? *index : ~0;
+
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -1;
+
+        if (index)
+           *index = new_idx;    
+
+        return 0; /* success */
+}
Index: libraw1394-work/src/raw1394.h
===================================================================
--- libraw1394-work.orig/src/raw1394.h	2004-12-09 23:10:39.616922952 +0200
+++ libraw1394-work/src/raw1394.h	2004-12-09 23:17:01.844815480 +0200
@@ -1126,6 +1126,21 @@
 
 
 /**
+ * raw1394_modify_config_rom - modify the configuration ROM by adding/removing entries.
+ * @handle: libraw1394 handle
+ * @buffer: pointer to a buffer where the CSR1212 entries is stored.
+ * @buffersize: size of the buffer
+ * @index: pointer to a variable that holds the index number of the config ROM entries.
+ *
+ * returns the index of the ROM entries in the index field, overwriting the old value.
+ *
+ * Returns: 0 on success or -1 on failure (sets errno)
+ *
+ **/
+int raw1394_modify_config_rom(raw1394handle_t handle, quadlet_t *buffer,
+        size_t buffersize, u_int32_t *index);
+
+/**
  * iso_handler_t - DEPRECATED
  * @handle: libraw1394 handle
  *

--Boundary-00=_aoVuBX3wg1GqhSp
Content-Type: text/x-csrc;
  charset="us-ascii";
  name="cfrom_test.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="cfrom_test.c"

/*
 * cfrom_test.c -- Simple test program to test IEEE 1212 functionality
 *
 * Copyright (C) 2004 Francois Retief <fgretief@ieee.org>
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions are met:
 *
 *    1. Redistributions of source code must retain the above copyright notice,
 *       this list of conditions and the following disclaimer.
 *    2. Redistributions in binary form must reproduce the above copyright
 *       notice, this list of conditions and the following disclaimer in the
 *       documentation and/or other materials provided with the distribution.
 *    3. The name of the author may not be used to endorse or promote products
 *       derived from this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED
 * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO
 * EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
 * SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
 * PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS;
 * OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
 * WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR
 * OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF
 * ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 */
 
/* 
 * This test program is used to add and remove a new IEEE 1212 directory to 
 * the configuration ROM of the IEEE 1394 subsystem from user-space.
 */

#ifdef HAVE_CONFIG_H
#include <config.h>
#endif

#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#include <errno.h>
#include <unistd.h>
#include <signal.h>

#include <libraw1394/raw1394.h>
#include "../src/csr1212.h"

/* ************************************************************************* */

const char not_compatible[] = 
    "This libraw1394 does not work with your version of Linux. You need a\n"
    "different version that matches your kernel (see kernel help text for\n"
    "the raw1394 option to find out which is the correct version).\n";

const char not_loaded[] = 
    "This probably means that you don't have raw1394 support in the kernel\n"
    "or that you haven't loaded the raw1394 module.\n";
    
/* ************************************************************************* */

#define csr1212_for_each_dentry(_kv, _dir, _pos)                        \
    for ((_pos) = (_dir)->value.directory.dentries_head,                \
	 (_kv) = ((_pos) ? (_pos)->kv : NULL);                          \
	 (_kv) && (_pos);                                               \
	 (_kv)->associate ? (_kv) = (_kv)->associate :                  \
	 ((_pos) = (_pos)->next, (_kv) = ((_pos) ? (_pos)->kv : NULL)))
	 
/* ************************************************************************* */

static void _csr1212_dump_kv(struct csr1212_keyval *kv, int level, int pos)
{
	/* Quick hack to get a visual dump of the kv tree. */
	static const char spc[] = "                                                                                                    ";
	struct csr1212_keyval *kv2;
	struct csr1212_dentry *dentry;
	int i, spclen;

	if (level > 32)
		level = 32;

	spclen = strlen(spc) - 4 * level;

	switch (kv->key.type) {
	case CSR1212_KV_TYPE_IMMEDIATE:
		printf("%04x:%s IMMEDIATE:  key = %02x   value = %06x\n",
		       pos,
		       &spc[spclen],
		       kv->key.id,
		       kv->value.immediate);
		break;

	case CSR1212_KV_TYPE_CSR_OFFSET:
		printf("%04x:%s CSR OFFSET: key = %02x   value = %06x\n",
		       pos,
		       &spc[spclen],
		       kv->key.id,
		       kv->value.csr_offset);
		break;

	case CSR1212_KV_TYPE_LEAF:
		printf("%04x:%s LEAF:       key = %02x   offset = %08x\n",
			pos,
			&spc[spclen],
			kv->key.id,
			kv->offset);    
		
		if (kv->key.id == 0x01) { // Descriptor leaf
			u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[0]);
			if (d == 0x00000000) {
				// Textual Descriptor
				d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[1]);
				if (d == 0x00000000) {
					// Fixed one-byte minimal-ASCII characters 
					printf("%04x:%s Textual Descriptor: ",
						pos,
						&spc[spclen - 4]);
					for (i = 2; i < (kv->value.leaf.len); i++) {
						u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
						char *c = (char*)&kv->value.leaf.data[i];
						printf("%c%c%c%c", 
							(c[0] ? (isprint(c[0]) ? c[0] :'.'):' '),
							(c[0] ? (isprint(c[1]) ? c[1] :'.'):' '),
							(c[0] ? (isprint(c[2]) ? c[2] :'.'):' '),
							(c[0] ? (isprint(c[3]) ? c[3] :'.'):' '));
					}
					printf("\n");
					break;
				}
			} else if (d == 0x01000000) {
				// Icon Descriptor 
			}
		} else if (kv->key.id == 0x19) { // Keyword leaf
			printf("%04x:%s Keyword leaf: ", pos,
				&spc[spclen - 4]);
			
			for (i = 0; i < (kv->value.leaf.len); i++) {
				u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
				char *c = (char*)&kv->value.leaf.data[i];
				printf("%c%c%c%c", 
					(c[0] ? (isprint(c[0]) ? c[0] :'.'):' '),
					(c[1] ? (isprint(c[1]) ? c[1] :'.'):' '),
					(c[2] ? (isprint(c[2]) ? c[2] :'.'):' '),
					(c[3] ? (isprint(c[3]) ? c[3] :'.'):' '));
			}
			printf("\n");
			break;
		} 
		
		// All other leaf types
		printf("%04x:%s len = %04x  (%d bytes)\n",
			kv->offset,
			&spc[spclen - 4],
			kv->value.leaf.len, kv->value.leaf.len * sizeof(quadlet_t));
		for (i = 0; i < (kv->value.leaf.len); i++) {
			u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
			char *c = (char*)&kv->value.leaf.data[i];
			printf("%04x:%s data = %08x  %c%c%c%c\n",
				kv->offset + sizeof(quadlet_t) * (i + 1),
				&spc[spclen - 4],
				d,
				isprint(c[0]) ? c[0] : '.',
				isprint(c[1]) ? c[1] : '.',
				isprint(c[2]) ? c[2] : '.',
				isprint(c[3]) ? c[3] : '.');
		}
		break;

	case CSR1212_KV_TYPE_DIRECTORY:
		printf("%04x:%s DIRECTORY:  key = %02x   offset = %08x\n",
			pos, 
			&spc[spclen], 
			kv->key.id, 
			kv->offset);
			
		pos = kv->offset;
		printf("%04x:%s len = %04x [ ", pos,
		       &spc[spclen - 4],
		       kv->value.leaf.len);
		       
		if (kv->key.id == 0x18)
			printf("Instance Directory");
		else if (kv->key.id == 0x11)
			printf("Unit Directory");
		else if (kv->key.id == 0x1A)
			printf("Feature Directory");
		else if (kv->key.id == 0x03)
			printf("Vendor Directory");
		else 
			printf("");
		
		printf(" ]\n");

		csr1212_for_each_dentry(kv2, kv, dentry) {
			pos += 4;
			_csr1212_dump_kv(kv2, level + 1, pos);	
		}
		break;
	}
}

/* ************************************************************************* */

inline int csr1212_dump_kv_tree(struct csr1212_keyval *kv)
{
    if (!kv) 
	return -EINVAL;
	
    _csr1212_dump_kv(kv, 0, 0);    
    
    return 0;
}

/* ************************************************************************* */

#define quads_to_bytes(_q) ((_q) * sizeof(u_int32_t))
#define bytes_to_quads(_b) (((_b) + sizeof(u_int32_t) - 1) / sizeof(u_int32_t))

void csr1212_dump_cache(struct csr1212_csr_rom_cache *cache)
{
	int i;
	
	fprintf(stdout, "Cache dump: length = %d [0x%02x], size = %d [0x%02x]\n", 
		cache->len, cache->len, cache->size, cache->size);
	for (i = 0; i < bytes_to_quads(cache->len); i++) {
		uint32_t d = CSR1212_BE32_TO_CPU(cache->data[i]);
		char *c = (char *)&d;
		fprintf(stdout, " %04x:  %08x  %c%c%c%c\n", i*4, d, 
			isprint(c[3]) ? c[3] : '.',
			isprint(c[2]) ? c[2] : '.',
			isprint(c[1]) ? c[1] : '.',
			isprint(c[0]) ? c[0] : '.');
	}
}

/* ************************************************************************* */

/**
 * csr1212_new_unit_directory()
 *
 * Convenience function for creating a unit directory with 
 * the manditory entries.  Optional descriptor strings will be
 * created if parameters is non-NULL values.
 * 
 * @Param specID - Specifier ID value
 * @Param specID_desc_str - Descriptor String for the Specifier ID (optional)
 * @Param version - Version value
 * @Param version_desc_str - Descriptor String for the Version (optional)
 * 
 * @Returns pointer to keyval structure on success,
 *     else NULL on failure.
 */
struct csr1212_keyval *csr1212_new_unit_directory(
	uint32_t specID, const char *specID_desc_str,
	uint32_t version, const char *version_desc_str)
{
	struct csr1212_keyval *unit_kv, *kv1, *kv2;
	int ret;
	
	unit_kv = csr1212_new_directory(CSR1212_KV_ID_UNIT);
	if (unit_kv == NULL)
		return NULL;
	
	/* Manditory entry: Specifier ID */
	kv1 = csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, specID);
	if (kv1 == NULL)
		goto fail;
	
	ret = csr1212_attach_keyval_to_directory(unit_kv, kv1);
	if (ret != CSR1212_SUCCESS) {
		csr1212_release_keyval(kv1);
		goto fail;
	}
	
	if (specID_desc_str) {
		kv2 = csr1212_new_string_descriptor_leaf(specID_desc_str);
		if (kv2 == NULL)
			goto fail;
		
		ret = csr1212_associate_keyval(kv1, kv2);
		if (ret != CSR1212_SUCCESS) {
			csr1212_release_keyval(kv2);
			goto fail;
		}
	}
	
	/* Manditory entry: Version */
	kv1 = csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, version);
	if (kv1 == NULL)
		goto fail;
	
	ret = csr1212_attach_keyval_to_directory(unit_kv, kv1);
	if (ret != CSR1212_SUCCESS) {
		csr1212_release_keyval(kv1);
		goto fail;
	}
	
	if (version_desc_str) {
		kv2 = csr1212_new_string_descriptor_leaf(version_desc_str);
		if (kv2 == NULL)
			goto fail;
		
		ret = csr1212_associate_keyval(kv1, kv2);
		if (ret != CSR1212_SUCCESS) {
			csr1212_release_keyval(kv2);
			goto fail;
		}
	}
	
	return unit_kv; /* success */
	
fail:
	csr1212_release_keyval(unit_kv);
	return NULL;
}

/* ************************************************************************* */
/**
 * raw1394_add_config_rom()
 *
 * Add a list of items to the configuration ROM. Top-level items is attached 
 * to the Root directory of the configuration ROM.  The function returns a 
 * key that is used to delete the items from the configuration ROM.
 *
 * @handle: libraw1394 handle
 * @kv_items: CSR1212 keyval items to be added to the ConfigROM.
 *
 * @Returns: (x >= 0) - a key to be used to remove the items
 *           (x < 0) - failure
 */
int raw1394_add_config_rom(raw1394handle_t handle, struct csr1212_keyval *kv_items)
{
	struct csr1212_keyval *root_dir, *kv;
	struct csr1212_csr_rom_cache *cache; 
	int size, ret = 0;

	//assert(handle && (handle->magic == RAW1394_HANDLE_MAGIC));

	csr1212_dump_kv_tree(kv_items);
	
	if (!kv_items)
		return -CSR1212_EINVAL;

	root_dir = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
	if (root_dir == NULL)
		return -CSR1212_ENOMEM;
	
	for (kv = kv_items; kv; kv = kv->next) {
		ret = csr1212_attach_keyval_to_directory(root_dir, kv);
		if (ret != CSR1212_SUCCESS)
			goto exit;
	}

	size = csr1212_generate_layout_order(root_dir);
	if (size == 0) {
		ret = -CSR1212_EINVAL;
		goto exit;
	}

	cache = csr1212_rom_cache_malloc(0, size);
	if (cache == NULL) {
		ret = -CSR1212_ENOMEM;
		goto exit;
	}

	kv = csr1212_generate_positions(cache, root_dir, 0);
	if (kv != NULL) {
		/* Cache region was to small to fit all kv objects. 
		 * Since we allocated just enough memory to fit 
		 * everything, this should not be possible. */
		ret = -CSR1212_EIO;
	} else {
		int user_rom_index = ~0;
		
		csr1212_fill_cache(cache);

		csr1212_dump_kv_tree(root_dir);
		//ret = 0; user_rom_index = 0; csr1212_dump_cache(cache);
		ret = raw1394_modify_config_rom(handle, cache->data, cache->len, &user_rom_index);
		if (ret >= 0)
			ret = user_rom_index; /* success */
	}
	
	CSR1212_FREE(cache);
exit:
	/* We don't want to release all the kv entries, so detach 
	 * them from the root before we release the root dir. */
	for (kv = kv_items; kv; kv = kv->next) 
		csr1212_detach_keyval_from_directory(root_dir, kv);
	
	csr1212_release_keyval(root_dir);
	return ret;
}

/* ************************************************************************* */
/**
 * raw1394_remove_config_rom()
 *
 * @handle: libraw1394 handle
 * @key: key to the ConfigROM entries to remove
 * 
 * Returns: negative values indicate an error, zero on success.
 */
int raw1394_remove_config_rom(raw1394handle_t handle, int key)
{
	//assert(handle && (handle->magic == RAW1394_HANDLE_MAGIC));
	
	if (key < 0)
		return -CSR1212_EINVAL;
		
	return raw1394_modify_config_rom(handle, NULL, 0, &key);
}

/* ************************************************************************* */

static int loop_active;
static raw1394handle_t loop_handle;

void sig_handler(int sig)
{
	loop_active = 0;
	raw1394_wake_up(loop_handle);

	if (sig == SIGINT)
	    signal(SIGINT, SIG_DFL);
}

/* ************************************************************************* */

const char *keywords[] = { "ONE", "TWO", "THREE", "FOUR" };

/* ************************************************************************* */

void test2(raw1394handle_t handle)
{
	struct csr1212_keyval *kv;
	int ret, key;

	/* Create an instance directory */	
	kv = csr1212_new_directory(CSR1212_KV_ID_INSTANCE);	
	if (kv == NULL) {
		fprintf(stderr, "Failed to create  directory\n");
		return;
	}
	
	/* Add a Model ID immediate */
	csr1212_attach_keyval_to_directory(kv, 
		csr1212_new_immediate(CSR1212_KV_ID_MODEL, 0x0BEEF0));
	
	/* Add a Unit directory */
	csr1212_attach_keyval_to_directory(kv, 
		csr1212_new_unit_directory(0x11522, "TOASTER", 0x000001, "Ver. 0.1"));
		
	/* Add a Keyword leaf */
	csr1212_attach_keyval_to_directory(kv, 
		csr1212_new_keyword_leaf((sizeof(keywords)/sizeof(*keywords)), keywords));

	/* Modify the system's configuration ROM */
	key = raw1394_add_config_rom(handle, kv);
	if (key < 0) {
		fprintf(stderr, "Failed to add directory to the Config ROM [%d, %s]\n", 
			key, strerror(abs(key)));
		return;
	} 
	
	fprintf(stdout, "Success raw1394_add_config_rom() [key = %d]\n", key);
	
	/* The keyval entries can be now be released. The key will be 
	 * used to remove the items from the configuration ROM.  */
	csr1212_release_keyval(kv);
		
	/* ------------------------------------------------------------------ */
	
	fprintf(stdout, "Waiting for a SIGUSR1 signal before continuing ...\n");
	fflush(stdout);
	fflush(stderr);
		
	loop_handle = handle;
	loop_active = 1;
	signal(SIGUSR1, sig_handler);
	signal(SIGINT, sig_handler);
	
	do {
		raw1394_loop_iterate(handle);
	} while(loop_active);
	
	signal(SIGINT, SIG_DFL);
	signal(SIGUSR1, SIG_DFL);

	/* ------------------------------------------------------------------ */
		
	/* Remove the items from the system's configuration ROM */
	ret = raw1394_remove_config_rom(handle, key);
	if (ret < 0) {
		fprintf(stderr, "Failed to remove directory from the Config ROM [%d, %s]\n", 
			ret, strerror(abs(ret)));
	}
}

/* ************************************************************************* */

int main(int argc, char *argv)
{
	raw1394handle_t handle;
	
	printf("Configuration ROM Tester, compiled on %s %s\n", __DATE__, __TIME__);

	handle = raw1394_new_handle_on_port(0);
	if (handle == NULL) {
		if (!errno) {
			fprintf(stderr, not_compatible);
		} else {
			perror("couldn't get handle");
			fprintf(stderr, not_loaded);
		}
		exit(EXIT_FAILURE);
	}
	

	test2(handle);
	
	
	raw1394_destroy_handle(handle);   
	exit(EXIT_SUCCESS);
}

/* ************************************************************************* */
/* end of file */

--Boundary-00=_aoVuBX3wg1GqhSp--



