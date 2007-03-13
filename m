Date: Wed, 14 Mar 2007 00:28:36 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 4/5] ieee1394: csr1212: more sensible names for jump targets
In-Reply-To: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
Message-ID: <tkrat.b4ffe89f98ae7952@s5r6.in-berlin.de>
References: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Code beneath two labels called "fail" is actually also reached in case
of success.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

 drivers/ieee1394/csr1212.c |   18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)


Index: linux/drivers/ieee1394/csr1212.c
===================================================================
--- linux.orig/drivers/ieee1394/csr1212.c
+++ linux/drivers/ieee1394/csr1212.c
@@ -1137,7 +1137,7 @@ csr1212_parse_dir_entry(struct csr1212_k
 					  CSR1212_KV_VAL(ki));
 		if (!k) {
 			ret = -ENOMEM;
-			goto fail;
+			goto out;
 		}
 
 		k->refcnt = 0;	/* Don't keep local reference when parsing. */
@@ -1148,7 +1148,7 @@ csr1212_parse_dir_entry(struct csr1212_k
 					   CSR1212_KV_VAL(ki));
 		if (!k) {
 			ret = -ENOMEM;
-			goto fail;
+			goto out;
 		}
 		k->refcnt = 0;	/* Don't keep local reference when parsing. */
 		break;
@@ -1161,7 +1161,7 @@ csr1212_parse_dir_entry(struct csr1212_k
 			 * or Directories.  The Config ROM image is most likely
 			 * messed up, so we'll just abort here. */
 			ret = -EIO;
-			goto fail;
+			goto out;
 		}
 
 		k = csr1212_find_keyval_offset(dir, offset);
@@ -1176,7 +1176,7 @@ csr1212_parse_dir_entry(struct csr1212_k
 
 		if (!k) {
 			ret = -ENOMEM;
-			goto fail;
+			goto out;
 		}
 		k->refcnt = 0;	/* Don't keep local reference when parsing. */
 		k->valid = 0;	/* Contents not read yet so it's not valid. */
@@ -1188,8 +1188,7 @@ csr1212_parse_dir_entry(struct csr1212_k
 		dir->next = k;
 	}
 	ret = csr1212_attach_keyval_to_directory(dir, k);
-
-fail:
+out:
 	if (ret != CSR1212_SUCCESS && k != NULL)
 		free_keyval(k);
 	return ret;
@@ -1213,7 +1212,7 @@ int csr1212_parse_keyval(struct csr1212_
 	if ((csr1212_crc16(kvi->data, kvi_len) != kvi->crc) &&
 	    (csr1212_msft_crc16(kvi->data, kvi_len) != kvi->crc)) {
 		ret = -EINVAL;
-		goto fail;
+		goto out;
 	}
 #endif
 
@@ -1240,7 +1239,7 @@ int csr1212_parse_keyval(struct csr1212_
 			kv->value.leaf.data = CSR1212_MALLOC(size);
 			if (!kv->value.leaf.data) {
 				ret = -ENOMEM;
-				goto fail;
+				goto out;
 			}
 
 			kv->value.leaf.len = kvi_len;
@@ -1250,8 +1249,7 @@ int csr1212_parse_keyval(struct csr1212_
 	}
 
 	kv->valid = 1;
-
-fail:
+out:
 	return ret;
 }
 


-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/




