Message-Id: <200506252004.j5PK4CMV007010@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
Subject: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 13:05:00 2005
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

According to 1394a section 8.3.2.5.4, 1394-1995 devices show always
a ROM generation of 0. Nodemgr mistakes that for a ROM that did not
change upon last bus reset. Nodemgr should re-probe a device if
busopt.generation == 0.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Index: trunk/nodemgr.c
===================================================================
--- trunk/nodemgr.c	(revision 1288)
+++ trunk/nodemgr.c	(working copy)
@@ -1151,7 +1151,8 @@
 		ne->nodeid = nodeid;
 	}
 
-	if (ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
+	if (ne->busopt.generation == 0 /* 1394-1995 bus options */ ||
+	    ne->busopt.generation != ((be32_to_cpu(csr->bus_info_data[2]) >> 4) & 0xf)) {
 		kfree(ne->csr->private);
 		csr1212_destroy_csr(ne->csr);
 		ne->csr = csr;




