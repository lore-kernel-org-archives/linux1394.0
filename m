Message-Id: <20050922232532.990281000@conifer.conscoop.ottawa.on.ca>
References: <20050922232437.426645000@conifer.conscoop.ottawa.on.ca>
From: scjody@modernduck.com
Subject: [patch 09/10] ieee1394: skip unnecessary pause when scanning config ROMs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:28:26 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=skip-unnecessary-pause.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

ieee1394/nodemgr:
Skip a superfluous pause that occured when the config ROM of a node was scanned
unsuccessfully.  This also occurs if a node without link wrongly enables
its "link active" self ID flag.  A GWCTech 6-port hub does this.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

Index: ieee1394/nodemgr.c
===================================================================
--- ieee1394.orig/nodemgr.c
+++ ieee1394/nodemgr.c
@@ -64,10 +64,10 @@ static int nodemgr_bus_read(struct csr12
 	struct nodemgr_csr_info *ci = (struct nodemgr_csr_info*)__ci;
 	int i, ret = 0;
 
-	for (i = 0; i < 3; i++) {
+	for (i = 1; ; i++) {
 		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
 				buffer, length);
-		if (!ret)
+		if (!ret || i == 3)
 			break;
 
 		if (msleep_interruptible(334))

--



