Subject: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1064340728.6656.94.camel@stevek.acms.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-hce4rtJrwArPdpXjVkX8"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 23 11:13:13 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-hce4rtJrwArPdpXjVkX8
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Here's a second try at integrating csr1212 with libraw1394.  This time,
I've left the old API in there with some minor modifications that should
be compatible.

First, a big fat warning about combining the old ConfigROM update API
with the new API.  In short, don't do it.  Loading/unloading eth1394,
starting/stopping a program that uses the new API while a program that
has changed the ConfigROM with the old API is still running, will cause
the ConfigROM to lose the changes from the program running with the old
API.  Also, if multiple programs that use the old API are run
simultaneously, then the first one to exit will also cause the ConfigROM
to revert to match what is stored in the internal keyval tree.

That last "gotcha" is a side effect of a safety net I put in place where
the ConfigROM will be restored to match its internal csr1212_keyval tree
structure should the user space application that uses the old API exit
for any reason.

The raw1394.patch file applies only to branches/config-rom-2.4.

Below is a more detailed list of changes:
Kernel side:
raw1394.c:
- Modified get_config_rom() to copy the ConfigROM image directly from
the image cache and return the ConfigROM generation number as the
rom_version.
- Modified update_config_rom() to set a flag indicating that the
generated ConfigROM image has been overwritten.
- Added a new function modify_config_rom() which includes all the
functionality to implement the new ConfigROM manipulation API.
- Modified state_connected() to handle a new request type:
RAW1394_REQ_MODIFY_ROM for the new ConfigROM API.
- Modified raw1394_release() to remove any csr1212 sub-trees from the
ConfigROM and rebuild the ConfigROM image.

raw1394.h:
- Added define for new request type RAW1394_REQ_MODIFY_ROM.

csr.c:
- Modified the contents of hpsb_update_config_rom() to simply overwrite
the ConfigROM image in the CSR data cache.
- Removed the function hpsb_get_config_rom() as it is no longer used.

ieee_core.c:
- Removed the export symbol line for hpsb_get_config_rom().

libraw1394:
src/raw1394.h:
- Added prototype for raw1394_modify_config_rom() with usage
documentation.
- Added helper macros for creating new and deleting sub-trees that use
raw1394_modify_config_rom().
- Added comments about the old API routines.
- Renamed rom_version parameter to rom_generation in
raw1394_update_config_rom() and raw1394_get_config_rom() to reflect the
true nature of the parameter.

src/main.c:
- Added new function raw1394_modify_config_rom() that implements the new
ConfigROM manipulation API.
- Renamed rom_version parameter to rom_generation in
raw1394_update_config_rom() and raw1394_get_config_rom() to reflect the
true nature of the parameter.

src/Makefile.am:
- Added an entry to build csr1212.c.

src/kernel-raw1394.h:
- Added define for new request type RAW1394_REQ_MODIFY_ROM.


All that's really need to complete this is csr1212.[ch] from the kernel
svn repository

Thanks,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com

--=-hce4rtJrwArPdpXjVkX8
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=raw1394.patch
Content-Type: text/x-patch; name=raw1394.patch; charset=

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1063)
+++ ieee1394_core.c	(working copy)
@@ -1324,7 +1324,6 @@
 
 /** csr.c **/
 EXPORT_SYMBOL(hpsb_update_config_rom);
-EXPORT_SYMBOL(hpsb_get_config_rom);
 
 /** dma.c **/
 EXPORT_SYMBOL(dma_prog_region_init);
Index: raw1394.c
===================================================================
--- raw1394.c	(revision 1063)
+++ raw1394.c	(working copy)
@@ -41,6 +41,7 @@
 #include <asm/atomic.h>
 #include <linux/devfs_fs_kernel.h>
 
+#include "csr1212.h"
 #include "ieee1394.h"
 #include "ieee1394_types.h"
 #include "ieee1394_core.h"
@@ -1842,27 +1843,18 @@
 
 static int get_config_rom(struct file_info *fi, struct pending_request *req)
 {
-        size_t return_size;
-        unsigned char rom_version;
         int ret=sizeof(struct raw1394_request);
-        quadlet_t *data = kmalloc(req->req.length, SLAB_KERNEL);
-        int status;
-        if (!data) return -ENOMEM;
-        status = hpsb_get_config_rom(fi->host, data, 
-                req->req.length, &return_size, &rom_version);
-        if (copy_to_user(int2ptr(req->req.recvb), data, 
+        int gen = (be32_to_cpu(fi->host->csr.rom->cache_head->data[2]) >> 4) & 0xf;
+
+        if (copy_to_user(int2ptr(req->req.recvb), fi->host->csr.rom->cache_head->data, 
                 req->req.length))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.tag), &return_size, 
-                sizeof(return_size)))
+        if (copy_to_user(int2ptr(req->req.tag), &fi->host->csr.rom->cache_head->size, 
+                sizeof(fi->host->csr.rom->cache_head->size)))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.address), &rom_version, 
-                sizeof(rom_version)))
+        if (copy_to_user(int2ptr(req->req.address), &gen,
+                sizeof(fi->host->csr.generation)))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.sendb), &status, 
-                sizeof(status)))
-                ret = -EFAULT;
-        kfree(data);
         if (ret >= 0) {
                 free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
         }
@@ -1888,10 +1880,122 @@
         kfree(data);
         if (ret >= 0) {
                 free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
+                fi->cfgrom_upd = 1;
         }
         return ret;
 }
 
+
+static int modify_config_rom(struct file_info *fi, struct pending_request *req)
+{
+	struct csr1212_keyval *kv;
+	struct csr1212_csr_rom_cache *cache;
+	struct csr1212_dentry *dentry;
+	int dr;
+        int ret = 0;
+
+	if (req->req.misc == 0) {
+		if (req->req.length == 0) return -EINVAL;
+
+		/* Find an unused slot */
+		for (dr = 0; dr < RAW1394_MAX_USER_CSR_DIRS && fi->csr1212_dirs[dr]; dr++);
+
+		if (dr == RAW1394_MAX_USER_CSR_DIRS) return -ENOMEM;
+
+		fi->csr1212_dirs[dr] = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
+		if (!fi->csr1212_dirs[dr]) return -ENOMEM;
+	} else {
+		dr = req->req.misc - 1;
+		if (!fi->csr1212_dirs[dr]) return -EINVAL;
+
+		/* Delete old stuff */
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+		     dentry; dentry = dentry->next) {
+			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv, dentry->kv);
+		}
+
+		if (req->req.length == 0) {
+			csr1212_release_keyval(fi->csr1212_dirs[dr]);
+			fi->csr1212_dirs[dr] = NULL;
+
+			hpsb_update_config_rom_image(fi->host);
+			free_pending_request(req);
+			return sizeof(struct raw1394_request);
+		}
+
+	}
+
+	cache = csr1212_rom_cache_malloc(0, req->req.length);
+	if (!cache) {
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		return -ENOMEM;
+	}
+
+	cache->filled_head = kmalloc(sizeof(struct csr1212_cache_region), GFP_KERNEL);
+	if (!cache->filled_head) {
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		CSR1212_FREE(cache);
+		return -ENOMEM;
+	}
+	cache->filled_tail = cache->filled_head;
+
+	if (copy_from_user(cache->data, int2ptr(req->req.sendb),
+			   req->req.length)) {
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		CSR1212_FREE(cache);
+		ret= -EFAULT;
+	} else {
+		cache->len = req->req.length;
+		cache->filled_head->offset_start = 0;
+		cache->filled_head->offset_end = cache->size -1;
+
+		cache->layout_head = cache->layout_tail = fi->csr1212_dirs[dr];
+
+		ret = CSR1212_SUCCESS;
+		/* parse all the items */
+		for (kv = cache->layout_head; ret == CSR1212_SUCCESS && kv;
+		     kv = kv->next) {
+			ret = csr1212_parse_keyval(kv, cache);
+		}
+
+		/* attach top level items to the root directory */
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+		     ret == CSR1212_SUCCESS && dentry; dentry = dentry->next) {
+			ret = csr1212_attach_keyval_to_directory(fi->host->csr.rom->root_kv, dentry->kv);
+		}
+
+		if (ret == CSR1212_SUCCESS) {
+			ret = hpsb_update_config_rom_image(fi->host);
+
+			if (ret == 0) {
+				ret = dr + 1;
+			}
+
+			if (ret > 0 && copy_to_user(int2ptr(req->req.recvb), 
+						    &ret, sizeof(ret)))
+				ret = -ENOMEM;
+		}
+	}
+	kfree(cache->filled_head);
+	kfree(cache);
+
+        if (ret > 0) {
+                free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
+		return sizeof(struct raw1394_request);
+        } else {
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+		     dentry; dentry = dentry->next) {
+			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv, dentry->kv);
+		}
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		return ret;
+	}
+}
+
 static int state_connected(struct file_info *fi, struct pending_request *req)
 {
         int node = req->req.address >> 48;
@@ -1944,6 +2048,9 @@
 
         case RAW1394_REQ_UPDATE_ROM:
                 return update_config_rom(fi, req);
+
+        case RAW1394_REQ_MODIFY_ROM:
+                return modify_config_rom(fi, req);
         }
 
         if (req->req.generation != get_hpsb_generation(fi->host)) {
@@ -2398,6 +2505,7 @@
         struct file_info *fi_hlp = NULL;
         struct arm_addr  *arm_addr = NULL;
         int another_host;
+	int csr_mod = 0;
 
 	if (fi->iso_state != RAW1394_ISO_INACTIVE)
 		raw1394_iso_shutdown(fi);
@@ -2485,6 +2593,22 @@
                 if (!done) down_interruptible(&fi->complete_sem);
         }
 
+	/* Remove any sub-trees left by user space programs */
+	for (i = 0; i < RAW1394_MAX_USER_CSR_DIRS; i++) {
+		struct csr1212_dentry *dentry;
+		if (!fi->csr1212_dirs[i]) continue;
+		for (dentry = fi->csr1212_dirs[i]->value.directory.dentries_head;
+		     dentry; dentry = dentry->next) {
+			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv, dentry->kv);
+		}
+		csr1212_release_keyval(fi->csr1212_dirs[i]);
+		fi->csr1212_dirs[i] = NULL;
+		csr_mod = 1;
+	}
+
+	if ((csr_mod || fi->cfgrom_upd) && hpsb_update_config_rom_image(fi->host) < 0)
+		HPSB_ERR("Failed to generate Configuration ROM image for host %d", fi->host->id);
+
         if (fi->state == connected) {
                 spin_lock_irq(&host_info_lock);
                 list_del(&fi->list);
Index: raw1394.h
===================================================================
--- raw1394.h	(revision 1063)
+++ raw1394.h	(working copy)
@@ -27,6 +27,7 @@
 #define RAW1394_REQ_GET_ROM         203
 #define RAW1394_REQ_UPDATE_ROM      204
 #define RAW1394_REQ_ECHO            205
+#define RAW1394_REQ_MODIFY_ROM      206
 
 #define RAW1394_REQ_ARM_REGISTER    300
 #define RAW1394_REQ_ARM_UNREGISTER  301
Index: raw1394-private.h
===================================================================
--- raw1394-private.h	(revision 1063)
+++ raw1394-private.h	(working copy)
@@ -7,6 +7,8 @@
 #define RAW1394_DEVICE_MAJOR      171
 #define RAW1394_DEVICE_NAME       "raw1394"
 
+#define RAW1394_MAX_USER_CSR_DIRS	255
+
 struct iso_block_store {
         atomic_t refcount;
         size_t data_size;
@@ -45,6 +47,12 @@
 	/* new rawiso API */
 	enum raw1394_iso_state iso_state;
 	struct hpsb_iso *iso_handle;
+
+	/* User space's CSR1212 dynamic ConfigROM directories */
+	struct csr1212_keyval *csr1212_dirs[RAW1394_MAX_USER_CSR_DIRS];
+
+	/* Legacy ConfigROM update flag */
+	u8 cfgrom_upd;
 };
 
 struct arm_addr {
Index: csr.c
===================================================================
--- csr.c	(revision 1063)
+++ csr.c	(working copy)
@@ -218,54 +218,34 @@
 int hpsb_update_config_rom(struct hpsb_host *host, const quadlet_t *new_rom, 
 	size_t size, unsigned char rom_version)
 {
-/* Hack this out for the moment until a new mechanism for getting new
- * ConfigROM entries from userspace is in place.  This won't work any more
- * anyway. */
-#if 0
 	unsigned long flags;
 	int ret;
 
+	HPSB_NOTICE("hpsb_update_config_rom() is deprecated");
+
         spin_lock_irqsave(&host->csr.lock, flags); 
-        if (rom_version != host->csr.rom_version)
+        if (rom_version != ((be32_to_cpu(host->csr.rom->cache_head->data[2]) >> 4) & 0xf))
                  ret = -1;
-        else if (size > (CSR_CONFIG_ROM_SIZE << 2))
+        else if (size > host->csr.rom->cache_head->size)
                  ret = -2;
         else {
-                 memcpy(host->csr.rom,new_rom,size);
-                 host->csr.rom_size=size;
-                 host->csr.rom_version++;
-                 ret=0;
+		/* Just overwrite the generated ConfigROM image with new data,
+		 * it can be regenerated later. */
+		memcpy(host->csr.rom->cache_head->data, new_rom, size);
+		host->csr.rom->cache_head->len = size);
+
+		/* Increment the generation number to keep some sort of sync
+		 * with the newer ConfigROM manipulation method. */
+		host->csr.generation++;
+		if (host->csr.generation > 0xf || host->csr.generation < 2)
+			host->csr.generation = 2;
+		ret=0;
         }
         spin_unlock_irqrestore(&host->csr.lock, flags);
         return ret;
-#endif
-	return -3;
 }
 
-int hpsb_get_config_rom(struct hpsb_host *host, quadlet_t *buffer, 
-	size_t buffersize, size_t *rom_size, unsigned char *rom_version)
-{
-/* Hack this out for the moment until a new mechanism for getting new
- * ConfigROM entries from userspace is in place.  This won't work any more
- * anyway. */
-#if 0
-	unsigned long flags;
-	int ret;
 
-        spin_lock_irqsave(&host->csr.lock, flags); 
-        *rom_version=host->csr.rom_version;
-        *rom_size=host->csr.rom_size;
-        if (buffersize < host->csr.rom_size)
-                 ret = -1;
-        else {
-                 memcpy(buffer,host->csr.rom,host->csr.rom_size);
-                 ret=0;
-        }
-        spin_unlock_irqrestore(&host->csr.lock, flags);
-        return ret;
-#endif
-	return -3;
-}
 
 /* Read topology / speed maps and configuration ROM */
 static int read_maps(struct hpsb_host *host, int nodeid, quadlet_t *buffer,

--=-hce4rtJrwArPdpXjVkX8
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=libraw1394.patch
Content-Type: text/x-patch; name=libraw1394.patch; charset=

Index: src/raw1394.h
===================================================================
--- src/raw1394.h	(revision 129)
+++ src/raw1394.h	(working copy)
@@ -484,26 +484,76 @@
 const char *raw1394_get_libversion(void);
 
 
-/* updates the configuration rom of a host. rom_version must be the current
- * version, otherwise it will fail with return value -1. 
+/*
+ * The following routines are for adding, removing, and updating the
+ * Configuration ROM using the CSR1212 data structures.  Note that modifying the
+ * ConfigROM with raw1394_mopdify_config_rom() or the macros that use it will
+ * cause a bus reset approximately 1 second after being called.
+ */
+struct csr1212_keyval;
+/*
+ * ReplaceConfigROM
+ *
+ * kv_list .......... List of struct csr1212_keyval pointers to be added to
+ *                    added to the root directory of the ConfigROM of the
+ *                    currently selected port.
+ *
+ * kv_cnt ........... Number of struct csr1212_keyval pointers in kv_list.
+ *
+ * configrom_dir_id . Identifier number of the set of csr1212_keyvals to be
+ *                    replaced.  If configrom_dir_id is 0, then the
+ *                    csr1212_keyvals in kv_list will be added to the
+ *                    ConfigROM.  If kv_list is NULL and configrom_dir_id is
+ *                    not 0, the identified set of csr1212_keyvals will be
+ *                    removed from the ConfigROM.
+ * returnvalue:       > 0 ... ConfigROM dirctory identifier of the set of
+ *                            csr1212_keyvals that were added, updated, or
+ *                            removed.
+ *                    < 0 ... error
+ */
+
+int raw1394_modify_config_rom(raw1394handle_t handle, struct csr1212_keyval
+        **kv_list, unsigned int kv_cnt, unsigned char configrom_dir_id);
+
+/* The following macros are conveniences for adding and removing csr1212_keyval
+ * sets. */
+#define raw1394_new_config_rom(handle, kv_list, kv_cnt) \
+	raw1394_modify_config_rom(handle, kv_list, kv_cnt, 0)
+
+#define raw1394_delete_config_rom(handle, configrom_dir_id) \
+	raw1394_modify_config_rom(handle, NULL, 0, configrom_dir_id)
+
+
+/*
+ * The following 2 ConfigROM manipulation functions are deprecated and should
+ * not be used for new designs.  Their functionality may be removed at a future
+ * date.  Also note that they are not fully compatible with the new ConfigROM
+ * manipulation routines above.  The user must ensure that if the following
+ * routines are used to modify the ConfigROM, then no other program should be
+ * run that uses the routines above, nor should the user insert or remove any
+ * kernel modules that modify the ConfigROM.
+ */
+
+/* updates the configuration rom of a host. rom_generation must be the current
+ * generation of the ConfigROM, otherwise it will fail with return value -1. 
  * Return value -2 indicates that the new rom version is too big.
  * Return value 0 indicates success
 */
 
 int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
-        *new_rom, size_t size, unsigned char rom_version);
+        *new_rom, size_t size, unsigned char rom_generation);
 
 
 /* reads the current version of the configuration rom of a host. 
  * buffersize is the size of the buffer, rom_size
- * returns the size of the current rom image.. rom_version is the
- * version number of the fetched rom.
+ * returns the size of the current rom image.. rom_generation is the
+ * version generation of the fetched rom.
  * return value -1 indicates, that the buffer was too small, 
  * 0 indicates success.
  */
 
 int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
-        size_t buffersize, size_t *rom_size, unsigned char *rom_version);
+        size_t buffersize, size_t *rom_size, unsigned char *rom_generation);
 
 #ifdef __cplusplus
 }
Index: src/main.c
===================================================================
--- src/main.c	(revision 129)
+++ src/main.c	(working copy)
@@ -28,6 +28,7 @@
 #include <fcntl.h>
 #include <unistd.h>
 
+#include "csr1212.h"
 #include "raw1394.h"
 #include "kernel-raw1394.h"
 #include "raw1394_private.h"
@@ -474,8 +475,74 @@
         return 0; /* success */
 }
 
+int raw1394_modify_config_rom(raw1394handle_t handle, struct csr1212_keyval
+        **kv_list, unsigned int kv_cnt, unsigned char configrom_dir_id)
+{
+	struct raw1394_request req;
+	int status = 0;
+	size_t csr_tree_size;
+	struct csr1212_keyval *dummydir;
+	struct csr1212_csr_rom_cache *cache;
+	unsigned int i;
+	int r = CSR1212_SUCCESS;
+	void *buf;
+	int buf_len;
+
+	if (!kv_list && kv_cnt != 0)
+		return -EINVAL;
+
+	if (kv_cnt > 0) {
+		dummydir = csr1212_new_directory(CSR1212_KV_ID_VENDOR);
+		if (!dummydir)
+			return -ENOMEM;
+
+		for (i = 0; r == CSR1212_SUCCESS && i < kv_cnt; i++)
+			r = csr1212_attach_keyval_to_directory(dummydir, kv_list[i]);
+
+		if (r != CSR1212_SUCCESS) {
+			csr1212_release_keyval(dummydir);
+			return -r;
+		}
+
+		csr_tree_size = csr1212_generate_layout_order(dummydir);
+		cache = csr1212_rom_cache_malloc(0, csr_tree_size);
+		if (!cache) {
+			for (i = 0; i > kv_cnt; i++)
+			csr1212_release_keyval(dummydir);
+			return -ENOMEM;
+		}
+
+		csr1212_generate_positions(cache, dummydir, 0);
+		csr1212_fill_cache(cache);
+
+		csr1212_release_keyval(dummydir);
+		buf = cache->data;
+		buf_len = cache->len;
+	} else {
+		buf = NULL;
+		buf_len = 0;
+	}
+
+	CLEAR_REQ(&req);
+
+	req.type = RAW1394_REQ_MODIFY_ROM;
+	req.sendb = (unsigned long) buf;
+	req.length = buf_len;
+	req.misc = configrom_dir_id;
+	req.recvb = (unsigned long) &status;
+
+	if (write(handle->fd, &req, sizeof(req)) < 0) return -8;
+
+	if (kv_cnt > 0) {
+		CSR1212_FREE(cache);
+	}
+
+	return status;
+}
+
+
 int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
-        *new_rom, size_t size, unsigned char rom_version)
+        *new_rom, size_t size, unsigned char rom_generation)
 {
         struct raw1394_request req;
         int status;
@@ -485,7 +552,7 @@
         req.type = RAW1394_REQ_UPDATE_ROM;
         req.sendb = (unsigned long) new_rom;
         req.length = size;
-        req.misc = rom_version;
+        req.misc = rom_generation;
         req.recvb = (unsigned long) &status;
 
         if (write(handle->fd, &req, sizeof(req)) < 0) return -8;
@@ -494,10 +561,9 @@
 }
 
 int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
-        size_t buffersize, size_t *rom_size, unsigned char *rom_version)
+        size_t buffersize, size_t *rom_size, unsigned char *rom_generation)
 {
         struct raw1394_request req;
-        int status;
 
         CLEAR_REQ(&req);
 
@@ -505,10 +571,9 @@
         req.recvb = (unsigned long) buffer;
         req.length = buffersize;
         req.tag = (unsigned long) rom_size;
-        req.address = (unsigned long) rom_version;
-        req.sendb = (unsigned long) &status;
+        req.address = (unsigned long) rom_generation;
 
         if (write(handle->fd, &req, sizeof(req)) < 0) return -8;
 
-        return status;
+        return 0;
 }
Index: src/Makefile.am
===================================================================
--- src/Makefile.am	(revision 129)
+++ src/Makefile.am	(working copy)
@@ -14,8 +14,9 @@
 	fcp.c             \
 	arm.c             \
 	version.c         \
+	csr1212.c         \
 	kernel-raw1394.h  \
 	raw1394_private.h
 
 # headers to be installed
-pkginclude_HEADERS = raw1394.h csr.h ieee1394.h
+pkginclude_HEADERS = raw1394.h csr.h ieee1394.h csr1212.h
Index: src/kernel-raw1394.h
===================================================================
--- src/kernel-raw1394.h	(revision 129)
+++ src/kernel-raw1394.h	(working copy)
@@ -26,6 +26,7 @@
 #define RAW1394_REQ_GET_ROM         203
 #define RAW1394_REQ_UPDATE_ROM      204
 #define RAW1394_REQ_ECHO            205
+#define RAW1394_REQ_MODIFY_ROM      206
 
 #define RAW1394_REQ_ARM_REGISTER    300
 #define RAW1394_REQ_ARM_UNREGISTER  301

--=-hce4rtJrwArPdpXjVkX8--




