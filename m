From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 2/4] nosy module: Fix oops when global_pcilynx is NULL.
Message-ID: <20040924192019.GP4273@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca> <41473128.4030305@bitplanet.net> <20040914180906.GU25801@conscoop.ottawa.on.ca> <414750DA.7010505@bitplanet.net> <20040924191634.GN4273@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040924191634.GN4273@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 24 12:21:48 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Fix oops caused when global_pcilynx is NULL.  This can happen if pcilynx
is loaded before nosy.  The oops in this case occurs when the module
is used, e.g. via ioctl.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.svn/nosy.c
===================================================================
--- nosy.svn.orig/nosy.c	2004-09-22 12:13:03.000000000 -0400
+++ nosy.svn/nosy.c	2004-09-22 12:35:58.000000000 -0400
@@ -311,6 +311,12 @@ nosy_remove_client(struct client *client
 static int
 nosy_open(struct inode *inode, struct file *file)
 {
+	if (global_pcilynx == NULL) {
+		notify("%s: open called but no global_pcilynx available.  "
+		       "pcilynx module loaded?\n", driver_name);
+		return -ENODEV;
+	}
+
         file->private_data = nosy_add_client(global_pcilynx);
 
 	if (file->private_data == NULL)



