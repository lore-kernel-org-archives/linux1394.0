Subject: Re: Bug in raw1394.c modify_config_rom() ?
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20050805195839.GW31896@conscoop.ottawa.on.ca>
References: <20050805195839.GW31896@conscoop.ottawa.on.ca>
Content-Type: multipart/mixed; boundary="=-Pz5PFUm/Dh8q0TVallAV"
Message-Id: <1123294708.2955.40.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 19:18:33 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

--=-Pz5PFUm/Dh8q0TVallAV
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 2005-08-05 at 15:58 -0400, Jody McIntyre wrote:
> I am working on a patch to libraw1394 to add csr1212 support and support
> for the new config ROM API, based on Steve Kinneberg's patches:
> 
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=106434314009170&w=2
> 
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=106307785418295&w=4
> 
> A copy of my work-in-progress patch is attached.
> 
> However, the modify_config_rom() function in raw1394.c looks incorrect.
>         if (req->req.misc == ~0) {
> should probably be 
>         if (req->req.misc == 0) {
> 
> Has anyone actually used modify_config_rom() ?  Has it ever worked?

Yes I have, while working at my previous job.  The trick is to base your
patch off this version.  When I originally did this work, there was some
resistance to including these changes.  I didn't followup like I should
have with the bug fixes that I've made.  Sorry about that.  The attached
patch should explain the ~0 better.

> 
> Thanks,
> Jody
-- 
Steve Kinneberg

--=-Pz5PFUm/Dh8q0TVallAV
Content-Disposition: attachment; filename=libraw1394.patch
Content-Type: text/x-patch; name=libraw1394.patch; charset=utf-8
Content-Transfer-Encoding: 7bit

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

--=-Pz5PFUm/Dh8q0TVallAV--




