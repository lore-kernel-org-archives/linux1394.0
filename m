From: Francois Retief <fgretief@sun.ac.za>
Subject: CSR1212 Image generation
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_eO//+sb1acysrdi"
Message-Id: <200306301023.58702.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 01:25:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

--Boundary-00=_eO//+sb1acysrdi
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Steve,

I tested the csr1212 code this weekend.   Attached to the email are the 
changes that I have made.  Here is some couple of comments:

1) IEEE 1212 uses unsigned offsets.  The implication is that one cannot point 
to address lower that 0xFFFFF0000400.  The allocate_addr_range() has to 
return an address in the CSR range.  It also has implications in how the 
layout list is created. 

2) I had to split the image generation function into 5 phases: 
- The first phase create the layout list.  Entries are moved to the tail of 
the list each time they are referenced.   Here we also calculate the number 
of entries in each directory. 
- The second phase calculate the ConfigROM sizes.  
- The third phase allocate the extend ROM memory and address range.
- The forth phase assign absolute addresses to each leaf and directory.
- The fifth phase build the actual ROM.

3) All the different macros make it very difficult to follow what the code is 
doing.  (to me anyway ;-)


Summary of changes in patch:
o Replaced printk with PRINT. Userspace uses printf and kernel uses printk.
o Fixed csr1212_new_leaf to handle data lengths smaller than 4.
o Fixed copy bug in csr1212_new_keyword_leaf.
o Created two helper functions for csr1212_generate_image.
o Major modifications to csr1212_generate_image.  
  - The function now creates a correct(?) ConfigROM image.  
  - Associated keyvals works.
  - Added support for extended immediates/leafs/directories.
  - Extended config ROM generation works.  An ExtendedROM leaf entry is 
    made in the root directory that points to the extended config ROM.
o Added a function to create extended immediate and leaf entries. 
o Added a function to create modifiable descriptor leafs.


Cheers 
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_eO//+sb1acysrdi
Content-Type: text/x-diff;
  charset="us-ascii";
  name="csr1212-new-generator.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="csr1212-new-generator.patch"

Index: csr1212.h
===================================================================
--- csr1212.h	(revision 979)
+++ csr1212.h	(working copy)
@@ -44,9 +44,12 @@
 #define CSR1212_ENOENT	(-ENOENT)
 #define CSR1212_EIO	(-EIO)
 
+#define PRINT printk
+
 #else	/* Userspace */
 
 #include <sys/types.h>
+#include <string.h>
 #include <malloc.h>
 #define CSR1212_MALLOC(size)		malloc(size)
 #define CSR1212_FREE(ptr)		free(ptr)
@@ -68,12 +71,17 @@
 #define CSR1212_CPU_TO_BE64(quad)	(quad)
 #endif
 
+#include <errno.h>
+
 #define CSR1212_SUCCESS (0)
 #define CSR1212_EINVAL	(EINVAL)
 #define CSR1212_ENOMEM	(ENOMEM)
 #define CSR1212_ENOENT	(ENOENT)
 #define CSR1212_EIO	(EIO)
 
+#include <stdio.h>
+#define PRINT printf
+
 #endif
 
 
@@ -117,6 +125,7 @@
 #define CSR1212_KV_ID_REVISION			0x21
 
 
+#define CSR1212_CSR_SPACE_BASE        (0xfffff0000000ULL)
 #define CSR1212_CONFIG_ROM_SPACE_BASE (0xfffff0000400ULL)
 
 
@@ -423,6 +432,10 @@
 				    struct csr1212_keyval *associate);
 extern int csr1212_attach_keyval_to_directory(struct csr1212_keyval *dir,
 					      struct csr1212_keyval *kv);
+extern struct csr1212_keyval *csr1212_new_extended_immediate(u_int32_t spec, u_int32_t key,
+							     u_int32_t value);
+extern struct csr1212_keyval *csr1212_new_extended_leaf(u_int32_t spec, u_int32_t key,
+							const void *data, size_t data_len);
 extern struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype,
 							  u_int32_t specifier_id,
 							  const void *data,
@@ -441,6 +454,8 @@
 							       u_int16_t vscan,
 							       u_int32_t *palette,
 							       u_int32_t *pixels);
+extern struct csr1212_keyval *csr1212_new_modifiable_descriptor_leaf(u_int16_t max_size,
+								     u_int64_t address);
 extern struct csr1212_keyval *csr1212_new_keyword_leaf(int strc, const char *strv[]);
 extern int csr1212_detach_keyval_from_directory(struct csr1212_keyval *dir,
 						struct csr1212_keyval *kv);
Index: csr1212.c
===================================================================
--- csr1212.c	(revision 979)
+++ csr1212.c	(working copy)
@@ -205,20 +205,22 @@
 
 struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, const void *data, size_t data_len)
 {
-	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_LEAF, key);
+	struct csr1212_keyval *kv;
+	int leaflen;
 
+	leaflen = (data_len + 3) & ~3;
+
+	kv = csr1212_new_keyval(CSR1212_KV_TYPE_LEAF, key);
 	if (!kv)
 		return NULL;
-	
 
-	kv->value.leaf.data = CSR1212_MALLOC(data_len);
-	if (!kv->value.leaf.data)
-	{
+	kv->value.leaf.data = CSR1212_MALLOC(leaflen);
+	if (!kv->value.leaf.data) {
 		CSR1212_FREE(kv);
 		return NULL;
 	}
 
-	kv->value.leaf.len = len_to_quadlets(data_len);
+	kv->value.leaf.len = len_to_quadlets(leaflen);
 	kv->offset = 0;
 
 	if (data)
@@ -324,13 +326,45 @@
 	if (!dir->value.directory.dentries_head)
 		dir->value.directory.dentries_head = dentry;
 
-	dir->value.directory.dentries_tail->next = dentry;
+	if (dir->value.directory.dentries_tail)
+		dir->value.directory.dentries_tail->next = dentry;
 	dir->value.directory.dentries_tail = dentry;
 
 error:
 	return ret;
 }
 
+struct csr1212_keyval *csr1212_new_extended_immediate(u_int32_t spec, u_int32_t key,
+						      u_int32_t value)
+{
+	struct csr1212_keyval *kv[3];
+
+	kv[0] = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID, spec);
+	kv[1] = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY, key);
+	kv[2] = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_DATA, value);
+
+	csr1212_associate_keyval(kv[1], kv[2]);
+	csr1212_associate_keyval(kv[0], kv[1]);
+
+	return kv[0];
+}
+
+struct csr1212_keyval *csr1212_new_extended_leaf(u_int32_t spec, u_int32_t key,
+						 const void *data, size_t data_len)
+{
+	struct csr1212_keyval *kv[3];
+
+	kv[0] = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID, spec);
+	kv[1] = csr1212_new_immediate(CSR1212_KV_ID_EXTENDED_KEY, key);
+	kv[2] = csr1212_new_leaf(CSR1212_KV_ID_EXTENDED_DATA, data, data_len);
+
+	csr1212_associate_keyval(kv[1], kv[2]);
+	csr1212_associate_keyval(kv[0], kv[1]);
+
+	return kv[0];
+}
+
+
 struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype, u_int32_t specifier_id,
 						   const void *data, size_t data_len)
 {
@@ -469,6 +503,23 @@
 	return kv;
 }
 
+struct csr1212_keyval *csr1212_new_modifiable_descriptor_leaf(u_int16_t max_size,
+							      u_int64_t address)
+{
+	struct csr1212_keyval *kv;
+
+	/* IEEE 1212, par. 7.5.4.3  Modifiable descriptors */
+	kv = csr1212_new_leaf(CSR1212_KV_ID_MODIFIABLE_DESCRIPTOR, NULL, 2*sizeof(u_int32_t));
+	if(!kv)
+		return NULL;
+
+	kv->value.leaf.data[0] = CSR1212_CPU_TO_BE32((max_size << 16)|((address >> 32) & 0xFFFF));
+	kv->value.leaf.data[1] = CSR1212_CPU_TO_BE32(address & 0xFFFFFFFF);
+	// XXX: convert to macros ...
+        
+	return kv;
+}
+
 static int csr1212_check_keyword(const char *s)
 {
 	for (; *s; s++) {
@@ -500,7 +551,7 @@
 	 */
 	for (i = 0; i < strc; i++) {
 		if (!strv[i] || csr1212_check_keyword(strv[i])) {
-			printk("Keyword #%d contain invalid characters. [%s]\n",
+			PRINT("Keyword #%d contain invalid characters. [%s]\n",
 				i, strv[i]);
 			return NULL;
 		}
@@ -512,11 +563,16 @@
 	if (!kv)
 		return NULL;
 
+	buffer = (char *)kv->value.leaf.data;
+
+	/* make sure last quadlet is zeroed out */
+	*((u_int32_t*)&(buffer[(data_len - 1) & ~0x3])) = 0;
+	
 	/* Copy keyword(s) into leaf data buffer */
-	buffer = (char *)kv->value.leaf.data[0];
 	for (i = 0; i < strc; i++) {
-		strcpy(buffer, strv[i]);
-		buffer += strlen(strv[i]) + 1;
+		int len = strlen(strv[i]) + 1;
+		memcpy(buffer, strv[i], len);
+		buffer += len;
 	}
 	return kv;
 }
@@ -660,8 +716,11 @@
 		}
 
 		head = head->next;
-		CSR1212_FREE(head->prev);
-		head->prev = NULL;
+		if (head) {
+			if (head->prev)
+				CSR1212_FREE(head->prev);
+			head->prev = NULL;
+		}
 	}
 	return CSR1212_SUCCESS;
 }
@@ -684,6 +743,146 @@
 
 /* CSR Image Creation */
 
+static int csr1212_generate_subdir(u_int32_t *image, u_int32_t dir_offset, struct csr1212_dentry *dhead)
+{
+	struct csr1212_dentry *dentry;
+	struct csr1212_keyval *last_extkey_spec = NULL;
+	struct csr1212_keyval *last_extkey = NULL;
+
+	if (!dhead)
+		return 0;
+
+	for (dentry = dhead; dentry; dentry = dentry->next) {
+		struct csr1212_keyval *kv = dentry->kv;
+		while (kv) {
+			csr1212_quad_t value = 0;
+
+			/* Special Case: Extended Key Specifier_ID */
+			if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID) {
+				if (last_extkey_spec == NULL) {
+					last_extkey_spec = kv;
+				} else if (kv->value.immediate != last_extkey_spec->value.immediate) {
+					last_extkey_spec = kv;
+				} else {
+					kv = kv->associate;
+					continue;
+				}
+			/* Special Case: Extended Key */
+			} else if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY) {
+				if (last_extkey == NULL) {
+					last_extkey = kv;
+				} else if (kv->value.immediate != last_extkey->value.immediate) {
+					last_extkey = kv;
+				} else {
+					kv = kv->associate;
+					continue;
+				}
+			/* Special Case: Extended Data */
+			} else if (kv->key.id == CSR1212_KV_ID_EXTENDED_DATA) {
+				if (last_extkey_spec == NULL) {
+					PRINT("Extended data found without associated extended key specifier ID\n");
+				}
+				if (last_extkey == NULL) {
+					PRINT("Extended data found without associated extended key\n");
+				}
+			}
+
+			switch(kv->key.type) {
+			case CSR1212_KV_TYPE_IMMEDIATE:
+				value = kv->value.immediate;
+				break;
+
+			case CSR1212_KV_TYPE_CSR_OFFSET:
+				value = len_to_quadlets(kv->value.csr_offset);
+				break;
+
+			case CSR1212_KV_TYPE_LEAF:
+			case CSR1212_KV_TYPE_DIRECTORY:
+				if (((signed)kv->offset - (signed)dir_offset) < 0)
+					PRINT(" <** WARNING: negative **>"); // XXX: for debugging, remove later
+				value = len_to_quadlets(kv->offset - dir_offset);
+				break;
+			}
+
+			value &= CSR1212_KV_VAL_MASK;
+			value |= (kv->key.id & CSR1212_KV_KEY_ID_MASK) << CSR1212_KV_KEY_SHIFT;
+			value |= (kv->key.type & CSR1212_KV_KEY_TYPE_MASK) <<
+					(CSR1212_KV_KEY_TYPE_SHIFT + CSR1212_KV_KEY_SHIFT);
+			*image++ = CSR1212_CPU_TO_BE32(value);
+
+			dir_offset += 4;
+			kv = kv->associate;
+		} /* while (kv) */
+	} /* for (dentry... */
+	return 0;
+}
+
+static int csr1212_prepare_subdir(struct csr1212_csr *csr, struct csr1212_dentry *dhead)
+{
+	struct csr1212_dentry *dentry;
+	struct csr1212_keyval *last_extkey_spec = NULL;
+	struct csr1212_keyval *last_extkey = NULL;
+	int num_entries = 0;
+
+	if (!dhead)
+		return 0;
+	
+	for (dentry = dhead; dentry; dentry = dentry->next) {
+		struct csr1212_keyval *kv = dentry->kv;
+		while (kv) {
+			/* Special Case: Extended Key Specifier_ID */
+			if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY_SPECIFIER_ID) {
+				if (last_extkey_spec == NULL) {
+					last_extkey_spec = kv;
+				} else if (kv->value.immediate != last_extkey_spec->value.immediate) {
+					last_extkey_spec = kv;
+				} else {
+					kv = kv->associate;
+					continue;
+				}
+			/* Special Case: Extended Key */
+			} else if (kv->key.id == CSR1212_KV_ID_EXTENDED_KEY) {
+				if (last_extkey == NULL) {
+					last_extkey = kv;
+				} else if (kv->value.immediate != last_extkey->value.immediate) {
+					last_extkey = kv;
+				} else {
+					kv = kv->associate;
+					continue;
+				}
+			}
+			switch (kv->key.type) {
+			case CSR1212_KV_TYPE_IMMEDIATE:
+			case CSR1212_KV_TYPE_CSR_OFFSET:
+				break;
+			case CSR1212_KV_TYPE_LEAF:
+			case CSR1212_KV_TYPE_DIRECTORY:
+				/* Remove keyval from layout list
+				 * (prevents negative offsets) */
+				if (kv->prev)
+					kv->prev->next = kv->next;
+				if (kv->next)
+					kv->next->prev = kv->prev;
+				if (csr->layout_head == kv)
+					csr->layout_head = kv->next;
+				if (csr->layout_tail == kv)
+					csr->layout_tail = kv->prev;
+				kv->next = NULL;
+				kv->prev = NULL;
+                        
+				/* Add keyval to tail of layout list */
+				kv->prev = csr->layout_tail;
+				csr->layout_tail->next = kv;
+				csr->layout_tail = kv;
+				break;
+			}
+			num_entries += 1;
+			kv = kv->associate;
+		} /* while (kv) */
+	} /* for (dentry... */
+	return num_entries;
+}
+
 #define CONFIG_ROM_START (0x400)
 #define CONFIG_ROM_LEN (0x400)
 #define UNITS_SPACE_START (CONFIG_ROM_START + CONFIG_ROM_LEN)
@@ -697,27 +896,13 @@
 			       u_int64_t *ci_ext_addr,
 			       u_int64_t *ci_ext_len)
 {
-	/* FIXME: Right now this function does the wrong thing if the Config
-	 * ROM exceeds 1K in size.  Need to implement support for Extended ROM
-	 * areas. */
+	int flag;
+	u_int32_t csr_pos;
+	int rom_size, extrom_size;
+	struct csr1212_keyval *kv, *tmp;
+	struct csr1212_keyval *extrom_kv = NULL;
 
-	struct csr1212_dentry *dentry;
-	struct csr1212_keyval *kv;
-	u_int32_t csr_pos = sizeof(struct csr1212_bus_info_block_img) +
-		csr->bus_info_len;
-
-	u_int32_t *image = csr_image;
-	int len;
-
-	struct csr1212_bus_info_block_img *bi;
-	struct csr1212_keyval_img *kvi;
-
-
-	csr->layout_head = csr->root_kv;
-	csr->layout_tail = csr->root_kv;
-	csr->root_kv->next = NULL;
-	csr->root_kv->prev = NULL;
-
+	/* Displose of any previously allocated ExtendedROM memory */
 	if (*csr_image_extension != NULL) {
 		csr->ops->release_addr(*ci_ext_addr);
 		CSR1212_FREE(*csr_image_extension);
@@ -726,143 +911,241 @@
 		*ci_ext_len = 0;
 	}
 
-	/* Traverse the layout list adding directory entries to the end as they
-	 * are discovered and assigning absolute offsets to directories, leaves,
-	 * and CSR offsets. */
+	/* Check that max_rom has a valid value. (non-zero) */
+	if (csr->max_rom < 4) 
+		csr->max_rom = 4; // defaults could be 4, 64, 1024
+
+	/* Clear layout list and make root keyval the first (and only) entry */
+	csr->root_kv->next = NULL;
+	csr->root_kv->prev = NULL;
+	csr->layout_head = csr->root_kv;
+	csr->layout_tail = csr->root_kv;
+	
+	/*
+	 * Phase #1: Traverse the layout list adding directory entries to the
+	 * end as they are discovered.  Duplicated entries are moved to the
+	 * tail since the unsigned offsets cannot handle negative values.
+	 * Calculate the number of entries in each directory.
+	 */
+	PRINT("-------------------- PHASE #1 --------------------\n");
 	for (kv = csr->layout_head; kv; kv = kv->next) {
-		switch(kv->key.id) {
+		switch(kv->key.type) {
+		default:
+		case CSR1212_KV_TYPE_IMMEDIATE:
+		case CSR1212_KV_TYPE_CSR_OFFSET:
+			/* should never happen */
+			continue;
+		case CSR1212_KV_TYPE_LEAF:
+			/* do nothing */
+			break;
 		case CSR1212_KV_TYPE_DIRECTORY:
-			len = len_to_bytes(kv->value.directory.len + 1);
-
-			/* Put all the directory entries on the layout list. */
-			for (dentry = kv->value.directory.dentries_head;
-			     dentry; dentry = dentry->next) {
-				if ((dentry->kv->key.id != CSR1212_KV_TYPE_IMMEDIATE) &&
-				    dentry->kv->prev == NULL &&
-				    dentry->kv->next == NULL) {
-
-					dentry->kv->prev = csr->layout_tail;
-					csr->layout_tail = dentry->kv;
-				}
-			}
+			/* add entries to layout list */
+			kv->value.directory.len = csr1212_prepare_subdir(csr,
+				kv->value.directory.dentries_head);
 			break;
+		}
+	}
 
+	/*
+	 * Phase #2: Transverse the layout list and calculate the total length
+	 * of the CSR image.  Determine size of the ConfigROM and the ExtendedROM.
+	 */
+	PRINT("-------------------- PHASE #2 --------------------\n");
+	rom_size = 4 + ((csr->bus_info_len + 3) & ~3);;
+	extrom_size = 0;
+	for (kv = csr->layout_head; kv; kv = kv->next) {
+		int len = 0;
+		switch(kv->key.type) {
+		default:
+		case CSR1212_KV_TYPE_IMMEDIATE:
+		case CSR1212_KV_TYPE_CSR_OFFSET:
+			/* should never happen */
+			continue;
 		case CSR1212_KV_TYPE_LEAF:
 			len = len_to_bytes(kv->value.leaf.len + 1);
 			break;
-		default:
-			continue;
+		case CSR1212_KV_TYPE_DIRECTORY:
+			len = len_to_bytes(kv->value.directory.len + 1);
+			break;
 		}
-
-		if (csr_pos < CONFIG_ROM_LEN) {
-			if ((len + csr_pos) >= CONFIG_ROM_LEN)
-				csr_pos = UNITS_SPACE_START;
-
-			kv->offset = csr_pos;
-			csr_pos += len;
+		if (!extrom_size) {
+			if ((rom_size + len) < (CONFIG_ROM_LEN - 4)) {
+				rom_size += len;
+			} else {
+				extrom_size = 4; // [length|CRC] header
+				extrom_size += len;
+			}
+		} else {
+			extrom_size += len;
 		}
 	}
+	//PRINT("CSR rom_size = %d, extrom_size = %d\n", rom_size, extrom_size);
 
+	/*
+	 * Phase #3: Allocate ExtendedROM memory (if needed).  Also add a
+	 * ExtendedROM leaf to the root directory and update it with the
+	 * details of the ExtendedROM.
+	 */
+	PRINT("-------------------- PHASE #3 --------------------\n");
+	if (extrom_size > 0) {
 
-	if(csr_pos > CONFIG_ROM_LEN) {
-		*ci_ext_len = ((csr_pos - CONFIG_ROM_LEN) +
-				(csr->max_rom - 1)) % csr->max_rom;
+		/* Calculate memory size (round up to max_rom) */
+		*ci_ext_len = extrom_size;
+		*ci_ext_len += csr->max_rom - (extrom_size % csr->max_rom);
+		//PRINT("ci_ext_len = %lld (%llX)\n", *ci_ext_len, *ci_ext_len);
+
 		*csr_image_extension = (u_int32_t*)CSR1212_MALLOC(*ci_ext_len);
 		if (!*csr_image_extension)
 			return CSR1212_ENOMEM;
+		memset(*csr_image_extension, 0xBB, *ci_ext_len); // XXX: for debugging, remove later
+
+		/* IEEE 1212 uses only unsigned offsets (see Table 7, IEEE 1212).
+		 * Thus we cannot use addresses smaller than 0xFFFF_F000_0800 for
+		 * the extended addresses. */
 		*ci_ext_addr = csr->ops->allocate_addr_range(*ci_ext_len);
+		if (*ci_ext_addr < (CSR1212_CONFIG_ROM_SPACE_BASE + CONFIG_ROM_LEN)) {
+			PRINT("Warning: CSR addresses must be larger then the end of the CSR ROM address.\n");
+			// XXX: todo
+		}
 
-		/* !!! Do we need to make an Extended_ROM entry in the root
-		 * directory here??? !! */
+		/* Create a ExtendedROM entry in root directory */
+		extrom_kv = csr1212_new_leaf(CSR1212_KV_ID_EXTENDED_ROM, NULL, 0);
+		if (!extrom_kv) // XXX: for debugging
+			PRINT("** WARNING ** Unable to create extended rom leaf\n");
+		csr1212_attach_keyval_to_directory(csr->root_kv, extrom_kv);
+
+		//csr->root_kv->value.directory.len++;
+		rom_size += 4;
+
+	} else {
+		/* Make sure there is no ExtendedROM leaf entries in root_kv */
+		// XXX: todo...
 	}
 
-	bi = (struct csr1212_bus_info_block_img*)csr_image;
+	/*
+	 * Phase #4: Assign absolute offsets to directories and leaves.
+	 */
+	PRINT("-------------------- PHASE #4 --------------------\n");
+	csr_pos = CONFIG_ROM_START + 4 + ((csr->bus_info_len + 3) & ~3);
+	flag = 0;
+	for (kv = csr->layout_head; kv; kv = kv->next) {
+		int len = 0;
 
-	image = bi->data;
+		/* Get the length */
+		switch(kv->key.type) {
+		default:
+		case CSR1212_KV_TYPE_IMMEDIATE:
+		case CSR1212_KV_TYPE_CSR_OFFSET:
+			/* Should never happen */
+			continue;
+		case CSR1212_KV_TYPE_LEAF:
+			len = len_to_bytes(kv->value.leaf.len + 1);
+			break;
+		case CSR1212_KV_TYPE_DIRECTORY:
+			len = len_to_bytes(kv->value.directory.len + 1);
+			break;
+		}
 
-	memcpy(image, csr->bus_info_data, csr->bus_info_len);
+		/* Check when we cross over from ConfigROM to ExtendedROM */
+		if (!flag && ((csr_pos + len) >= (CONFIG_ROM_START + CONFIG_ROM_LEN))) {
+			csr_pos = *ci_ext_addr - CSR1212_CSR_SPACE_BASE;
+			csr_pos += 4; // skip length|crc value
+			flag = 1;
+		}
+		
+		/* Update position pointer */
+		kv->offset = csr_pos;
+		csr_pos += len;
+	}
+	/* Update ExtendedROM leaf entry */
+	if (extrom_kv) {
+		extrom_kv->offset = (*ci_ext_addr - CSR1212_CSR_SPACE_BASE);
+	}
 
-	bi->length = len_to_quadlets(csr->bus_info_len);
-	bi->crc_length = bi->length;
-	bi->crc = csr1212_crc16(bi->data, bi->crc_length);
+	/*
+	 * Phase #5 Traverse the layout list and build the CSR image.
+	 */
+	PRINT("-------------------- PHASE #5 --------------------\n");
+	if (1) {
+		struct csr1212_bus_info_block_img *bi;
+		/* Store and calculate CRC for bus_info_blk */
+		bi = (struct csr1212_bus_info_block_img*)csr_image;
+		memcpy(bi->data, csr->bus_info_data, csr->bus_info_len);
+		bi->length = len_to_quadlets(csr->bus_info_len);
+		bi->crc_length = bi->length;
+		bi->crc = csr1212_crc16(bi->data, bi->crc_length);
+	}                         
+	for (kv = csr->layout_head; kv; kv = tmp) {
+		struct csr1212_keyval_img *kvi;
 
-	/* Traverse the layout list and build the CSR image. */
-	for (kv = csr->layout_head; kv; kv = kv->next) {
-		int index;
-
-		if (kv->offset >= UNITS_SPACE_START) {
-			index = kv->offset - UNITS_SPACE_START;
-			image = *csr_image_extension + len_to_quadlets(index);
+		if (kv->offset < (CONFIG_ROM_START + CONFIG_ROM_LEN)) {
+			kvi = (struct csr1212_keyval_img *)(csr_image +
+				len_to_quadlets(kv->offset - CONFIG_ROM_START));
 		} else {
-			index = kv->offset;
-			image = csr_image + len_to_quadlets(index);
+			kvi = (struct csr1212_keyval_img *)(*csr_image_extension +
+				len_to_quadlets(kv->offset - (*ci_ext_addr - CSR1212_CSR_SPACE_BASE)));
 		}
 
-		kvi = (struct csr1212_keyval_img*)image;
+		switch(kv->key.type) {
+		case CSR1212_KV_TYPE_IMMEDIATE:
+		case CSR1212_KV_TYPE_CSR_OFFSET:
+			/* Should never happen */
+			break;
 
-		switch(kv->key.id) {
 		case CSR1212_KV_TYPE_LEAF:
 			kvi->length = CSR1212_CPU_TO_BE16(kv->value.leaf.len);
 			memcpy(kvi->data, kv->value.leaf.data,
 			       len_to_bytes(kv->value.leaf.len));
+			kvi->crc = CSR1212_CPU_TO_BE16(csr1212_crc16(kvi->data,
+				kv->value.leaf.len));
 			break;
 
 		case CSR1212_KV_TYPE_DIRECTORY:
 			kvi->length = CSR1212_CPU_TO_BE16(kv->value.directory.len);
-			image++;
-
-			for (dentry = kv->value.directory.dentries_head;
-			     dentry; dentry = dentry->next) {
-				struct csr1212_keyval *k = dentry->kv;
-				csr1212_quad_t *ki;
-
-				ki = (csr1212_quad_t *)image;
-				CSR1212_SET_KV_TYPEID(*ki, k->key.type, k->key.id);
-
-				switch(k->key.id) {
-				case CSR1212_KV_TYPE_IMMEDIATE:
-					CSR1212_SET_KV_VAL(*ki, k->value.immediate);
-					break;
-
-				case CSR1212_KV_TYPE_CSR_OFFSET:
-					CSR1212_SET_KV_VAL(*ki,
-						len_to_quadlets(k->value.csr_offset));
-					break;
-
-				default:
-					if ((k->offset >= UNITS_SPACE_START) &&
-					    (kv->offset < CONFIG_ROM_LEN)) {
-						CSR1212_SET_KV_VAL(*ki,
-								   len_to_quadlets(
-									   *ci_ext_addr +
-									   (kv->offset -
-									    UNITS_SPACE_START) -
-									   index));
-					} else {
-						CSR1212_SET_KV_VAL(*ki,
-								   len_to_quadlets(k->offset -
-										   index));
-					}
-				}
-				image++;
-			}
+			csr1212_generate_subdir(kvi->data, kv->offset + 4,
+				kv->value.directory.dentries_head);
+			kvi->crc = CSR1212_CPU_TO_BE16(csr1212_crc16(kvi->data,
+				kv->value.directory.len));
 			break;
 		}
-		kvi->crc = csr1212_crc16(kvi->data, kvi->length);
-		image += kvi->length +
-			len_to_quadlets(sizeof(struct csr1212_keyval_img));
+
+		tmp = kv->next;  // Save next value
 		
 		/* Remove the current entry from the layout list so that we
 		 * can safely add it the layout next time generate is called. */
-
 		if (kv->prev)
 			kv->prev->next = kv->next;
 		if (kv->next)
 			kv->next->prev = kv->prev;
+		if (csr->layout_head == kv)
+			csr->layout_head = kv->next;
+		if (csr->layout_tail == kv)
+			csr->layout_tail = kv->prev;
 		kv->next = NULL;
 		kv->prev = NULL;
 	}
 
+	PRINT("rom_size = %d, extrom_size = %d\n", rom_size, extrom_size);
+	/* Calculate CRC for Config ROM (whole ROM) */
+	if (0) {
+		struct csr1212_bus_info_block_img *bib;
+		bib = (struct csr1212_bus_info_block_img *)csr_image;
+		bib->length = len_to_quadlets(csr->bus_info_len);
+		bib->crc_length = len_to_quadlets(rom_size);
+		bib->crc = CSR1212_CPU_TO_BE16(csr1212_crc16(bib->data, rom_size));
+	}
+	/* Calculate CRC for Extended ROM (leaf) */
+	if (*csr_image_extension) {
+		struct csr1212_keyval_img *kvi;
+		kvi = (struct csr1212_keyval_img *)*csr_image_extension;
+		kvi->length = CSR1212_CPU_TO_BE16(len_to_quadlets(extrom_size));
+		kvi->crc = CSR1212_CPU_TO_BE16(csr1212_crc16(kvi->data, extrom_size));
+
+		/* Remove Extended ROM leaf from root directory */
+		csr1212_destroy_keyval(csr->root_kv, extrom_kv);
+	}
+	PRINT("--------------------   DONE   --------------------\n");
+	return rom_size;
 	return CSR1212_SUCCESS;
 }
 

--Boundary-00=_eO//+sb1acysrdi--




