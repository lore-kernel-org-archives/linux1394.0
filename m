From: Francois Retief <fgretief@sun.ac.za>
Subject: csr1212 patch
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_kTq++vIFVKaP82n"
Message-Id: <200306260946.44358.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 00:49:09 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

--Boundary-00=_kTq++vIFVKaP82n
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Steve,

Here is a patch that add functions for creating minimal-ASCII string leafs,  
keyword leafs, unit and feature directories.    The first two check that the 
strings conform to the IEEE 1212 specification.  The last two create 
directories and add mandatory keyval entries.   The patch is against svn 968.

Cheers
  Francois
-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_kTq++vIFVKaP82n
Content-Type: text/x-diff;
  charset="us-ascii";
  name="csr1212-initfunc.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="csr1212-initfunc.patch"

Index: csr1212.h
===================================================================
--- csr1212.h	(revision 968)
+++ csr1212.h	(working copy)
@@ -380,7 +380,7 @@
 
 extern struct csr1212_csr *csr1212_create_csr(struct csr1212_bus_info_block *bib);
 extern struct csr1212_keyval *csr1212_new_immediate(u_int8_t key, u_int32_t value);
-extern struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, void *data, int data_len);
+extern struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, const void *data, int data_len);
 extern struct csr1212_keyval *csr1212_new_csr_offset(u_int8_t key,
 						     u_int32_t start_offset,
 						     u_int32_t end_offset);
@@ -391,13 +391,14 @@
 					      struct csr1212_keyval *kv);
 extern struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype,
 							  u_int32_t specifier_id,
-							  void *data,
+							  const void *data,
 							  int data_len);
-extern struct csr1212_keyval *csr1212_new_text_descriptor_leaf(u_int8_t cwidth,
+extern struct csr1212_keyval *csr1212_new_textual_descriptor_leaf(u_int8_t cwidth,
 							       u_int16_t cset,
 							       u_int16_t language,
-							       char *string,
-							       size_t slen);
+							       const void *data,
+							       int data_len);
+extern struct csr1212_keyval *csr1212_new_string_descriptor_leaf(const char *s);
 extern struct csr1212_keyval *csr1212_new_icon_descriptor_leaf(u_int32_t version,
 							       u_int8_t palette_depth,
 							       u_int8_t color_space,
@@ -406,6 +407,13 @@
 							       u_int16_t vscan,
 							       u_int32_t *palette,
 							       u_int32_t *pixels);
+extern struct csr1212_keyval *csr1212_new_keyword_leaf(int strc, const char *strv[]);
+extern struct csr1212_keyval *csr1212_new_unit_directory(u_int32_t spec_id,
+							 u_int32_t spec_ver,
+							 u_int32_t model,
+							 const char *model_str);
+extern struct csr1212_keyval *csr1212_new_feature_directory(u_int32_t spec_id,
+						            u_int32_t spec_ver);
 extern int csr1212_detach_keyval_from_directory(struct csr1212_keyval *dir,
 						struct csr1212_keyval *kv);
 extern void csr1212_dissociate_keyval(struct csr1212_keyval *kv);
Index: csr1212.c
===================================================================
--- csr1212.c	(revision 968)
+++ csr1212.c	(working copy)
@@ -177,7 +177,7 @@
 	return kv;
 }
 
-struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, void *data, int data_len)
+struct csr1212_keyval *csr1212_new_leaf(u_int8_t key, const void *data, int data_len)
 {
 	struct csr1212_keyval *kv = csr1212_new_keyval(CSR1212_KV_TYPE_LEAF, key);
 
@@ -232,6 +232,9 @@
 int csr1212_associate_keyval(struct csr1212_keyval *kv,
 			     struct csr1212_keyval *associate)
 {
+	if (!kv || !associate)
+		return -EINVAL;
+
 	if (kv->key.id == CSR1212_KV_ID_DESCRIPTOR ||
 	   (associate->key.id != CSR1212_KV_ID_DESCRIPTOR &&
 	    associate->key.id != CSR1212_KV_ID_DEPENDENT_INFO &&
@@ -269,6 +272,9 @@
 	int assoc_cnt = 0;
 	int ret = 0;
 
+	if (!kv || !dir)
+		return -EINVAL;
+	
 	if (dir->key.type != CSR1212_KV_TYPE_DIRECTORY) {
 		ret = -EINVAL;
 		goto error;
@@ -293,7 +299,7 @@
 }
 
 struct csr1212_keyval *csr1212_new_descriptor_leaf(u_int8_t dtype, u_int32_t specifier_id,
-						   void *data, int data_len)
+						   const void *data, int data_len)
 {
 	struct csr1212_keyval *kv;
 	struct csr1212_leaf *leaf;
@@ -315,17 +321,16 @@
 	return kv;
 }
 
-
-struct csr1212_keyval *csr1212_new_text_descriptor_leaf(u_int8_t cwidth, u_int16_t cset,
+struct csr1212_keyval *csr1212_new_textual_descriptor_leaf(u_int8_t cwidth, u_int16_t cset,
 							u_int16_t language,
-							char *string, size_t slen)
+							const void *data, int data_len)
 {
 	struct csr1212_keyval *kv;
 	struct csr1212_leaf *leaf;
 	char *lstr;
 
-	kv = csr1212_new_descriptor_leaf(1, 0, NULL,
-					 slen +
+	kv = csr1212_new_descriptor_leaf(0, 0, NULL,
+					 ((data_len + 3) & ~0x3) +
 					 CSR1212_TEXT_DESCRIPTOR_LEAF_OVERHEAD);
 	if (!kv)
 		return NULL;
@@ -339,14 +344,52 @@
 	lstr = (char*)CSR1212_TEXT_DESCRIPTOR_LEAF_DATA(leaf);
 
 	/* make sure last quadlet is zeroed out */
-	*((u_int32_t*)&(lstr[(slen - 1) & ~0x3])) = 0;
+	*((u_int32_t*)&(lstr[(data_len - 1) & ~0x3])) = 0;
 
-	/* don't copy the NUL terminator */
-	memcpy(lstr, string, slen);
-
+	if (data)
+		memcpy(lstr, data, data_len);
 	return kv;
 }
 
+static int csr1212_check_minimal_ascii(const char *s)
+{
+	const char minimal_ascii_table[] = {
+		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x07,
+		0x00, 0x00, 0x0a, 0x00, 0x0C, 0x0D, 0x00, 0x00,
+		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+		0x20, 0x21, 0x22, 0x00, 0x00, 0x25, 0x26, 0x27,
+		0x28, 0x29, 0x2a, 0x2b, 0x2c, 0x2d, 0x2e, 0x2f,
+		0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37,
+		0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x3d, 0x3e, 0x3f,
+		0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47,
+		0x48, 0x49, 0x4a, 0x4b, 0x4c, 0x4d, 0x4e, 0x4f,
+		0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57,
+		0x58, 0x59, 0x5a, 0x00, 0x00, 0x00, 0x00, 0x5f,
+		0x00, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66, 0x67,
+		0x68, 0x69, 0x6a, 0x6b, 0x6c, 0x6d, 0x6e, 0x6f,
+		0x70, 0x71, 0x72, 0x73, 0x74, 0x75, 0x76, 0x77,
+		0x78, 0x79, 0x7a, 0x00, 0x00, 0x00, 0x00, 0x00,
+	};
+	for (; *s; s++) {
+		if (minimal_ascii_table[*s & 0x7F] != *s)
+			return -1; /* failed */
+	}
+	/* String conforms to minimal-ascii,   *
+	 * as specified by IEEE 1212, par. 7.4 */
+	return 0;
+}
+
+struct csr1212_keyval *csr1212_new_string_descriptor_leaf(const char *s)
+{
+	/* Check if string conform to minimal_ascii format */
+	if (csr1212_check_minimal_ascii(s))
+		return NULL;
+
+	/* IEEE 1212, par. 7.5.4.1  Textual descriptors (minimal ASCII) */
+	return csr1212_new_textual_descriptor_leaf(0, 0, 0, s, strlen(s));
+}
+
 struct csr1212_keyval *csr1212_new_icon_descriptor_leaf(u_int32_t version,
 							u_int8_t palette_depth,
 							u_int8_t color_space,
@@ -391,8 +434,111 @@
 	return kv;
 }
 
+static int csr1212_check_keyword(const char *s)
+{
+	for (; *s; s++) {
 
+		if (('A' <= *s) && (*s <= 'Z'))
+			continue;
+		if (('0' <= *s) && (*s <= '9'))
+			continue;
+		if (*s == '-')
+			continue;
 
+		return -1; /* failed */
+	}
+	/* String conforms to keyword,           *
+	 * as specified by IEEE 1212, par. 7.6.5 */
+	return 0; /* success */
+}
+
+struct csr1212_keyval *csr1212_new_keyword_leaf(int strc, const char *strv[])
+{
+	struct csr1212_keyval *kv;
+	char *buffer;
+	int i, data_len = 0;
+
+	/* Check all keywords to see if they conform to restrictions:
+	 * Only the following characters is allowed ['A'..'Z','0'..'9','-']
+	 * Each word is zero-terminated.
+	 * Also calculate the total length of the keywords.
+	 */
+	for (i = 0; i < strc; i++) {
+		if (csr1212_check_keyword(strv[i])) {
+			printk("Keyword #%d contain invalid characters. [%s]\n",
+				i, strv[i]);
+			return NULL;
+		}
+		data_len += strlen(strv[i]) + 1; // Add zero-termination char.
+	}
+
+	/* IEEE 1212, par. 7.6.5 Keyword leaves */
+	kv = csr1212_new_leaf(CSR1212_KV_ID_KEYWORD, NULL, data_len);
+	if (!kv)
+		return NULL;
+
+	/* Copy keyword(s) into leaf data buffer */
+	buffer = (char *)CSR1212_DESCRIPTOR_LEAF_DATA(leaf);
+	for (i = 0; i < strc; i++) {
+		int len = strlen(strv[i]) + 1; // Add zero-termination character
+		memcpy(buffer, strv[i], len);
+		buffer += len;
+	}
+	return kv;
+}
+
+struct csr1212_keyval *csr1212_new_unit_directory(u_int32_t spec_id,
+                                                  u_int32_t spec_ver,
+                                                  u_int32_t model,
+                                                  const char *model_str)
+{
+	struct csr1212_keyval *dir, *kv;
+
+	/* IEEE 1212, par. 7.6.3 Unit directories */
+	dir = csr1212_new_directory(CSR1212_KV_ID_UNIT);
+	if (!dir)
+		return NULL;
+
+	/* manditory */
+	csr1212_attach_keyval_to_directory(dir,
+		csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, spec_id));
+
+	/* manditory */
+	csr1212_attach_keyval_to_directory(dir,
+		csr1212_new_immediate(CSR1212_KV_ID_VERSION, spec_ver));
+
+	/* optional */
+	csr1212_attach_keyval_to_directory(dir,
+		kv = csr1212_new_immediate(CSR1212_KV_ID_MODEL, model));
+
+	if (model_str && kv) {
+		csr1212_associate_keyval(kv,
+			csr1212_new_string_descriptor_leaf(model_str));
+	}
+	return dir;
+}
+
+struct csr1212_keyval *csr1212_new_feature_directory(u_int32_t spec_id,
+                                                     u_int32_t spec_ver)
+{
+	struct csr1212_keyval *dir;
+
+	/* IEEE 1212, par. 7.6.4 Feature directories */
+	dir = csr1212_new_directory(CSR1212_KV_ID_FEATURE);
+	if (!dir)
+		return NULL;
+
+	/* manditory */
+	csr1212_attach_keyval_to_directory(dir,
+		csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, spec_id));
+
+	/* manditory */
+	csr1212_attach_keyval_to_directory(dir,
+		csr1212_new_immediate(CSR1212_KV_ID_VERSION, spec_ver));
+
+	return dir;
+}
+
 /* Destruction Routines */
 
 int csr1212_detach_keyval_from_directory(struct csr1212_keyval *dir,

--Boundary-00=_kTq++vIFVKaP82n--




