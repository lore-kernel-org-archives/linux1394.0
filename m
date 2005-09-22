Message-Id: <20050922232526.950728000@conifer.conscoop.ottawa.on.ca>
References: <20050922232437.426645000@conifer.conscoop.ottawa.on.ca>
From: scjody@modernduck.com
Subject: [patch 03/10] trivial __user cleanup (video1394)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:28:07 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=copy_to_user_fix.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

tree 91c4a76517f5d166d31c47a920ec6f24cdb07fa6
parent 18fb9442576c79fc2f4bca1fd90c3aa4d1115e97
author viro@ZenIV.linux.org.uk <viro@ZenIV.linux.org.uk> Fri, 09 Sep 2005 20:26:01 +0100
committer Linus Torvalds <torvalds@g5.osdl.org> Sat, 10 Sep 2005 04:05:54 -0700

[PATCH] trivial __user cleanup (video1394)

Signed-off-by: Al Viro <viro@zeniv.linux.org.uk>
Signed-off-by: Linus Torvalds <torvalds@osdl.org>
Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

 drivers/ieee1394/video1394.c |    2 +-
 1 files changed, 1 insertion(+), 1 deletion(-)

Index: ieee1394/video1394.c
===================================================================
--- ieee1394.orig/video1394.c
+++ ieee1394/video1394.c
@@ -883,7 +883,7 @@ static int __video1394_ioctl(struct file
 			      v.channel);
 		}
 
-		if (copy_to_user((void *)arg, &v, sizeof(v))) {
+		if (copy_to_user(argp, &v, sizeof(v))) {
 			/* FIXME : free allocated dma resources */
 			return -EFAULT;
 		}

--



