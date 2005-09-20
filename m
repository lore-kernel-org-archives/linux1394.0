Message-Id: <200509202251.j8KMoxxw026608@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [correction] [PATCH 2.6.14-rc1 6/13] ieee1394: trivial
 optimization
In-Reply-To: <20050920213135.GC1114@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 15:52:32 2005
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, dan@dennedy.org, scjody@steamballoon.com

ieee1394/nodemgr:
Skip a superfluous pause that occured when the config ROM of a node was scanned
unsuccessfully.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

--- linux-2.6.14-rc1.orig/drivers/ieee1394/nodemgr.c	2005-09-13 05:12:09.000000000 +0200
+++ linux-2.6.14-rc1/drivers/ieee1394/nodemgr.c	2005-09-17 19:19:49.000000000 +0200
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




