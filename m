From: Jim Radford <radford@indigita.com>
Subject: [PATCH] csr1212 vmalloc leak on insmod/rmmod
Message-ID: <20050108012422.GA17451@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  7 17:25:26 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan and Ben,

This closes a small vmalloc leak on insmod/rmmod.

Signed-off-by: Jim Radford <radford@indigita.com>

--- linux-2.6/drivers/ieee1394/config_roms.c.orig	2004-08-13 22:36:16.000000000 -0700
+++ linux-2.6/drivers/ieee1394/config_roms.c	2005-01-06 12:38:45.000000000 -0800
@@ -67,9 +67,9 @@
 	ret = csr1212_associate_keyval(vend_id, text);
 	csr1212_release_keyval(text);
 	ret |= csr1212_attach_keyval_to_directory(root, vend_id);
+	csr1212_release_keyval(vend_id);
 	if (ret != CSR1212_SUCCESS) {
-		csr1212_release_keyval(vend_id);
 		csr1212_destroy_csr(host->csr.rom);
 		return -ENOMEM;
 	}



