Message-Id: <200508131647.j7DGlSWw007935@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] ieee1394: skip unnecessary msleep_interruptible
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 13 09:48:12 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When nodemgr scans the ROM of a node unsuccessfully, he pauses
between retries and after the last retry. Skip the last pause.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

--- nodemgr.c.orig	2005-07-14 02:59:33.000000000 +0200
+++ nodemgr.c	2005-08-13 18:20:45.000000000 +0200
@@ -60,18 +60,18 @@
 
 static int nodemgr_bus_read(struct csr1212_csr *csr, u64 addr, u16 length,
                             void *buffer, void *__ci)
 {
 	struct nodemgr_csr_info *ci = (struct nodemgr_csr_info*)__ci;
 	int i, ret = 0;
 
-	for (i = 0; i < 3; i++) {
+	for (i = 2;; i--) {
 		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
 				buffer, length);
-		if (!ret)
+		if (!ret || !i)
 			break;
 
 		if (msleep_interruptible(334))
 			return -EINTR;
 	}
 
 	return ret;





