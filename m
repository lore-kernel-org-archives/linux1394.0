Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F89B84B.9070606@ict.tuwien.ac.at>
References: <1064340728.6656.94.camel@stevek.acms.com>
	 <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
	 <3F89B84B.9070606@ict.tuwien.ac.at>
Message-Id: <1066322810.9964.4431.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-RycMUpUoQF68lsUC5HeB"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 21:28:13 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-RycMUpUoQF68lsUC5HeB
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

I've attached patches that fix the problems you noted below.  I'm not
requesting that they be committed yet as there are still a couple points
of discussion that I'm hoping others will voice their opinion on.

On Sun, 2003-10-12 at 13:23, Manfred Weihs wrote:
> I found a small bug in csr.c (see the attached patch to fix it). It 
> caused that the old API did not work (on ohci cards), the changes to the 
> configuration ROM were only visible locally, but not for remote nodes.

Fixed.

> 
> ohci.c: I think that in ohci_set_hw_config_rom the reg_writes in the 
> loop are a bit misleading. Parts of these registers are read-only. If 
> you pretend to overwrite all these registers, one could think, that it 
> is possible to modify the GUID. Therefore it would be cleaner to only 
> update the registers, which are writeable.

Fixed.

> 
> pcilynx.c: In the function add_card you added a some returns. This is no 
> good idea, you should rather use the FAIL macro to ensure that allocated 
> resources are freed. Especially the return in line 1962 is a problem, 
> because i2c_bit_del_bus(&i2c_adapter) would be missed.

I changed the returns to FAIL() macro calls.

> Furthermore your code will not work, if the skip_eeprom module parameter 
> flag is set.
> (The skip_eeprom flag was added, because the pcilynx specification does 
> not specify where the GUID of a device can be found. But it defines a 
> part of the serial eeprom as "user defined". It seems that all vendors 
> of pcilynx cards store config rom images in this area. And therefore the 
> code I added reads this image to initialize the bus info block of the 
> configuration rom. But if this does not work or the skip_eeprom flag is 
> set, I used the "old" behaviour and used a statically initialised bus 
> info block (with the hard coded GUID).)
> We could of course completely remove the skip_eeprom parameter (I would 
> prefer to leave it, but I do not insist on it). But the solution in your 
> branch is not good. If the flag is set, then we should use some sane 
> defaults.

I'm not too thrilled about a fixed, hard coded GUID if the skip_eeprom
parameter is used.  My preference would be a guid parameter where the
user can specify a unique GUID number to use.

> 
> hosts.c: I think, your handling of the generation field is not correct. 
> In hpsb_update_config_rom_image you create the new configuration rom and 
> then defer the bus reset in case it would result in a reuse of the 
> generation number within 60 seconds. But I think, the correct approach 
> would be to also defer the generation of the configuration rom. So if 
> there were too many updates, I think, the generation of the 
> configuration rom should be delayed for 60 seconds, but the bus reset 
> (which BTW could be a short one) should be issued immediately after the 
> modification.

Good point.  Now that I've re-read that part of the spec, it does say
that the creation of the new ConfigROM should be delayed.  I suppose
that is to prevent the case where another node issues a bus reset while
the local node has a new ConfigROM with a reused generation number that
was in use less than 60 seconds ago but hasn't issued a bus reset
itself.

> 
> The new API looks fine. We already had a discussion about some issues of 
> this API a few weeks ago (whether it might be necessary for a program to 
> add something to an existing instance directory). I have no new comments 
> to add.

I've thought of how to make it possible for a program to add contents
and remove those contents it added to an arbitrary directory.  My
question now becomes one of policy.  Should it be permissible for any
program to add any contents to any directory?  Or should the program
that creates a given directory decide what other programs can do with it
regarding adding contents?  My personal opinion is that the creator of
an instance directory is also the authority for what gets placed in that
directory.  Regardless of my opinion, I can be swayed either way for the
implementation.  However, I would really like to hear the opinions from
other Linux 1394 developers about this.


> 
> Manfred


Thanks for your reply, its been helpful.

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com

--=-RycMUpUoQF68lsUC5HeB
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
+ *                    replaced.  If configrom_dir_id is 0xffffffff, then the
+ *                    csr1212_keyvals in kv_list will be added to the
+ *                    ConfigROM.  If kv_list is NULL and configrom_dir_id is
+ *                    not 0xffffffff, the identified set of csr1212_keyvals
+ *                    will be removed from the ConfigROM.
+ * returnvalue:       >= 0 .. ConfigROM directory identifier of the set of
+ *                            csr1212_keyvals that were added, updated, or
+ *                            removed.
+ *                    < 0 ... error
+ */
+
+int raw1394_modify_config_rom(raw1394handle_t handle, struct csr1212_keyval
+        **kv_list, unsigned int kv_cnt, u_int32_t configrom_dir_id);
+
+/* The following macros are conveniences for adding and removing csr1212_keyval
+ * sets. */
+#define raw1394_new_config_rom(handle, kv_list, kv_cnt) \
+	raw1394_modify_config_rom(handle, kv_list, kv_cnt, ~0)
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
+        **kv_list, unsigned int kv_cnt, u_int32_t configrom_dir_id)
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

--=-RycMUpUoQF68lsUC5HeB
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=raw1394_integration.patch
Content-Type: text/x-patch; name=raw1394_integration.patch; charset=

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1073)
+++ ieee1394_core.c	(working copy)
@@ -1324,7 +1324,6 @@
 
 /** csr.c **/
 EXPORT_SYMBOL(hpsb_update_config_rom);
-EXPORT_SYMBOL(hpsb_get_config_rom);
 
 /** dma.c **/
 EXPORT_SYMBOL(dma_prog_region_init);
Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1073)
+++ ohci1394.c	(working copy)
@@ -3091,12 +3091,10 @@
 static void ohci_set_hw_config_rom(struct hpsb_host *host, quadlet_t *config_rom)
 {
 	struct ti_ohci *ohci = host->hostdata;
-	int i;
 
-	for (i = 0; i < 5; i++) {
-		reg_write(ohci, OHCI1394_ConfigROMhdr + i * 4,
-			  be32_to_cpu(config_rom[i]));
-	}
+        
+        reg_write(ohci, OHCI1394_ConfigROMhdr, be32_to_cpu(config_rom[0]));
+        reg_write(ohci, OHCI1394_BusOptions, be32_to_cpu(config_rom[2]));
 
 	memcpy(ohci->csr_config_rom_cpu, config_rom, OHCI_CONFIG_ROM_LEN);
 }
Index: raw1394.c
===================================================================
--- raw1394.c	(revision 1073)
+++ raw1394.c	(working copy)
@@ -41,6 +41,7 @@
 #include <asm/atomic.h>
 #include <linux/devfs_fs_kernel.h>
 
+#include "csr1212.h"
 #include "ieee1394.h"
 #include "ieee1394_types.h"
 #include "ieee1394_core.h"
@@ -1842,22 +1843,22 @@
 
 static int get_config_rom(struct file_info *fi, struct pending_request *req)
 {
-        size_t return_size;
-        unsigned char rom_version;
         int ret=sizeof(struct raw1394_request);
         quadlet_t *data = kmalloc(req->req.length, SLAB_KERNEL);
         int status;
+
         if (!data) return -ENOMEM;
-        status = hpsb_get_config_rom(fi->host, data, 
-                req->req.length, &return_size, &rom_version);
+
+	status = csr1212_read(fi->host->csr.rom, CSR1212_CONFIG_ROM_SPACE_OFFSET,
+			      data, req->req.length);
         if (copy_to_user(int2ptr(req->req.recvb), data, 
                 req->req.length))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.tag), &return_size, 
-                sizeof(return_size)))
+        if (copy_to_user(int2ptr(req->req.tag), &fi->host->csr.rom->cache_head->len,
+                sizeof(fi->host->csr.rom->cache_head->len)))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.address), &rom_version, 
-                sizeof(rom_version)))
+        if (copy_to_user(int2ptr(req->req.address), &fi->host->csr.generation,
+                sizeof(fi->host->csr.generation)))
                 ret = -EFAULT;
         if (copy_to_user(int2ptr(req->req.sendb), &status, 
                 sizeof(status)))
@@ -1888,10 +1889,118 @@
         kfree(data);
         if (ret >= 0) {
                 free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
+		fi->cfgrom_upd = 1;
         }
         return ret;
 }
 
+
+static int modify_config_rom(struct file_info *fi, struct pending_request *req)
+{
+	struct csr1212_keyval *kv;
+	struct csr1212_csr_rom_cache *cache;
+	struct csr1212_dentry *dentry;
+	u32 dr;
+        int ret = 0;
+
+	if (req->req.misc == ~0) {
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
+		dr = req->req.misc;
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
+			if (ret >= 0 && copy_to_user(int2ptr(req->req.recvb), 
+						    &dr, sizeof(dr))) {
+				ret = -ENOMEM;
+			}
+		}
+	}
+	kfree(cache->filled_head);
+	kfree(cache);
+
+        if (ret >= 0) {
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
@@ -1944,6 +2053,9 @@
 
         case RAW1394_REQ_UPDATE_ROM:
                 return update_config_rom(fi, req);
+
+        case RAW1394_REQ_MODIFY_ROM:
+                return modify_config_rom(fi, req);
         }
 
         if (req->req.generation != get_hpsb_generation(fi->host)) {
@@ -2398,6 +2510,7 @@
         struct file_info *fi_hlp = NULL;
         struct arm_addr  *arm_addr = NULL;
         int another_host;
+	int csr_mod = 0;
 
 	if (fi->iso_state != RAW1394_ISO_INACTIVE)
 		raw1394_iso_shutdown(fi);
@@ -2485,6 +2598,22 @@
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
--- raw1394.h	(revision 1073)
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
--- raw1394-private.h	(revision 1073)
+++ raw1394-private.h	(working copy)
@@ -7,6 +7,8 @@
 #define RAW1394_DEVICE_MAJOR      171
 #define RAW1394_DEVICE_NAME       "raw1394"
 
+#define RAW1394_MAX_USER_CSR_DIRS	16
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
Index: hosts.c
===================================================================
--- hosts.c	(revision 1073)
+++ hosts.c	(working copy)
@@ -32,18 +32,29 @@
 static void delayed_reset_bus(unsigned long __reset_info)
 {
 	struct hpsb_host *host = (struct hpsb_host*)__reset_info;
+	int generation = host->csr.generation + 1;
 
-	host->csr.gen_timestamp[host->csr.generation] = jiffies;
-	hpsb_reset_bus(host, LONG_RESET);
+	/* The generation field rolls over to 2 rather than 0 per IEEE
+	 * 1394a-2000. */
+	if (generation > 0xf || generation < 2)
+		generation = 2;
 
-	/* Increment the bus info generation field for the next time the
-	 * Config ROM changes. */
-	host->csr.generation++;
+	CSR_SET_BUS_INFO_GENERATION(host->csr.rom, generation);
+	if (csr1212_generate_csr_image(host->csr.rom) != CSR1212_SUCCESS) {
+		/* CSR image creation failed, reset generation field and do not
+		 * issue a bus reset. */
+		CSR_SET_BUS_INFO_GENERATION(host->csr.rom, host->csr.generation);
+		return;
+	}
 
-	/* The generation field rolls over to 2 rather than 0 per IEEE
-	 * 1394a-2000. */
-	if (host->csr.generation > 0xf || host->csr.generation < 2)
-		host->csr.generation = 2;
+	host->csr.generation = generation;
+
+	host->update_config_rom = 0;
+	if (host->driver->set_hw_config_rom)
+		host->driver->set_hw_config_rom(host, host->csr.rom->bus_info_data);
+
+	host->csr.gen_timestamp[host->csr.generation] = jiffies;
+	hpsb_reset_bus(host, SHORT_RESET);
 }
 
 static int dummy_transmit_packet(struct hpsb_host *h, struct hpsb_packet *p)
@@ -237,25 +248,21 @@
 int hpsb_update_config_rom_image(struct hpsb_host *host)
 {
 	unsigned long reset_time;
+	int next_gen = host->csr.generation + 1;
 
+	if (next_gen > 0xf)
+		next_gen = 2;
+
 	/* Stop the delayed interrupt, we're about to change the config rom and
 	 * it would be a waste to do a bus reset twice. */
 	del_timer_sync(&host->delayed_reset);
 
-	CSR_SET_BUS_INFO_GENERATION(host->csr.rom, host->csr.generation);
-	if (csr1212_generate_csr_image(host->csr.rom) != CSR1212_SUCCESS)
-		return -1;
-
-	host->update_config_rom = 0;
-	if (host->driver->set_hw_config_rom)
-		host->driver->set_hw_config_rom(host, host->csr.rom->bus_info_data);
-
 	/* IEEE 1394a-2000 prohibits using the same generation number
 	 * twice in a 60 second period. */
-	if (jiffies - host->csr.gen_timestamp[host->csr.generation] < 60 * HZ)
+	if (jiffies - host->csr.gen_timestamp[next_gen] < 60 * HZ)
 		/* Wait 60 seconds from the last time this generation number was
 		 * used. */
-		reset_time = (60 * HZ) + host->csr.gen_timestamp[host->csr.generation];
+		reset_time = (60 * HZ) + host->csr.gen_timestamp[next_gen];
 	else
 		/* Wait 1 second in case some other code wants to change the
 		 * Config ROM in the near future. */
Index: pcilynx.c
===================================================================
--- pcilynx.c	(revision 1073)
+++ pcilynx.c	(working copy)
@@ -73,9 +73,12 @@
 
 
 /* Module Parameters */
-MODULE_PARM(skip_eeprom,"i");
-MODULE_PARM_DESC(skip_eeprom, "Do not try to read bus info block from serial eeprom, but user generic one (default = 0).");
-static int skip_eeprom = 0;
+MODULE_PARM(guid_hi,"i");
+MODULE_PARM_DESC(guid_hi, "The upper quadlet of the GUID.  Use only when a serial EEPROM with the GUID is not available.");
+static int guid_hi = 0;
+MODULE_PARM(guid_lo,"i");
+MODULE_PARM_DESC(guid_lo, "The lower quadlet of the GUID.  Use only when a serial EEPROM with the GUID is not available.");
+static int guid_lo = 0;
 
 
 static struct hpsb_host_driver lynx_driver;
@@ -1511,88 +1514,7 @@
 }
 
 
-static int mk_mod_info_csr_dir(struct ti_lynx *lynx, struct csr1212_keyval *root)
-{
-	int ret = 0;
 
-	struct csr1212_keyval *mod_info_dir    = csr1212_new_directory(CSR1212_KV_ID_MODULE);
-	struct csr1212_keyval *mod_eui         = csr1212_new_leaf(CSR1212_KV_ID_MODULE,
-								  &lynx->bus_info_block[3], 8);
-	struct csr1212_keyval *mod_eui_text    = csr1212_new_string_descriptor_leaf("TSB12LV21");
-	struct csr1212_keyval *mod_info_t1     = csr1212_new_string_descriptor_leaf("9806000-0001");
-	struct csr1212_keyval *mod_info_t2     = csr1212_new_string_descriptor_leaf("TSBKPCITST");
-	struct csr1212_keyval *mod_info_sram   = csr1212_new_immediate(0x39, 0x10000);
-	struct csr1212_keyval *mod_info_auxram = csr1212_new_immediate(0x3a, 0x10000);
-	struct csr1212_keyval *mod_info_aux    = csr1212_new_immediate(0x3b, 0x00000);
-
-	if ((!mod_info_dir) ||
-	    (!mod_eui) ||
-	    (!mod_eui_text) ||
-	    (!mod_info_t1) ||
-	    (!mod_info_t2) ||
-	    (!mod_info_sram) ||
-	    (!mod_info_auxram) ||
-	    (!mod_info_aux)) {
-		ret = -ENOMEM;
-		goto out;
-	}
-
-	ret = csr1212_associate_keyval(mod_eui, mod_eui_text);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(mod_info_dir, mod_info_t1);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(mod_info_dir, mod_info_t2);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(mod_info_dir, mod_info_sram);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(mod_info_dir, mod_info_auxram);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(mod_info_dir, mod_info_aux);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(root, mod_eui);
-	if (ret != CSR1212_SUCCESS)
-		goto out;
-
-	ret = csr1212_attach_keyval_to_directory(root, mod_info_dir);
-	if (ret != CSR1212_SUCCESS)
-		csr1212_detach_keyval_from_directory(root, mod_eui);
-
-        /* Fall through and release the local references.  The memory occupied
-         * by these keyvals will be release when the CSR is destroyed when this
-         * driver is removed. */
-out:
-	if (mod_info_dir)
-		csr1212_release_keyval(mod_info_dir);
-	if (mod_eui)
-		csr1212_release_keyval(mod_eui);
-	if (mod_eui_text)
-		csr1212_release_keyval(mod_eui_text);
-	if (mod_info_t1)
-		csr1212_release_keyval(mod_info_t1);
-	if (mod_info_t2)
-		csr1212_release_keyval(mod_info_t2);
-	if (mod_info_sram)
-		csr1212_release_keyval(mod_info_sram);
-	if (mod_info_auxram)
-		csr1212_release_keyval(mod_info_auxram);
-	if (mod_info_aux)
-		csr1212_release_keyval(mod_info_aux);
-
-	return ret;
-}
-
 static int __devinit add_card(struct pci_dev *dev,
                               const struct pci_device_id *devid_is_unused)
 {
@@ -1888,7 +1810,7 @@
         }
 
 
-        if (!skip_eeprom)
+        if (!guid_hi && !guid_lo)
         {
                 i2c_adapter = bit_ops;
                 i2c_adapter_data = bit_data;
@@ -1904,8 +1826,8 @@
 
         	if (i2c_bit_add_bus(&i2c_adapter) < 0)
         	{
-	        	PRINT(KERN_ERR, lynx->id,  "unable to register i2c");
-			return -ENXIO;
+			error = -ENXIO;
+			FAIL("unable to register i2c");
         	}
         	else
         	{
@@ -1957,16 +1879,20 @@
                                 {
                                         PRINT(KERN_DEBUG, lynx->id, "read a valid bus info block from");
                                 } else {
-                                        PRINT(KERN_ERR, lynx->id, "read something from serial eeprom, but it does not seem to be a valid bus info block");
                                         error = -ENXIO;
-                                        return error;
+                                        FAIL("read something from serial eeprom, but it does not seem to be a valid bus info block");
                                 }
 
                         }
 
                         i2c_bit_del_bus(&i2c_adapter);
                 }
-        }
+        } else {
+		lynx->bus_info_block[1] = __constant_cpu_to_be32(0x31333934);
+		lynx->bus_info_block[2] = __constant_cpu_to_be32(0xe064a202);
+		lynx->bus_info_block[3] = cpu_to_be32(guid_hi);
+		lynx->bus_info_block[4] = cpu_to_be32(guid_lo);
+	}
 
 	host->csr.guid_hi = be32_to_cpu(lynx->bus_info_block[3]);
 	host->csr.guid_lo = be32_to_cpu(lynx->bus_info_block[4]);
@@ -2005,17 +1931,13 @@
         csr1212_release_keyval(vend_id);	/* no longer needed locally. */
 	if(ret != CSR1212_SUCCESS) {
 		error = ret;
-		FAIL("Failed to attache vendor id to root directory");
+		FAIL("Failed to attach vendor id to root directory");
 	}
 
-	ret = mk_mod_info_csr_dir(lynx, root);
+	host->update_config_rom = 1;
+	hpsb_add_host(host);
+	lynx->state = is_host;
 
-	if (ret == CSR1212_SUCCESS) {
-		host->update_config_rom = 1;
-		hpsb_add_host(host);
-		lynx->state = is_host;
-	}
-
         return ret;
 #undef FAIL
 }
Index: csr.c
===================================================================
--- csr.c	(revision 1073)
+++ csr.c	(working copy)
@@ -218,55 +218,35 @@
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
+		host->csr.rom->cache_head->len = size;
+		if (host->driver->set_hw_config_rom)
+			host->driver->set_hw_config_rom(host, host->csr.rom->bus_info_data);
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
-
 /* Read topology / speed maps and configuration ROM */
 static int read_maps(struct hpsb_host *host, int nodeid, quadlet_t *buffer,
                      u64 addr, size_t length, u16 fl)

--=-RycMUpUoQF68lsUC5HeB--




