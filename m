Subject: libraw1394 config rom update patches
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1063055602.14216.60.camel@stevek.acms.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-TgpsX78+CY9wTH4hEGcr"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep  8 20:22:23 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>, Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--=-TgpsX78+CY9wTH4hEGcr
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

All,
Here is my proposed patch to raw1394/libraw1394 to allow user space
programs to update the 1394 ConfigROM.  This patch does depend on
csr1212.[ch] being included in libraw1394.  I'm primarily looking for
comments on this patch.  Should it be accepted, I would recommend that
the libraw1394 changes be put into a config-rom branch rather than the
trunk so that the trunk version will continue to work properly with the
trunk version of the kernel driver.

Also, as for including csr1212.[ch] into libraw1394, those files are
currently licensed under the GPL.  To be included in libraw1394,
csr1212.[ch] will need to be licensed under the LGPL as well.

Francois, Ben,
Do you or anyone else have a problem with dual licensing csr1212.[ch]
under GPL and LGPL?

I've attached a patches to libraw1394 and raw1394, and I've attached
sample code to demonstrate how this setup works.

Thanks,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com

--=-TgpsX78+CY9wTH4hEGcr
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=libraw1394.patch
Content-Type: text/x-patch; name=libraw1394.patch; charset=

Index: tools/testlibraw.c
===================================================================
--- tools/testlibraw.c	(revision 129)
+++ tools/testlibraw.c	(working copy)
@@ -14,6 +14,7 @@
 #include <sys/poll.h>
 #include <stdlib.h>
 
+#include "../src/csr1212.h"
 #include "../src/raw1394.h"
 #include "../src/csr.h"
 
@@ -76,7 +77,7 @@
         unsigned char fcp_test[] = { 0x1, 0x23, 0x45, 0x67, 0x89, 0xab, 0xcd, 0xef };
         quadlet_t rom[0x100];
         size_t rom_size;
-        unsigned char rom_version;
+        unsigned char rom_generation;
 
         handle = raw1394_new_handle();
 
@@ -163,21 +164,12 @@
 
 
         printf("testing config rom stuff\n");
-        retval=raw1394_get_config_rom(handle, rom, 0x100, &rom_size, &rom_version);
-        printf("get_config_rom returned %d, romsize %d, rom_version %d\n",retval,rom_size,rom_version);
+        retval=raw1394_get_config_rom(handle, rom, 0x100, &rom_size, &rom_generation);
+        printf("get_config_rom returned %d, romsize %d, rom_generation %d\n",retval,rom_size,rom_generation);
         printf("here are the first 10 quadlets:\n");
         for (i = 0; i < 10; i++)
                 printf("%d. quadlet: 0x%08x\n",i,rom[i]);
 
-        /* some manipulation */
-/*        printf("incrementing 2nd quadlet\n");
-        rom[0x02/4]++; 
-*/
-        retval=raw1394_update_config_rom(handle, rom, rom_size, rom_version);
-        printf("update_config_rom returned %d\n",retval);
-
-
-
         printf("\npolling for leftover messages\n");
         pfd.fd = raw1394_get_fd(handle);
         pfd.events = POLLIN;
Index: src/raw1394.h
===================================================================
--- src/raw1394.h	(revision 129)
+++ src/raw1394.h	(working copy)
@@ -483,27 +483,39 @@
  */
 const char *raw1394_get_libversion(void);
 
-
-/* updates the configuration rom of a host. rom_version must be the current
- * version, otherwise it will fail with return value -1. 
- * Return value -2 indicates that the new rom version is too big.
- * Return value 0 indicates success
+struct csr1212_keyval;
+/* Updates the configuration rom of a host.  new_rom points to a sub-tree image
+ * as created with csr1212_* routines.  An identifier is returned upon success.
+ * size is the number of bytes in the image.  configrom_dir_id is used to
+ * identify what gets modified.  When set to 0 the sub-tree in new_rom is added
+ * to the configuration rom at the root.  When set to a non-zero number
+ * previously returned by a call to this function replaces the given sub-tree.
+ * If size is 0 then the sub-tree is simply deleted.
 */
 
-int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
-        *new_rom, size_t size, unsigned char rom_version);
+int raw1394_update_config_rom(raw1394handle_t handle, struct csr1212_keyval
+        **kv_list, unsigned int kv_cnt, unsigned char configrom_dir_id);
 
+/* The following macros are conveniences for creating a new sub-tree and
+ * deleting a sub-tree. */
+#define raw1394_new_config_rom(handle, kv_list, kv_cnt) \
+	raw1394_update_config_rom(handle, kv_list, kv_cnt, 0)
 
+#define raw1394_delete_config_rom(handle, configrom_dir_id) \
+	raw1394_update_config_rom(handle, NULL, 0, configrom_dir_id)
+
 /* reads the current version of the configuration rom of a host. 
  * buffersize is the size of the buffer, rom_size
- * returns the size of the current rom image.. rom_version is the
- * version number of the fetched rom.
+ * returns the size of the current rom image.. rom_generation is the
+ * version generation of the fetched rom.
  * return value -1 indicates, that the buffer was too small, 
  * 0 indicates success.
+ *
+ * This function is deprecated.  Use a block read of the config rom instead.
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
@@ -474,30 +475,77 @@
         return 0; /* success */
 }
 
-int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
-        *new_rom, size_t size, unsigned char rom_version)
+int raw1394_update_config_rom(raw1394handle_t handle, struct csr1212_keyval
+        **kv_list, unsigned int kv_cnt, unsigned char configrom_dir_id)
 {
         struct raw1394_request req;
-        int status;
+        int status = 0;
+	size_t csr_tree_size;
+	struct csr1212_keyval *dummydir;
+	struct csr1212_csr_rom_cache *cache;
+	unsigned int i;
+	int r = CSR1212_SUCCESS;
+	void *buf;
+	int buf_len;
 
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
         CLEAR_REQ(&req);
 
         req.type = RAW1394_REQ_UPDATE_ROM;
-        req.sendb = (unsigned long) new_rom;
-        req.length = size;
-        req.misc = rom_version;
+        req.sendb = (unsigned long) buf;
+        req.length = buf_len;
+        req.misc = configrom_dir_id;
         req.recvb = (unsigned long) &status;
 
         if (write(handle->fd, &req, sizeof(req)) < 0) return -8;
 
+	if (kv_cnt > 0) {
+		printf("Freeing cache %p\n", cache);
+		CSR1212_FREE(cache);
+	}
+
         return status;
 }
 
+
 int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
-        size_t buffersize, size_t *rom_size, unsigned char *rom_version)
+        size_t buffersize, size_t *rom_size, unsigned char *rom_generation)
 {
         struct raw1394_request req;
-        int status;
 
         CLEAR_REQ(&req);
 
@@ -505,10 +553,9 @@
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

--=-TgpsX78+CY9wTH4hEGcr
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=raw1394.patch
Content-Type: text/x-patch; name=raw1394.patch; charset=

Index: raw1394.c
===================================================================
--- raw1394.c	(revision 1050)
+++ raw1394.c	(working copy)
@@ -41,6 +41,8 @@
 #include <asm/atomic.h>
 #include <linux/devfs_fs_kernel.h>
 
+#include "csr1212.h"
+
 #include "ieee1394.h"
 #include "ieee1394_types.h"
 #include "ieee1394_core.h"
@@ -1842,27 +1844,16 @@
 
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
+        if (copy_to_user(int2ptr(req->req.address), &fi->host->csr.generation,
+                sizeof(fi->host->csr.generation)))
                 ret = -EFAULT;
-        if (copy_to_user(int2ptr(req->req.sendb), &status, 
-                sizeof(status)))
-                ret = -EFAULT;
-        kfree(data);
         if (ret >= 0) {
                 free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
         }
@@ -1871,25 +1862,112 @@
 
 static int update_config_rom(struct file_info *fi, struct pending_request *req)
 {
-        int ret=sizeof(struct raw1394_request);
-        quadlet_t *data = kmalloc(req->req.length, SLAB_KERNEL);
-        if (!data) return -ENOMEM;
-        if (copy_from_user(data,int2ptr(req->req.sendb), 
-                req->req.length)) {
-                ret= -EFAULT;
+	struct csr1212_keyval *kv = ((void*)0xdeadbeef);
+	struct csr1212_csr_rom_cache *cache = ((void*)0xdeadbeef);
+	struct csr1212_dentry *dentry = ((void*)0xdeadbeef);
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
         } else {
-                int status = hpsb_update_config_rom(fi->host, 
-                        data, req->req.length, 
-                        (unsigned char) req->req.misc);
-                if (copy_to_user(int2ptr(req->req.recvb), 
-                        &status, sizeof(status)))
-                        ret = -ENOMEM;
-        }
-        kfree(data);
-        if (ret >= 0) {
-                free_pending_request(req); /* we have to free the request, because we queue no response, and therefore nobody will free it */
-        }
-        return ret;
+		for (dentry = fi->csr1212_dirs[dr]->value.directory.dentries_head;
+		     dentry; dentry = dentry->next) {
+			csr1212_detach_keyval_from_directory(fi->host->csr.rom->root_kv, dentry->kv);
+		}
+		csr1212_release_keyval(fi->csr1212_dirs[dr]);
+		fi->csr1212_dirs[dr] = NULL;
+		return ret;
+	}
 }
 
 static int state_connected(struct file_info *fi, struct pending_request *req)
@@ -2398,6 +2476,7 @@
         struct file_info *fi_hlp = NULL;
         struct arm_addr  *arm_addr = NULL;
         int another_host;
+	int csr_mod = 0;
 
 	if (fi->iso_state != RAW1394_ISO_INACTIVE)
 		raw1394_iso_shutdown(fi);
@@ -2485,6 +2564,22 @@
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
+	if (csr_mod && hpsb_update_config_rom_image(fi->host) < 0)
+		HPSB_ERR("Failed to generate Configuration ROM image for host %d", fi->host->id);
+
         if (fi->state == connected) {
                 spin_lock_irq(&host_info_lock);
                 list_del(&fi->list);
Index: raw1394-private.h
===================================================================
--- raw1394-private.h	(revision 1050)
+++ raw1394-private.h	(working copy)
@@ -7,6 +7,8 @@
 #define RAW1394_DEVICE_MAJOR      171
 #define RAW1394_DEVICE_NAME       "raw1394"
 
+#define RAW1394_MAX_USER_CSR_DIRS	255
+
 struct iso_block_store {
         atomic_t refcount;
         size_t data_size;
@@ -45,6 +47,9 @@
 	/* new rawiso API */
 	enum raw1394_iso_state iso_state;
 	struct hpsb_iso *iso_handle;
+
+	/* User space's CSR1212 dynamic ConfigROM directories */
+	struct csr1212_keyval *csr1212_dirs[RAW1394_MAX_USER_CSR_DIRS];
 };
 
 struct arm_addr {

--=-TgpsX78+CY9wTH4hEGcr
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=config_rom_test.c
Content-Type: text/x-c; name=config_rom_test.c; charset=

#include <ctype.h>
#include <errno.h>
#include <libraw1394/raw1394.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/poll.h>
#include <unistd.h>

#include <libraw1394/csr1212.h>


#define DEBUG(fmt, args...) \
	printf("%s:%s[%d]: " fmt "\n", __FILE__, __FUNCTION__, __LINE__, ## args)
#define TRACE() printf("%s:%s[%d] ---- TRACE\n", __FILE__, __FUNCTION__, __LINE__)



struct cr_test_info {
	raw1394handle_t handle;
	u_int16_t id;
};

#define TESTADDR (CSR_REGISTER_BASE + CSR_CYCLE_TIME)

const char not_compatible[] = "\
This libraw1394 does not work with your version of Linux. You need a different\n\
version that matches your kernel (see kernel help text for the raw1394 option to\n\
find out which is the correct version).\n";

const char not_loaded[] = "\
This probably means that you don't have raw1394 support in the kernel or that\n\
you haven't loaded the raw1394 module.\n";

int csr_read(struct csr1212_csr *csr, u_int64_t addr, u_int16_t length, void *buf)
{
	struct cr_test_info *info = (struct cr_test_info*)csr->private;
        int r;

	r = raw1394_read(info->handle, info->id, addr, length, buf);

        return r;

}

int get_max_rom(u_int32_t *bus_info)
{
	return 0;  /* valid values 0, 1, or 2 */
}

u_int64_t alloc_addr_range(u_int64_t size, u_int32_t alignment)
{
	/* Stubbed out.  Not needed for 1394 user space manipulation */
	return ~0ULL;
}
void free_addr_range (u_int64_t addr)
{
	/* Stubbed out.  Not needed for 1394 user space manipulation */
	return;
}

static struct cr_test_info cr_info;
static struct csr1212_bus_ops csr_ops = {
	.bus_read = csr_read,
	.get_max_rom = get_max_rom,
	.allocate_addr_range = alloc_addr_range,
	.release_addr = free_addr_range,
};


void print_bus_info(struct csr1212_csr *csr)
{
	static const char *speed[] = { "S100", "S200", "S400", "S800", "S1600",
				       "S3200", "Out of Spec", "Out of Spec" };
	static const int max_rec[] = { 4, 64, 1024, 0 };
	u_int32_t bi = CSR1212_BE32_TO_CPU(csr->bus_info_data[2]);
	u_int64_t eui = ((u_int64_t)CSR1212_BE32_TO_CPU(csr->bus_info_data[3])) << 32 |
		CSR1212_BE32_TO_CPU(csr->bus_info_data[4]);

	printf("IRMC = %d    CMC = %d    ISC = %d    BMC = %d    PMC = %d\n",
	       (bi>>31)&1, (bi>>30)&1, (bi>>29)&1, (bi>>28)&1, (bi>>27)&1);
	printf("CYC_CLK_ACC = %d\n", (bi>>16)&0xff);
	printf("MAX_REC = %x (%d bytes)    MAX_ROM = %x (%d bytes)\n",
	       (bi>>12)&0xf, 1 << (((bi>>12)&0xf) + 1),
	       (bi>>8)&0x3, max_rec[(bi>>8)&0x3]);
	printf("GENERATION = %x    LINK_SPD = %x (%s)\n",
	       (bi>>4)&0xf, bi&0x7, speed[bi&0x7]);
	printf("EUI = %016llx (Vendor = %06x)\n\n", eui,
	       CSR1212_BE32_TO_CPU(csr->bus_info_data[3]) >> 8);
}


void print_config_rom(struct csr1212_csr *csr, struct csr1212_keyval *kv,
		      int level, int pos)
{
	static const char spc[] = "                                                                                                    ";
	struct csr1212_keyval *kv2;
	struct csr1212_dentry *dentry;
	int i;

	if (level > 32)
		level = 32;

	switch (kv->key.type) {
	case CSR1212_KV_TYPE_IMMEDIATE:
		printf("%s%04x: IMMEDIATE:  key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.immediate);
		break;

	case CSR1212_KV_TYPE_CSR_OFFSET:
		printf("%s%04x: CSR OFFSET: key = %02x   value = %06x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->value.csr_offset);
		break;

	case CSR1212_KV_TYPE_LEAF:
		printf("%s%04x: LEAF:       key = %02x   offset = %08x\n",
		       &spc[strlen(spc) - 4 * level],
		       pos,
		       kv->key.id,
		       kv->offset);
		printf("%s%04x: len = %04x  (%d bytes)\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       kv->offset,
		       kv->value.leaf.len, kv->value.leaf.len * sizeof(quadlet_t));
		for (i = 0; i < (kv->value.leaf.len); i++) {
			u_int32_t d = CSR1212_BE32_TO_CPU(kv->value.leaf.data[i]);
			char *c = (char*)&kv->value.leaf.data[i];
			printf("%s%04x: data = %08x  %c%c%c%c\n",
			       &spc[strlen(spc) - 4 - 4 * level],
			       kv->offset + sizeof(quadlet_t) * (i + 1),
			       d,
			       isprint(c[0]) ? c[0] : '.',
			       isprint(c[1]) ? c[1] : '.',
			       isprint(c[2]) ? c[2] : '.',
			       isprint(c[3]) ? c[3] : '.');
		}
		break;

	case CSR1212_KV_TYPE_DIRECTORY:
		if (kv == csr->root_kv)
			printf("%s%04x: ROOT DIRECTORY:          offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->offset);
		else
			printf("%s%04x: DIRECTORY:  key = %02x   offset = %08x\n",
			       &spc[strlen(spc) - 4 * level], pos, kv->key.id, kv->offset);
		pos = kv->offset;
		printf("%s%04x: len = %04x\n",
		       &spc[strlen(spc) - 4 - 4 * level],
		       pos,
		       kv->value.leaf.len);
		csr1212_for_each_dir_entry(csr, kv2, kv, dentry) {
			pos += 4;
			print_config_rom(csr, kv2, level + 1, pos);
		}
		break;
	}
}


int add_config_rom_dir(raw1394handle_t handle, int idud)
{
	int ret;

	struct csr1212_keyval *dirs[2];
	struct csr1212_keyval *kv1, *kv2;

	if (idud) {
		dirs[0] = csr1212_new_directory(CSR1212_KV_ID_INSTANCE);
		if (!dirs[0])
			return -ENOMEM;
        }
	dirs[1] = csr1212_new_directory(CSR1212_KV_ID_UNIT);
	if (!dirs[1]) {
		if (idud)
			csr1212_release_keyval(dirs[0]);
		return -ENOMEM;
	}

	if (idud) {
		kv1 = csr1212_new_immediate(CSR1212_KV_ID_VENDOR, 0x123456);
		if (!kv1) {
			csr1212_release_keyval(dirs[0]);
			csr1212_release_keyval(dirs[1]);
			return -ENOMEM;
		}
		kv2 = csr1212_new_string_descriptor_leaf("Just a dummy vendor ID for testing.");
		if (!kv2) {
			csr1212_release_keyval(kv1);
			csr1212_release_keyval(dirs[0]);
			csr1212_release_keyval(dirs[1]);
			return -ENOMEM;
		}
	} else {
		kv1 = csr1212_new_immediate(CSR1212_KV_ID_VENDOR, 0xABCDEF);
		if (!kv1) {
			csr1212_release_keyval(dirs[1]);
			return -ENOMEM;
		}
		kv2 = csr1212_new_string_descriptor_leaf("Just another dummy vendor ID for testing.");
		if (!kv2) {
			csr1212_release_keyval(kv1);
			csr1212_release_keyval(dirs[0]);
			return -ENOMEM;
		}
	}


	ret = csr1212_associate_keyval(kv1, kv2);
	csr1212_release_keyval(kv2);

	if (ret == CSR1212_SUCCESS) {
		ret = csr1212_attach_keyval_to_directory(dirs[1], kv1);
		csr1212_release_keyval(kv1);
	}

	if (idud) {
		if (ret == CSR1212_SUCCESS)
			ret = csr1212_attach_keyval_to_directory(dirs[0], dirs[1]);
	}


	if (ret != CSR1212_SUCCESS) {
		if (idud)
			csr1212_release_keyval(dirs[0]);
		csr1212_release_keyval(dirs[1]);
		return -ret;
	}

	if (idud)
		ret = raw1394_new_config_rom(handle, dirs, 2);
	else
		ret = raw1394_new_config_rom(handle, &dirs[1], 1);

	if (idud)
		csr1212_release_keyval(dirs[0]);
	csr1212_release_keyval(dirs[1]);

	return ret;
}



int main(int argc, char **argv)
{
        raw1394handle_t handle;
        int i, numcards;
        struct raw1394_portinfo pinf[16];
	int idh, udh;

	struct csr1212_csr *csr;

        handle = raw1394_new_handle();

        if (!handle) {
                if (!errno) {
                        printf(not_compatible);
                } else {
                        perror("couldn't get handle");
                        printf(not_loaded);
                }
                exit(1);
        }

        printf("successfully got handle\n");
        printf("current generation number: %d\n", raw1394_get_generation(handle));

        numcards = raw1394_get_port_info(handle, pinf, 16);
        if (numcards < 0) {
                perror("couldn't get card info");
                exit(1);
        } else {
                printf("%d card(s) found\n", numcards);
        }

        if (!numcards) {
                exit(0);
        }

        for (i = 0; i < numcards; i++) {
                printf("  nodes on bus: %2d, card name: %s\n", pinf[i].nodes,
                       pinf[i].name);
        }

        if (raw1394_set_port(handle, 0) < 0) {
                perror("couldn't set port");
                exit(1);
        }

        printf("using first card found: %d nodes on bus, local ID is %d, IRM is %d\n",
               raw1394_get_nodecount(handle),
               raw1394_get_local_id(handle) & 0x3f,
               raw1394_get_irm_id(handle) & 0x3f);


	cr_info.handle = handle;
	cr_info.id = raw1394_get_local_id(handle);


	printf("\n----------------------------------------------------------------\n\n");

	printf("Getting the local config rom\n");
	csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
	csr1212_parse_csr(csr);
	printf("Printing the local config rom\n");
	print_bus_info(csr);
        print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
        csr1212_destroy_csr(csr);

	printf("\n----------------------------------------------------------------\n\n");

	printf("Adding instance and unit directory to local config rom\n");
	idh = add_config_rom_dir(handle, 1);
	if (idh < 0) {
		printf("error adding config rom entry\n");
		exit(1);
	}
	csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
	csr1212_parse_csr(csr);
	print_bus_info(csr);
        print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
        csr1212_destroy_csr(csr);
	sleep(1);

	printf("\n----------------------------------------------------------------\n\n");

	printf("Adding unit directory to local config rom\n");
	udh = add_config_rom_dir(handle, 0);
	if (udh < 0) {
		printf("error adding config rom entry\n");
		exit(1);
	}
	csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
	csr1212_parse_csr(csr);
	print_bus_info(csr);
        print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
        csr1212_destroy_csr(csr);
	sleep(1);

	printf("\n----------------------------------------------------------------\n\n");

	printf("Deleting instance directory from local config rom\n");
	raw1394_delete_config_rom(handle, idh);
	csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
	csr1212_parse_csr(csr);
	print_bus_info(csr);
        print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
        csr1212_destroy_csr(csr);
	sleep(1);

	printf("\n----------------------------------------------------------------\n\n");

	printf("Deleting unit directory from local config rom\n");
	raw1394_delete_config_rom(handle, udh);
	csr = csr1212_create_csr(&csr_ops, 5 * sizeof(quadlet_t), &cr_info);
	csr1212_parse_csr(csr);
	print_bus_info(csr);
        print_config_rom(csr, csr->root_kv, 0, csr->root_kv->offset);
        csr1212_destroy_csr(csr);

        return 0;
}


--=-TgpsX78+CY9wTH4hEGcr--




