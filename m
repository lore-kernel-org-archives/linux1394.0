From: Jody McIntyre <linux1394@modernduck.com>
Subject: [PATCH 3/6] nosy module: Fix oops when global_pcilynx is NULL.
Message-ID: <20040914172009.GP25801@conscoop.ottawa.on.ca>
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 10:21:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Fix oops caused when global_pcilynx is NULL.  This can happen if pcilynx
is loaded before nosy.  The oops in this case occurs when the module
is used, e.g. via ioctl.

Signed-off-by: Jody McIntyre <linux1394@modernduck.com>

Index: nosy.quilt/nosy.c
===================================================================
--- nosy.quilt.orig/nosy.c	2004-09-13 15:15:51.132172040 -0400
+++ nosy.quilt/nosy.c	2004-09-13 15:16:13.560762376 -0400
@@ -311,6 +311,12 @@ nosy_remove_client(struct client *client
 static int
 nosy_open(struct inode *inode, struct file *file)
 {
+	if (global_pcilynx == NULL) {
+		notify("%s: open called but no global_pcilynx available.  "
+		       "pcilynx module loaded?\n", driver_name);
+		return -ENODEV;
+        }
+
         file->private_data = nosy_add_client(global_pcilynx);
 
 	if (file->private_data == NULL)



