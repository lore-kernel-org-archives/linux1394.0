Message-Id: <200506261009.j5QA92MV017328@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] csr1212.c: array indexes may be out of bound
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 03:10:47 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The public functions csr1212_init_local_csr(), csr1212_parse_csr(),
csr1212_new_icon_descriptor_leaf() do not perform range checks on
indexes into static arrays. The patch prevents overflows in a simple
way but does not enforce proper input.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/csr1212.c
===================================================================
--- trunk/csr1212.c	(revision 1288)
+++ trunk/csr1212.c	(working copy)
@@ -209,7 +209,7 @@
 {
 	static const int mr_map[] = { 4, 64, 1024, 0 };
 
-	csr->max_rom = mr_map[max_rom];
+	csr->max_rom = mr_map[max_rom & 0x3];
 	memcpy(csr->bus_info_data, bus_info_data, csr->bus_info_len);
 }
 
@@ -533,7 +533,7 @@
 	static const int pd[4] = { 0, 4, 16, 256 };
 	static const int cs[16] = { 4, 2 };
 	struct csr1212_keyval *kv;
-	int palette_size = pd[palette_depth] * cs[color_space];
+	int palette_size = pd[palette_depth & 0x3] * cs[color_space & 0x1];
 	int pixel_size = (hscan * vscan + 3) & ~0x3;
 
 	if ((palette_depth && !palette) || !pixels)
@@ -1583,7 +1583,7 @@
 		csr->max_rom = mr_map[0];	/* default value */
 	else
 		csr->max_rom = mr_map[csr->ops->get_max_rom(csr->bus_info_data,
-							    csr->private)];
+							    csr->private) & 0x3];
 
 	csr->cache_head->layout_head = csr->root_kv;
 	csr->cache_head->layout_tail = csr->root_kv;




