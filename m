Date: Mon, 7 Aug 2006 23:33:11 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH] ieee1394: update MAINTAINERS
Message-ID: <tkrat.c2b8d133bd52a5d9@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>, Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Point to current 1394 git tree.  Remove redundant info about ohci1394.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Ben, is @debian.org still correct?

Index: linux-2.6.18-rc4/MAINTAINERS
===================================================================
--- linux-2.6.18-rc4.orig/MAINTAINERS	2006-08-07 21:39:35.000000000 +0200
+++ linux-2.6.18-rc4/MAINTAINERS	2006-08-07 23:29:03.000000000 +0200
@@ -1371,16 +1371,7 @@ P:	Jody McIntyre
 M:	scjody@modernduck.com
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
-T:	git kernel.org:/pub/scm/linux/kernel/git/scjody/ieee1394.git
-S:	Maintained
-
-IEEE 1394 OHCI DRIVER
-P:	Ben Collins
-M:	bcollins@debian.org
-P:	Jody McIntyre
-M:	scjody@modernduck.com
-L:	linux1394-devel@lists.sourceforge.net
-W:	http://www.linux1394.org/
+T:	git kernel.org:/pub/scm/linux/kernel/git/bcollins/linux1394-2.6.git
 S:	Maintained
 
 IEEE 1394 PCILYNX DRIVER




