From: Isaac Claymore <clay@exavio.com.cn>
Subject: [Patch] a teeny-weeny one
Message-ID: <20040212083348.GB536@exavio.com.cn>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="GvXjxJ+pjyke8COw"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 00:32:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

--GvXjxJ+pjyke8COw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

As the subject suggects, it's a trivial thing I caught when I read the
code just now.

The diff was made against the svn trunk.

-- 

Regards, Isaac
()  ascii ribbon campaign - against html e-mail
/\                        - against microsoft attachments

--GvXjxJ+pjyke8COw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="teeny.diff"

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1125)
+++ ieee1394_core.c	(working copy)
@@ -517,7 +517,7 @@
                 quadlet_t *data;
                 size_t size=packet->data_size+packet->header_size;
 
-                data = kmalloc(packet->header_size + packet->data_size, GFP_ATOMIC);
+                data = kmalloc(size, GFP_ATOMIC);
                 if (!data) {
                         HPSB_ERR("unable to allocate memory for concatenating header and data");
                         return -ENOMEM;

--GvXjxJ+pjyke8COw--



