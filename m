From: Jim Radford <radford@indigita.com>
Subject: [PATCH] update csr1212 cache bus generation on bus reset
Message-ID: <20050108013225.GB17451@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  7 17:33:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan and Ben,

We need to update the old csr1212 cache's bus generation after a bus
reset once we decide it is still valid.

Signed-off-by: Jim Radford <radford@indigita.com>

--- linux-2.6/drivers/ieee1394/nodemgr.c.orig	2005-01-06 12:33:21.000000000 -0800
+++ linux-2.6/drivers/ieee1394/nodemgr.c	2005-01-06 19:50:30.000000000 -0800
@@ -1144,7 +1209,11 @@
 
 		/* Mark the node as new, so it gets re-probed */
 		ne->needs_probe = 1;
+	} else {
+		// old cache is valid, so update its generation
+		struct nodemgr_csr_info *ci = ne->csr->private;
+		ci->generation = generation;
 		// free the partially filled now unneeded new cache
 		kfree(csr->private);
 		csr1212_destroy_csr(csr);



